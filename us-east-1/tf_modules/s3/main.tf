terraform {
    required_providers {
        aws = {
            source = "hashicorp/aws"
            version = "~> 3.0"
        }
    }
}

provider "aws" {
    region = "us-east-1"
}

resource "aws_s3_bucket" "S3Bucket" {
    bucket = "esign-cloudtrail-logs-dev-use1"
}

resource "aws_s3_bucket" "S3Bucket2" {
    bucket = "esign-documents-dev-use1"
}

resource "aws_s3_bucket" "S3Bucket3" {
    bucket = "docutech-files"
}

resource "aws_s3_bucket" "S3Bucket4" {
    bucket = "docutech-prod"
}

resource "aws_s3_bucket" "S3Bucket5" {
    bucket = "docutech-prod-files"
}

resource "aws_s3_bucket" "S3Bucket6" {
    bucket = "infra-sync"
}

resource "aws_s3_bucket" "S3Bucket7" {
    bucket = "esign-uploads-dev-use1"
}

resource "aws_s3_bucket_policy" "S3BucketPolicy" {
    bucket = "${aws_s3_bucket.S3Bucket2.id}"
    policy = "{\"Version\":\"2012-10-17\",\"Statement\":[{\"Sid\":\"AllowGetPutDeleteForDevUser\",\"Effect\":\"Allow\",\"Principal\":{\"AWS\":\"arn:aws:iam::456297142581:user/esign-dev-user\"},\"Action\":[\"s3:GetObject\",\"s3:PutObject\",\"s3:DeleteObject\"],\"Resource\":\"arn:aws:s3:::esign-documents-dev-use1/*\"},{\"Sid\":\"DenyInsecureTransport\",\"Effect\":\"Deny\",\"Principal\":\"*\",\"Action\":\"s3:*\",\"Resource\":[\"arn:aws:s3:::esign-documents-dev-use1\",\"arn:aws:s3:::esign-documents-dev-use1/*\"],\"Condition\":{\"Bool\":{\"aws:SecureTransport\":\"false\"}}},{\"Sid\":\"DenyWrongSSEIfHeaderPresent\",\"Effect\":\"Deny\",\"Principal\":\"*\",\"Action\":\"s3:PutObject\",\"Resource\":\"arn:aws:s3:::esign-documents-dev-use1/*\",\"Condition\":{\"Null\":{\"s3:x-amz-server-side-encryption\":\"false\"},\"StringNotEquals\":{\"s3:x-amz-server-side-encryption\":\"aws:kms\"}}},{\"Sid\":\"DenyWrongKMSKeyIfHeaderPresent\",\"Effect\":\"Deny\",\"Principal\":\"*\",\"Action\":\"s3:PutObject\",\"Resource\":\"arn:aws:s3:::esign-documents-dev-use1/*\",\"Condition\":{\"Null\":{\"s3:x-amz-server-side-encryption-aws-kms-key-id\":\"false\"},\"StringNotEquals\":{\"s3:x-amz-server-side-encryption-aws-kms-key-id\":\"arn:aws:kms:us-east-1:456297142581:key/46fff0e7-c380-46dd-a892-4a01f791fa93\"}}}]}"
}

resource "aws_s3_bucket_policy" "S3BucketPolicy2" {
    bucket = "${aws_s3_bucket.S3Bucket.id}"
    policy = "{\"Version\":\"2012-10-17\",\"Statement\":[{\"Sid\":\"AWSCloudTrailAclCheck\",\"Effect\":\"Allow\",\"Principal\":{\"Service\":\"cloudtrail.amazonaws.com\"},\"Action\":\"s3:GetBucketAcl\",\"Resource\":\"arn:aws:s3:::esign-cloudtrail-logs-dev-use1\"},{\"Sid\":\"AWSCloudTrailWrite\",\"Effect\":\"Allow\",\"Principal\":{\"Service\":\"cloudtrail.amazonaws.com\"},\"Action\":\"s3:PutObject\",\"Resource\":\"arn:aws:s3:::esign-cloudtrail-logs-dev-use1/AWSLogs/456297142581/*\",\"Condition\":{\"StringEquals\":{\"s3:x-amz-acl\":\"bucket-owner-full-control\"}}}]}"
}

