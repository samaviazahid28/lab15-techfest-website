terraform {
  backend "s3" {
    bucket  = "lab15-techfest-tfstate-476195220868"
    key     = "techfest/terraform.tfstate"
    region  = "ap-south-1"
    encrypt = true
  }
}