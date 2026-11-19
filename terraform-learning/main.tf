resource "aws_s3_bucket" "tf-learning-bucket" {
  bucket = "${var.owner}-tf-learning-bucket"

  tags = {
    project = "terraform-learning"
    owner   = var.owner
  }
}

resource "aws_s3_bucket_versioning" "tf-learning-bucket-object" {
  bucket = aws_s3_bucket.tf-learning-bucket.id
  versioning_configuration {
    status = "Enabled"
  }
}