terraform {
  backend "gcs" {
    bucket = "dltest-tf-state"
    prefix = "terraform/state"
  }
}
