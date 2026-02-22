package aws.firewall_world_open

import data.lib.tfplan as tf
import data.lib.cidr as cidr
import data.lib.ports as ports
import data.lib.msg as msg

control_id := "FW-001"
cloud := "aws"
category := "network"
severity := "critical"

deny[message] {
  rc := tf.resources_of_type("aws_security_group_rule")[_]
  a := tf.after(rc)

  dir := lower(a.type)
  dir == "ingress"

  cidrs := cidr.as_list(a.cidr_blocks)
  ipv6s := cidr.as_list(a.ipv6_cidr_blocks)

  world_open := cidr.is_missing_or_world_open(cidrs) or cidr.is_missing_or_world_open(ipv6s)

  proto := a.protocol
  fp := a.from_port
  tp := a.to_port

  world_open
  exposed := ports.protocol_all(proto) or count(ports.sensitive_overlap(fp, tp)) > 0
  exposed

  message := msg.deny_msg(
    control_id, cloud, category, severity,
    tf.addr(rc),
    sprintf("ingress %v-%v cidr=%v ipv6=%v", [fp, tp, cidrs, ipv6s]),
    "Restrict ingress CIDRs, use VPN/bastion, and avoid world-open SSH/RDP (22/3389) and DB ports."
  )
}
