variable "db_name" {}
variable "db_user" {}
variable "db_password" {
  sensitive = true
}

variable "subnet_ids" {
  type = list(string)
}

variable "vpc_id" {}