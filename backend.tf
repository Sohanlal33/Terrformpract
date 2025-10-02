terraform {
  backend "s3" {
    bucket = "timestamp-bucket-app1445"
    region = "us-east-1"
    key = "eks/terraform.tfstate"
  }
}
