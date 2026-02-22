package lib.cidr

is_world_open(c) {
  lower(c) == "0.0.0.0/0"
}

is_world_open(c) {
  lower(c) == "::/0"
}

is_missing_or_world_open(arr) {
  arr == null
}

is_missing_or_world_open(arr) {
  count(arr) == 0
}

is_missing_or_world_open(arr) {
  some i
  is_world_open(arr[i])
}

as_list(x) = out {
  is_array(x)
  out := x
}

as_list(x) = out {
  not is_array(x)
  x != null
  out := [x]
}

as_list(x) = out {
  x == null
  out := []
}
