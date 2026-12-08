mock_provider "aws" {
  mock_resource "aws_s3_bucket" {
    defaults = {
      id  = "devops-test-storage"
      arn = "arn:aws:s3:::devops-test-storage"
    }
  }
}

run "verify_storage_configuration" {
  command = apply

  module {
    source = "./modules/storage"
  }

  variables {
    bucket_name = "devops-test-storage"
  }

  assert {
    condition = (
      output.bucket_arn == "arn:aws:s3:::devops-test-storage"
    )

    error_message = "The bucket ARN is incorrect."
  }

  assert {
    condition = (
      aws_s3_bucket_versioning.storage.versioning_configuration[0].status == "Enabled"
    )

    error_message = "Bucket versioning must be enabled."
  }
}