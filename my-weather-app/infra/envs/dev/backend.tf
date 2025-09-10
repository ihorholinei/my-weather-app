terraform {
  backend "s3" {
    bucket         = "ihor-eks-tfstate-weather-app"
    key            = "envs/dev/terraform.tfstate"
    region         = "us-east-1"
    dynamodb_table = "tf-locks"
    encrypt        = true
  }
}
