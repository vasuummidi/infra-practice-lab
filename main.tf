#this is a terraform block
terraform {
  required_providers {
    random = {
      source  = "hashicorp/random"
      version = "3.6.0"
    }
  }
}

#this is a resource block
resource "random_pet" "example" {
  length = 2
}

#this is a output block
output "pet_name" {
  value = random_pet.example.id
}