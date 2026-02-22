package gcp.firewall_world_open

import data.lib.tfplan as tf
import data.lib.cidr as cidr
import data.lib.ports as ports
import data.lib.msg as msg

control_id := "FW-001"
cloud := "gcp"
category := "network"
severity := "critical"

deny[message] {
  rc := tf.resources_of_type("google_compute_firewall")[_]
  a := tf.after(rc)

  lower(a.direction) == "ingress"

  srcs := cidr.as_list(a.source_ranges)
  world_open := cidr.is_missing_or_world_open(srcs)

  allowed := a.allow
  allowed != null

  some i
  rule := allowed[i]

  proto := rule.protocol

  world_open
  ports.protocol_all(proto)

  message := msg.deny_msg(
    control_id, cloud, category, severity,
    tf.addr(rc),
    sprintf("allow protocol=%v ports=all src=%v", [proto, srcs]),
    "Avoid world-open ingress; restrict protocol/ports and source ranges."
  )
}

deny[message] {
  rc := tf.resources_of_type("google_compute_firewall")[_]
  a := tf.after(rc)

  lower(a.direction) == "ingress"
  srcs := cidr.as_list(a.source_ranges)
  world_open := cidr.is_missing_or_world_open(srcs)

  allowed := a.allow
  allowed != null

  some i
  rule := allowed[i]
  lower(rule.protocol) == "tcp"

  prts := rule.ports
  prts != null

  exposed := ports.parse_ports(prts)
  hit := exposed & ports.sensitive_ports

  world_open
  count(hit) > 0

  message := msg.deny_msg(
    control_id, cloud, category, severity,
    tf.addr(rc),
    sprintf("tcp ports=%v src=%v", [hit, srcs]),
    "Remove world-open SSH/RDP/DB ports; restrict source_ranges to approved IPs/VPN ranges."
  )
}
