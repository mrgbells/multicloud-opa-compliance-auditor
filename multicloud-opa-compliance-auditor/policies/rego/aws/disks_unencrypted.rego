package aws.disks_unencrypted

import data.lib.tfplan as tf
import data.lib.msg as msg

control_id := "DSK-001"
cloud := "aws"
category := "managed-disk"
severity := "high"

deny[message] {
  rc := tf.resources_of_type("aws_ebs_volume")[_]
  a := tf.after(rc)
  a.encrypted == false

  message := msg.deny_msg(
    control_id, cloud, category, severity,
    tf.addr(rc),
    "encrypted",
    "Set encrypted=true (and optionally kms_key_id) on aws_ebs_volume."
  )
}

deny[message] {
  rc := tf.resources_of_type("aws_ebs_volume")[_]
  a := tf.after(rc)
  not a.encrypted

  message := msg.deny_msg(
    control_id, cloud, category, severity,
    tf.addr(rc),
    "encrypted (missing)",
    "Set encrypted=true explicitly to prevent relying on account defaults."
  )
}
