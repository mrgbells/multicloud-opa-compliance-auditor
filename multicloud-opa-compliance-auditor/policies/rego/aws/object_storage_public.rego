package aws.object_storage_public

import data.lib.tfplan as tf
import data.lib.msg as msg

control_id := "OBJ-001"
cloud := "aws"
category := "object-storage"
severity := "high"

deny[message] {
  rc := tf.resources_of_type("aws_s3_bucket")[_]
  a := tf.after(rc)
  acl := lower(a.acl)

  acl == "public-read" or acl == "public-read-write" or acl == "website"

  message := msg.deny_msg(
    control_id, cloud, category, severity,
    tf.addr(rc),
    "acl",
    "Set bucket ACL to private and enforce Block Public Access; remove public grants."
  )
}

deny[message] {
  rc := tf.resources_of_type("aws_s3_bucket_policy")[_]
  a := tf.after(rc)
  p := a.policy_json

  some st
  st := p.Statement[_]
  lower(st.Effect) == "allow"
  principal_is_public(st.Principal)

  message := msg.deny_msg(
    control_id, cloud, category, severity,
    tf.addr(rc),
    "policy",
    "Remove public principals; restrict to specific IAM principals or VPC endpoints."
  )
}

deny[message] {
  rc := tf.resources_of_type("aws_s3_bucket_public_access_block")[_]
  a := tf.after(rc)

  a.block_public_acls == false or
  a.block_public_policy == false or
  a.ignore_public_acls == false or
  a.restrict_public_buckets == false

  message := msg.deny_msg(
    control_id, cloud, category, severity,
    tf.addr(rc),
    "public_access_block",
    "Enable all S3 Block Public Access settings: block_public_acls/policy, ignore_public_acls, restrict_public_buckets."
  )
}

principal_is_public(p) {
  p == "*"
}

principal_is_public(p) {
  is_object(p)
  p.AWS == "*"
}

principal_is_public(p) {
  is_object(p)
  some k
  p[k] == "*"
}
