terraform {
  required_version = ">= 1.0"
}

provider "aws" {
  region = var.aws_region
}

module "sns" {
  source = "git::https://github.com/ayuuushhiiii/sns.git"

  sns_topic_name    = var.sns_topic_name
  email_subscribers = var.email_subscribers
}

module "eventbridge" {
  source = "git::https://github.com/ayuuushhiiii/eventbridge.git"

  sns_topic_arn = module.sns.sns_topic_arn
  environment   = var.environment
}
