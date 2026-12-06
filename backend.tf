terraform {
  backend "s3" {
    bucket  = "said-terraform-state-2026"   # 1-ci addimdaki bucket adi
    key     = "lab5/terraform.tfstate"
    region  = "eu-north-1"
    encrypt = true
  }
}
