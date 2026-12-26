output "vmx_path" {
  description = "Path to the VMware .vmx file Terraform starts and stops."
  value       = var.vmx_path
}

output "vmrun_path" {
  description = "Path to the VMware Workstation vmrun executable used for lifecycle actions."
  value       = var.vmrun_path
}

output "next_step" {
  description = "What to run after apply. Terraform does not discover the guest IP or verify power state; Ansible waits for SSH using the inventory address."
  value       = "Copy ansible/inventory.example.ini to ansible/inventory.ini, set the guest IP/SSH user/key, then run: ansible-playbook -i ansible/inventory.ini ansible/playbook.yml"
}
