resource "random_id" "rand" {
  byte_length = 4
}

resource "aws_s3_bucket" "photo_bucket" {
  bucket = "uag-photo-bucket-${random_id.rand.hex}"

  tags = {
    Name = "UAG Photo Bucket"
    Environment = "Test"
  }
}
