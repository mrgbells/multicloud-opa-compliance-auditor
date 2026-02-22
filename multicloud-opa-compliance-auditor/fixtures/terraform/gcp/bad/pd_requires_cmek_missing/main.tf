terraform {
  required_providers {
    google = { source = "hashicorp/google", version = ">= 5.0" }
  }
}

provider "google" {
  project = "example"
  zone    = "us-central1-a"
}

resource "google_compute_disk" "bad_cmek" {
  name  = "pd-bad-cmek"
  type  = "pd-standard"
  zone  = "us-central1-a"
  size  = 50

  labels = {
    require_cmek = "true"
  }
}
