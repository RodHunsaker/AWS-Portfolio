terraform {
  backend "s3" {
    key          = "01-high-availability-infrastructure/terraform.tfstate"
    region       = "us-west-2"
    encrypt      = true
    use_lockfile = true
  }
}