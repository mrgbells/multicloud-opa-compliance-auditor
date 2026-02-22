terraform {
  required_providers {
    google = { source = "hashicorp/google", version = ">= 5.0" }
  }
}

provider "google" {
  project = "example"
  region  = "us-central1"
}

resource "google_compute_firewall" "ssh_corp" {
  name    = "fw-ssh-corp"
  network = "default"
  direction = "INGRESS"
  source_ranges = ["203.0.113.10/32"]

  allow {
    protocol = "tcp"
    ports    = ["22"]
  }
}
