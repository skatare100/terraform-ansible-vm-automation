# VMware VM automation with Terraform and Ansible

This project demonstrates a local Windows workflow that starts and stops an existing VMware Workstation virtual machine with Terraform, then configures a reachable Linux guest with Ansible.

It does not create a VM from scratch or provision VirtualBox infrastructure. Create the VM in VMware Workstation first and provide its local .vmx path.

## Prerequisites
- Windows with VMware Workstation installed.
- Terraform 1.4 or later.
- Ansible available in a Linux/WSL or other supported control environment.
- An existing Debian/Ubuntu Linux guest with SSH enabled and a user/key configured. The Ansible playbook uses apt, so other distributions are not supported yet.
- Network connectivity from the Ansible control host to the guest.

## Run
1. Create or import your Linux VM in VMware Workstation.
2. Copy terraform/terraform.tfvars.example to terraform/terraform.tfvars and set the local paths.
3. From terraform/, run terraform init, terraform fmt -check, terraform validate, terraform plan, and terraform apply.
4. Copy ansible/inventory.example.ini to ansible/inventory.ini and replace the example IP, SSH user, and key path.
5. Install any required Ansible collections and run ansible-playbook -i ansible/inventory.ini ansible/playbook.yml. The playbook waits up to 5 minutes for SSH to become reachable, so it can be run straight after terraform apply while the guest is still booting.
6. When finished, run terraform destroy from the Terraform directory to request a graceful VM stop.

## Behavior and limitations
Terraform invokes VMware vmrun.exe through a local PowerShell provisioner. After apply, terraform output shows the configured paths and the Ansible next step; Terraform does not discover the guest IP or verify actual VM power state, so the inventory address must be correct. This is workstation automation, not a cloud-portable module. The VM must already exist and both paths must be valid on the Windows machine running Terraform. Terraform does not manage virtual hardware or disks.

Provisioner-based lifecycle actions can fail if the workstation is offline or VMware cannot be invoked. Review the plan before applying it.

## Security
Local VM descriptors, Terraform state, backups, provider caches, and machine-specific variables are excluded from version control. Never commit SSH private keys, credentials, or VM disks. Keep real inventory and terraform.tfvars files local.

Terraform state may contain sensitive metadata. Use protected remote state for shared workflows. Removing state from the latest commit does not erase earlier history; review history and rotate any credentials that may have been exposed.

## Validation
GitHub Actions checks Terraform formatting/validation and Ansible playbook syntax. It does not start a VM or connect to a guest.
