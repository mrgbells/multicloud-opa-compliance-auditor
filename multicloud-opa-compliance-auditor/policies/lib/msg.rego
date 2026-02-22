package lib.msg

deny_msg(control_id, cloud, category, severity, resource, field, recommendation) = msg {
  msg := sprintf("[%s][%s][%s][%s] resource=%s field=%s fix=%s",
    [control_id, cloud, category, severity, resource, field, recommendation]
  )
}
