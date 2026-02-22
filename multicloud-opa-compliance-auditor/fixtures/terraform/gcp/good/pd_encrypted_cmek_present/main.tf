terraform {
  required_providers {
    google = { source = "hashicorp/google", version = ">= 5.0" }
  }
}

provider "google" {
  project = "example"
  zone    = "us-central1-a"
}

resource "google_compute_disk" "good_cmek" {
  name = "pd-good-cmek"
  zone = "us-central1-a"
  size = 50

  labels = {
    require_cmek = "true"
  }

  disk_encryption_key {
    kms_key_self_link = "projects/p/locations/l/keyRings/r/cryptoKeys/k"
  }
}
