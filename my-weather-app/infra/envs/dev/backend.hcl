bucket         = "ihor-eks-tfstate-weather-app"   
key            = "dev/terraform.tfstate"
region         = "us-east-1"
dynamodb_table = "tf-locks"
encrypt        = true