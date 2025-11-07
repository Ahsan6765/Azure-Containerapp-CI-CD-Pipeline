variable "acr_name" {}
variable "resource_group_name" {}
variable "location" {}
variable "acr_image_name" {
  description = "The name of the image to build and push"
  type        = string
}

variable "acr_image_tag" {
  description = "The tag of the image to build and push"
  type        = string
}