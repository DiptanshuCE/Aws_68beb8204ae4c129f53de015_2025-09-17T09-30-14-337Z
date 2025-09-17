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

resource "aws_eip" "EC2EIP" {
    vpc = true
    instance = "i-0e185455f4648e0cb"
}

resource "aws_eip_association" "EC2EIPAssociation" {
    allocation_id = "eipalloc-0de168e328cdb55ce"
    instance_id = "i-0e185455f4648e0cb"
    network_interface_id = "eni-0aeacd067f944104f"
    private_ip_address = "172.31.17.204"
}
