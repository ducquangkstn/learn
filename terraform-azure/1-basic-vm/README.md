# Sample for basic VM

- VNET
- VM with private IP
- Bastion to ssh into the VM
```bash
z network bastion ssh --name 1-basic-bastion-host -g 1-basic-vm --target-resource-id /subscriptions/de5befcd-fbca-499f-8230-b035844b5575/resourceGroups/1-basic-vm/providers/Microsoft.Compute/virtualMachines/1-basic-vm --auth-type ssh-key --username ubuntu --ssh-key ~/.ssh/id_rsa
```