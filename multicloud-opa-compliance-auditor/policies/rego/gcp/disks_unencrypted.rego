package gcp.disks_unencrypted

import data.lib.tfplan as tf
import data.lib.msg as msg

control_id := "DSK-001"
cloud := "gcp"
category := "managed-disk"
severity := "high"

deny[message] {
  rc := tf.resources_of_type("google_compute_disk")[_]
  a := tf.after(rc)

  a.encryption_enabled == false

  message := msg.deny_msg(
    control_id, cloud, category, severity,
    tf.addr(rc),
    "encryption_enabled=false",
    "Enable encryption (and prefer CMEK for regulated workloads)."
  )
}

deny[message] {
  rc := tf.resources_of_type("google_compute_disk")[_]
  a := tf.after(rc)

  labels := a.labels
  labels != null
  labels.require_cmek == "true"

  dek := a.disk_encryption_key
  dek == null or not dek.kms_key_self_link

  message := msg.deny_msg(
    control_id, cloud, category, severity,
    tf.addr(rc),
    "disk_encryption_key.kms_key_self_link (missing)",
    "Provide CMEK KMS key when labels.require_cmek=true."
  )
}
