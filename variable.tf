 
variable "s3_bucket_name" {
  type    = string
  default = "my-3tier-bucket-tf"
}

variable "vpc_cidr" {
  default = "10.0.0.0/16"
}

variable "pub_cidr" {
  default = "10.0.16.0/20"
}

variable "pvt_cidr" {
  default = "10.0.0.0/20"
}

variable "pvt_cidr2" {
  default = "10.0.32.0/20"
}

variable "az1" {
  default = "ap-south-1a"
}

variable "az2" {
  default = "ap-south-1b"
}

variable "Project_name" {
  default = "3-Tier"
}

variable "igw_cidr" {
  default = "0.0.0.0/0"
}

variable "ami_id" {
  default = "ami-00ca570c1b6d79f36"
}

variable "instance_type" {
  type    = string
  default = "t3.micro"
}

variable "key_pair" {
  default = "jenkins"
}

variable "tags" {
  type = map(string)
  default = {
    Environment = "dev"
    Owner       = "rohan"
  }
}
