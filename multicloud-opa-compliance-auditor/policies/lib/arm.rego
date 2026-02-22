package lib.arm

resources() = rs {
  rs := input.resources
}

resources_of_type(t) = out {
  out := [r |
    r := resources()[_]
    lower(r.type) == lower(t)
  ]
}

name(r) = n {
  n := r.name
}

api_version(r) = v {
  v := r.apiVersion
}

props(r) = p {
  p := r.properties
}
