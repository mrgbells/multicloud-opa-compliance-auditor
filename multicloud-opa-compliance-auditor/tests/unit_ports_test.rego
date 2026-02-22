package tests.ports

import data.lib.ports as ports

test_parse_single_port {
  out := ports.parse_ports(["22"])
  out[22]
}

test_parse_range {
  out := ports.parse_ports(["3389-3390"])
  out[3389]
  out[3390]
}

test_sensitive_overlap_hit {
  hit := ports.sensitive_overlap(20, 25)
  hit[22]
}

test_sensitive_overlap_miss {
  hit := ports.sensitive_overlap(1000, 1005)
  count(hit) == 0
}
