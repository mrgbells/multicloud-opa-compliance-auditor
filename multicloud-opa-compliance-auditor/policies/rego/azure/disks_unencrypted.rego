package azure.disks_unencrypted

import data.lib.tfplan as tf
import data.lib.msg as msg

control_id := "DSK-001"
cloud := "azure"
category := "managed-disk"
severity := "high"

deny[message] {
  rc := tf.resources_of_type("azurerm_managed_disk")[_]
  a := tf.after(rc)

  es := a.encryption_settings
  es != null
  es.enabled == false

  message := msg.deny_msg(
    control_id, cloud, category, severity,
    tf.addr(rc),
    "encryption_settings.enabled",
    "Enable encryption_settings.enabled=true or remove disablement; enforce DES for CMK if required."
  )
}

deny[message] {
  rc := tf.resources_of_type("azurerm_managed_disk")[_]
  a := tf.after(rc)

  labels := a.tags
  labels != null
  labels.require_cmek == "true"

  not a.disk_encryption_set_id

  message := msg.deny_msg(
    control_id, cloud, category, severity,
    tf.addr(rc),
    "disk_encryption_set_id (missing)",
    "Attach a Disk Encryption Set (CMK) when tags.require_cmek=true."
  )
}
