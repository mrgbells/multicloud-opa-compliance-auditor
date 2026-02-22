terraform {
  required_providers {
    google = { source = "hashicorp/google", version = ">= 5.0" }
  }
}

provider "google" {
  project = "example"
  region  = "us-central1"
}

resource "google_storage_bucket" "b" {
  name = "bucket-bad-acl"
  uniform_bucket_level_access {
    enabled = false
  }
}

resource "google_storage_bucket_acl" "acl" {
  bucket = google_storage_bucket.b.name
}
