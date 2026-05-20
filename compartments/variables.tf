variable "name" {
  type = string
}

variable "description" {
  type = string
}

variable "parent_id" {
  type = string
}

variable "enable_delete" {
  type    = bool
  default = false
}

variable "tags" {
  type    = map(string)
  default = {}
}