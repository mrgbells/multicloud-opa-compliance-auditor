package azure.firewall_world_open

import data.lib.tfplan as tf
import data.lib.cidr as cidr
import data.lib.ports as ports
import data.lib.msg as msg

control_id := "FW-001"
cloud := "azure"
category := "network"
severity := "critical"

deny[message] {
  rc := tf.resources_of_type("azurerm_network_security_rule")[_]
  a := tf.after(rc)

  lower(a.direction) == "inbound"
  lower(a.access) == "allow"

  src1 := a.source_address_prefix
  srcs := a.source_address_prefixes

  cidrs1 := cidr.as_list(src1)
  cidrs2 := cidr.as_list(srcs)
  all := array.concat(cidrs1, cidrs2)

  world_open := cidr.is_missing_or_world_open(all)

  pr1 := a.destination_port_range
  prs := a.destination_port_ranges

  (pr1 == "*" or (prs != null and prs[_] == "*")) {
    world_open
    message := msg.deny_msg(
      control_id, cloud, category, severity,
      tf.addr(rc),
      "destination_port_* = *",
      "Avoid wildcard ports on inbound rules; restrict ports and CIDRs to approved sources."
    )
  }

  world_open
  ports_hit := azure_ports_hit(pr1, prs)
  count(ports_hit) > 0

  message := msg.deny_msg(
    control_id, cloud, category, severity,
    tf.addr(rc),
    sprintf("ports=%v sources=%v", [ports_hit, all]),
    "Restrict inbound CIDRs and remove world-open SSH/RDP/DB ports."
  )
}

azure_ports_hit(pr1, prs) = hit {
  exposed := {p |
    pr1 != null
    pr1 != "*"
    ps := ports.parse_ports([pr1])
    p := ps[_]
  } | {p |
    prs != null
    some i
    prs[i] != "*"
    ps := ports.parse_ports([prs[i]])
    p := ps[_]
  }

  hit := exposed & ports.sensitive_ports
}
