variable "vmrun_path" {
  description = "Absolute path to VMware Workstation vmrun.exe on the Windows host."
  type        = string
  default     = "C:/Program Files (x86)/VMware/VMware Workstation/vmrun.exe"
}

variable "vmx_path" {
  description = "Absolute path to an existing VMware virtual machine .vmx file."
  type        = string
  validation {
    condition     = endswith(lower(var.vmx_path), ".vmx")
    error_message = "vmx_path must point to a .vmx file."
  }
}
