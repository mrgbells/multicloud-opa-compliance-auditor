terraform {
  required_providers {
    google = { source = "hashicorp/google", version = ">= 5.0" }
  }
}

provider "google" {
  project = "example"
  region  = "us-central1"
}

resource "google_compute_firewall" "db_world" {
  name    = "fw-db-world"
  network = "default"
  direction = "INGRESS"
  source_ranges = ["::/0"]

  allow {
    protocol = "tcp"
    ports    = ["5432", "3306", "27017"]
  }
}
