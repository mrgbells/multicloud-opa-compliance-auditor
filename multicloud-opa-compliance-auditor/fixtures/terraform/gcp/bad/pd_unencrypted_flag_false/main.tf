terraform {
  required_providers {
    google = { source = "hashicorp/google", version = ">= 5.0" }
  }
}

provider "google" {
  project = "example"
  zone    = "us-central1-a"
}

resource "google_compute_disk" "bad_flag" {
  name  = "pd-bad-flag"
  zone  = "us-central1-a"
  size  = 10
}
