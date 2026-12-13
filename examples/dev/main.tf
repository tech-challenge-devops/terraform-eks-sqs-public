provider "aws" {
  region = "us-east-1"
}

module "sqs" {
  source = "../.."

  queue_name = "togglemaster-dev-evaluation-events"

  tags = {
    Project     = "togglemaster"
    Environment = "dev"
    ManagedBy   = "terraform"
  }
}

output "queue_url" {
  value = module.sqs.queue_url
}
