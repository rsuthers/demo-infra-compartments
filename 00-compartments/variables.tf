variable "root_compartment_ocid" {
  description = "OCID of root compartment (tenancy OCID)"
  type        = string
}

variable "region" {
  description = "OCI region"
  type        = string
}

variable "default_tags" {
  description = "Default tags applied to all compartments"
  type        = map(string)
  default = {
    managed_by = "terraform"
    layer      = "foundation"
	stack      = "compartments"
  }
}