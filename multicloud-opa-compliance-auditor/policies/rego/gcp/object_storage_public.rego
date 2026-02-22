package gcp.object_storage_public

import data.lib.tfplan as tf
import data.lib.msg as msg

control_id := "OBJ-001"
cloud := "gcp"
category := "object-storage"
severity := "high"

deny[message] {
  rc := tf.resources_of_type("google_storage_bucket_iam_binding")[_]
  a := tf.after(rc)

  members := a.members
  members != null
  some i
  m := members[i]
  m == "allUsers" or m == "allAuthenticatedUsers"

  message := msg.deny_msg(
    control_id, cloud, category, severity,
    tf.addr(rc),
    "members includes allUsers/allAuthenticatedUsers",
    "Remove public members; use group/serviceAccount principals and signed URLs where needed."
  )
}

deny[message] {
  rc := tf.resources_of_type("google_storage_bucket_iam_member")[_]
  a := tf.after(rc)

  m := a.member
  m == "allUsers" or m == "allAuthenticatedUsers"

  message := msg.deny_msg(
    control_id, cloud, category, severity,
    tf.addr(rc),
    "member=allUsers/allAuthenticatedUsers",
    "Remove public IAM members; scope access to trusted principals."
  )
}

deny[message] {
  rc := tf.resources_of_type("google_storage_bucket_acl")[_]
  a := tf.after(rc)

  entries := a.predefined_acl_entities
  entries != null
  some i
  e := entries[i]
  e == "allUsers" or e == "allAuthenticatedUsers"

  message := msg.deny_msg(
    control_id, cloud, category, severity,
    tf.addr(rc),
    "ACL entries include allUsers/allAuthenticatedUsers",
    "Remove public ACL entities and enforce uniform bucket-level access (UBLA)."
  )
}

deny[message] {
  rc := tf.resources_of_type("google_storage_bucket")[_]
  a := tf.after(rc)

  ubla := a.uniform_bucket_level_access
  ubla != null
  ubla.enabled == false

  message := msg.deny_msg(
    control_id, cloud, category, severity,
    tf.addr(rc),
    "uniform_bucket_level_access.enabled=false",
    "Enable UBLA to reduce ACL-based exposure risk."
  )
}
