terraform {
  required_providers {
    google = { source = "hashicorp/google", version = ">= 5.0" }
  }
}

provider "google" {
  project = "example"
  region  = "us-central1"
}

resource "google_storage_bucket_iam_binding" "private" {
  bucket = "bucket-good-private"
  role   = "roles/storage.objectViewer"
  members = [
    "group:storage-readers@example.com"
  ]
}
