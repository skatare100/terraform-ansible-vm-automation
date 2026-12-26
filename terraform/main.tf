terraform {
  required_version = ">= 1.4.0"
}

resource "terraform_data" "vm_lifecycle" {
  triggers_replace = {
    vmrun_path = var.vmrun_path
    vmx_path   = var.vmx_path
  }

  provisioner "local-exec" {
    interpreter = ["PowerShell", "-NoProfile", "-NonInteractive", "-Command"]
    command     = "& $env:VMRUN_PATH start $env:VMX_PATH nogui; if ($LASTEXITCODE -ne 0) { exit $LASTEXITCODE }"
    environment = {
      VMRUN_PATH = var.vmrun_path
      VMX_PATH   = var.vmx_path
    }
  }

  provisioner "local-exec" {
    when        = destroy
    interpreter = ["PowerShell", "-NoProfile", "-NonInteractive", "-Command"]
    command     = "& $env:VMRUN_PATH stop $env:VMX_PATH soft; if ($LASTEXITCODE -ne 0) { exit $LASTEXITCODE }"
    environment = {
      VMRUN_PATH = self.triggers_replace.vmrun_path
      VMX_PATH   = self.triggers_replace.vmx_path
    }
  }
}
