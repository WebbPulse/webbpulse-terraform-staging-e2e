terraform {
  required_version = ">= 1.11"

  required_providers {
    random = {
      source  = "hashicorp/random"
      version = "~> 3.6"
    }
  }
}

resource "random_pet" "first_run" {
  length = 2
}

output "greeting" {
  description = "Name the run generated, proving the plan and the apply both reached the state bucket"
  value       = random_pet.first_run.id
}

output "broken_reference" {
  description = "Refers to a resource that does not exist so the plan fails with diagnostics"
  value       = random_pet.missing.id
}

output "broken_attribute" {
  description = "Refers to an attribute that does not exist so the plan reports a second error"
  value       = random_pet.first_run.not_an_attribute
}
