package lib.tfplan

is_actionable(rc) {
  actions := rc.change.actions
  actions[_] == "create"
}

is_actionable(rc) {
  actions := rc.change.actions
  actions[_] == "update"
}

after(rc) = a {
  a := rc.change.after
}

addr(rc) = a {
  a := rc.address
}

rtype(rc) = t {
  t := rc.type
}

resources_of_type(t) = out {
  out := [rc |
    rc := input.resource_changes[_]
    rtype(rc) == t
    is_actionable(rc)
  ]
}
