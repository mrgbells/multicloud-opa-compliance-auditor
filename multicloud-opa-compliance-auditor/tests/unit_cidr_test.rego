package tests.cidr

import data.lib.cidr as cidr

test_ipv4_world_open {
  cidr.is_world_open("0.0.0.0/0")
}

test_ipv6_world_open {
  cidr.is_world_open("::/0")
}

test_missing_or_world_open_null {
  cidr.is_missing_or_world_open(null)
}

test_missing_or_world_open_empty {
  cidr.is_missing_or_world_open([])
}

test_missing_or_world_open_list {
  cidr.is_missing_or_world_open(["10.0.0.0/8", "0.0.0.0/0"])
}
