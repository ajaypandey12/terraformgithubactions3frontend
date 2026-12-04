

terraform {
  backend "s3" {
    bucket       = "ajay-terraform-state-2026-demo1"
    key          = "awsinfraa/terraform.state"
    use_lockfile = true
  }
}