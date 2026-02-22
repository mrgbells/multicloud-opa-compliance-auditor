package azure.arm_object_storage_public

import data.lib.arm as arm
import data.lib.msg as msg

control_id := "OBJ-001"
cloud := "azure"
category := "object-storage"
severity := "high"

deny[message] {
  sa := arm.resources_of_type("Microsoft.Storage/storageAccounts")[_]
  p := arm.props(sa)

  p.allowBlobPublicAccess == true

  message := msg.deny_msg(
    control_id, cloud, category, severity,
    arm.name(sa),
    "properties.allowBlobPublicAccess",
    "Set allowBlobPublicAccess=false and restrict access via private endpoints or limited network rules."
  )
}

deny[message] {
  c := arm.resources_of_type("Microsoft.Storage/storageAccounts/blobServices/containers")[_]
  p := arm.props(c)

  pa := p.publicAccess
  pa != null
  lower(pa) != "none"

  message := msg.deny_msg(
    control_id, cloud, category, severity,
    arm.name(c),
    "properties.publicAccess",
    "Set container publicAccess to None and rely on RBAC/SAS with scoped permissions."
  )
}

deny[message] {
  sa := arm.resources_of_type("Microsoft.Storage/storageAccounts")[_]
  p := arm.props(sa)

  acls := p.networkAcls
  acls != null
  lower(acls.defaultAction) == "allow"

  no_rules := (acls.ipRules == null or count(acls.ipRules) == 0) and (acls.virtualNetworkRules == null or count(acls.virtualNetworkRules) == 0)
  no_rules

  message := msg.deny_msg(
    control_id, cloud, category, severity,
    arm.name(sa),
    "properties.networkAcls.defaultAction",
    "Set defaultAction=Deny and add ipRules or virtualNetworkRules, or use Private Endpoint."
  )
}
