data "terraform_remote_state" "network" {
    backend = "remote"
    config = {
      organization = "terraform-learning-organization-2026"

      workspaces = {
        name = "network_team"
      }
    }
  
}


output "network_puplic_ips" {
    description = "list of puplic ips"
    value = data.terraform_remote_state.network.outputs.public_ips
}