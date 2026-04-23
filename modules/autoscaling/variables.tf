variable "launch_template_id" {}
variable "subnet_ids" {
  type = list(string)
}
variable "desired_capacity" {}
variable "min_size" {}
variable "max_size" {}