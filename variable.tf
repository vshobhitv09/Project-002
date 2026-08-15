variable "rg_name" {}
variable "rg_region" {}
variable "rg_tags" {
  type = map(string)
}
variable "vnets" {}
variable "subnets" {}
variable "vms" {}
variable "nics" {}