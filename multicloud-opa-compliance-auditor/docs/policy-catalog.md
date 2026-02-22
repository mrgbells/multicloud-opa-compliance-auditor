# Policy Catalog

This repo enforces three non-negotiable controls across clouds:

1) OBJ-001: Publicly accessible object storage
2) DSK-001: Unencrypted managed disks (or missing explicit encryption setting)
3) FW-001: Firewall rules allowing world-open ingress on sensitive ports

Each deny message includes:
- [control_id][cloud][category][severity]
- resource identifier (terraform address or ARM resource name)
- failing field(s)
- recommended fix snippet

See README for usage and scripts.
