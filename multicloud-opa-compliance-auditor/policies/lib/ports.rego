package lib.ports

default_sensitive_ports := {22, 3389}
stretch_sensitive_ports := {5432, 3306, 27017}
sensitive_ports := default_sensitive_ports | stretch_sensitive_ports

parse_ports(port_list) = out {
  out := {p |
    some i
    s := port_list[i]
    ps := parse_port_or_range(s)
    p := ps[_]
  }
}

parse_port_or_range(s) = out {
  contains(s, "-")
  parts := split(s, "-")
  lo := to_number(parts[0])
  hi := to_number(parts[1])
  hi - lo <= 2000

  out := [p | p := lo + i; i := range(0, hi-lo)]
  out := array.concat(out, [hi])
}

parse_port_or_range(s) = out {
  not contains(s, "-")
  n := to_number(s)
  out := [n]
}

sensitive_overlap(from_port, to_port) = overlap {
  overlap := {p |
    p := sensitive_ports[_]
    p >= from_port
    p <= to_port
  }
}

protocol_all(proto) {
  proto == "-1"
}

protocol_all(proto) {
  lower(proto) == "all"
}

protocol_all(proto) {
  lower(proto) == "*"
}
