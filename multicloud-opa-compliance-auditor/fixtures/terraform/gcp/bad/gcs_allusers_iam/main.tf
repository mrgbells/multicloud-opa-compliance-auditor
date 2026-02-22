terraform {
  required_providers {
    google = { source = "hashicorp/google", version = ">= 5.0" }
  }
}

provider "google" {
  project = "example"
  region  = "us-central1"
}

resource "google_storage_bucket_iam_binding" "public" {
  bucket = "bucket-bad-public"
  role   = "roles/storage.objectViewer"
  members = [
    "allUsers"
  ]
}