resource "aws_s3_bucket_policy" "S3BucketPolicy3" {
    bucket = "${aws_s3_bucket.S3Bucket6.id}"
    policy = "{\"Version\":\"2012-10-17\",\"Statement\":[{\"Sid\":\"AllowPublicRead\",\"Effect\":\"Allow\",\"Principal\":\"*\",\"Action\":\"s3:GetObject\",\"Resource\":\"arn:aws:s3:::infra-sync/*\"}]}"
}

resource "aws_s3_bucket" "S3Bucket8" {
    bucket = "www.inspecto.ca"
}

resource "aws_s3_bucket_policy" "S3BucketPolicy4" {
    bucket = "${aws_s3_bucket.S3Bucket5.id}"
    policy = "{\"Version\":\"2012-10-17\",\"Statement\":[{\"Sid\":\"AllowGetPutDeleteForRole\",\"Effect\":\"Allow\",\"Principal\":{\"AWS\":\"arn:aws:iam::456297142581:role/DocuTechEC2Role\"},\"Action\":[\"s3:GetObject\",\"s3:PutObject\",\"s3:DeleteObject\"],\"Resource\":\"arn:aws:s3:::docutech-prod-files/*\"},{\"Sid\":\"DenyInsecureTransport\",\"Effect\":\"Deny\",\"Principal\":\"*\",\"Action\":\"s3:*\",\"Resource\":[\"arn:aws:s3:::docutech-prod-files\",\"arn:aws:s3:::docutech-prod-files/*\"],\"Condition\":{\"Bool\":{\"aws:SecureTransport\":\"false\"}}},{\"Sid\":\"DenyWrongSSEIfHeaderPresent\",\"Effect\":\"Deny\",\"Principal\":\"*\",\"Action\":\"s3:PutObject\",\"Resource\":\"arn:aws:s3:::docutech-prod-files/*\",\"Condition\":{\"Null\":{\"s3:x-amz-server-side-encryption\":\"false\"},\"StringNotEquals\":{\"s3:x-amz-server-side-encryption\":\"aws:kms\"}}},{\"Sid\":\"DenyWrongKMSKeyIfHeaderPresent\",\"Effect\":\"Deny\",\"Principal\":\"*\",\"Action\":\"s3:PutObject\",\"Resource\":\"arn:aws:s3:::docutech-prod-files/*\",\"Condition\":{\"Null\":{\"s3:x-amz-server-side-encryption-aws-kms-key-id\":\"false\"},\"StringNotEquals\":{\"s3:x-amz-server-side-encryption-aws-kms-key-id\":\"arn:aws:kms:us-east-1:456297142581:key/4fc18931-a2ee-4fdd-b10c-083ac17a65d3\"}}}]}"
}

resource "aws_s3_bucket" "S3Bucket9" {
    bucket = "docutech-bucket"
}

resource "aws_s3_bucket_policy" "S3BucketPolicy5" {
    bucket = "${aws_s3_bucket.S3Bucket4.id}"
    policy = "{\"Version\":\"2012-10-17\",\"Statement\":[{\"Sid\":\"AllowGetPutDeleteForRole\",\"Effect\":\"Allow\",\"Principal\":{\"AWS\":\"arn:aws:iam::456297142581:role/DocuTechEC2Role\"},\"Action\":[\"s3:GetObject\",\"s3:PutObject\",\"s3:DeleteObject\"],\"Resource\":\"arn:aws:s3:::docutech-prod/*\"},{\"Sid\":\"DenyInsecureTransport\",\"Effect\":\"Deny\",\"Principal\":\"*\",\"Action\":\"s3:*\",\"Resource\":[\"arn:aws:s3:::docutech-prod\",\"arn:aws:s3:::docutech-prod/*\"],\"Condition\":{\"Bool\":{\"aws:SecureTransport\":\"false\"}}},{\"Sid\":\"DenyWrongSSEIfHeaderPresent\",\"Effect\":\"Deny\",\"Principal\":\"*\",\"Action\":\"s3:PutObject\",\"Resource\":\"arn:aws:s3:::docutech-prod/*\",\"Condition\":{\"Null\":{\"s3:x-amz-server-side-encryption\":\"false\"},\"StringNotEquals\":{\"s3:x-amz-server-side-encryption\":\"aws:kms\"}}},{\"Sid\":\"DenyWrongKMSKeyIfHeaderPresent\",\"Effect\":\"Deny\",\"Principal\":\"*\",\"Action\":\"s3:PutObject\",\"Resource\":\"arn:aws:s3:::docutech-prod/*\",\"Condition\":{\"Null\":{\"s3:x-amz-server-side-encryption-aws-kms-key-id\":\"false\"},\"StringNotEquals\":{\"s3:x-amz-server-side-encryption-aws-kms-key-id\":\"arn:aws:kms:us-east-1:456297142581:key/4fc18931-a2ee-4fdd-b10c-083ac17a65d3\"}}}]}"
}

resource "aws_s3_bucket" "S3Bucket10" {
    bucket = "docutech-staging"
}

resource "aws_s3_bucket_policy" "S3BucketPolicy6" {
    bucket = "${aws_s3_bucket.S3Bucket7.id}"
    policy = "{\"Version\":\"2012-10-17\",\"Statement\":[{\"Sid\":\"DenyInsecureTransport\",\"Effect\":\"Deny\",\"Principal\":\"*\",\"Action\":\"s3:*\",\"Resource\":[\"arn:aws:s3:::esign-uploads-dev-use1\",\"arn:aws:s3:::esign-uploads-dev-use1/*\"],\"Condition\":{\"Bool\":{\"aws:SecureTransport\":\"false\"}}},{\"Sid\":\"DenyUnencryptedUploads\",\"Effect\":\"Deny\",\"Principal\":\"*\",\"Action\":\"s3:PutObject\",\"Resource\":\"arn:aws:s3:::esign-uploads-dev-use1/*\",\"Condition\":{\"StringNotEquals\":{\"s3:x-amz-server-side-encryption\":\"aws:kms\"}}},{\"Sid\":\"DenyIncorrectKMSKey\",\"Effect\":\"Deny\",\"Principal\":\"*\",\"Action\":\"s3:PutObject\",\"Resource\":\"arn:aws:s3:::esign-uploads-dev-use1/*\",\"Condition\":{\"StringNotEquals\":{\"s3:x-amz-server-side-encryption-aws-kms-key-id\":\"arn:aws:kms:us-east-1:456297142581:key/46fff0e7-c380-46dd-a892-4a01f791fa93\"}}}]}"
}

resource "aws_s3_bucket" "S3Bucket11" {
    bucket = "serverless-framework-deployments-us-east-2-f6007f23-582f"
}

resource "aws_s3_bucket" "S3Bucket12" {
    bucket = "docutech-smartle"
}

resource "aws_s3_bucket_policy" "S3BucketPolicy7" {
    bucket = "${aws_s3_bucket.S3Bucket10.id}"
    policy = "{\"Version\":\"2008-10-17\",\"Statement\":[{\"Sid\":\"PublicReadGetObject\",\"Effect\":\"Allow\",\"Principal\":\"*\",\"Action\":\"s3:GetObject\",\"Resource\":\"arn:aws:s3:::docutech-staging/*\"},{\"Sid\":\"AllowLambdaAccess\",\"Effect\":\"Allow\",\"Principal\":{\"AWS\":\"arn:aws:iam::456297142581:root\"},\"Action\":[\"s3:GetObject\",\"s3:PutObject\",\"s3:DeleteObject\",\"s3:ListBucket\"],\"Resource\":[\"arn:aws:s3:::docutech-staging\",\"arn:aws:s3:::docutech-staging/*\"]}]}"
}

resource "aws_s3_bucket_policy" "S3BucketPolicy8" {
    bucket = "${aws_s3_bucket.S3Bucket12.id}"
    policy = "{\"Version\":\"2012-10-17\",\"Statement\":[{\"Sid\":\"AllowPublicRead\",\"Effect\":\"Allow\",\"Principal\":\"*\",\"Action\":\"s3:GetObject\",\"Resource\":\"arn:aws:s3:::docutech-smartle/*\"}]}"
}
