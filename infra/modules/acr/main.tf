
resource "azurerm_container_registry" "acr" {
  name                = var.acr_name
  resource_group_name = var.resource_group_name
  location            = var.location
  sku                 = "Basic"
  admin_enabled       = true
}

# resource "null_resource" "acr_build_image" {
#   provisioner "local-exec" {
#     command = <<EOT
# az acr build --registry ${azurerm_container_registry.acr.name} `
#   --image ${var.acr_image_name}:${var.acr_image_tag} `
#   --resource-group ${var.resource_group_name} `
#   ${path.module}/../../app
# EOT

#     interpreter = ["PowerShell", "-Command"]
#   }

#   depends_on = [azurerm_container_registry.acr]
# }



# resource "null_resource" "acr_build_image" {
#   provisioner "local-exec" {
#     interpreter = ["/bin/bash", "-c"]
#     command = <<EOT
#       az acr build --registry devacr1234567 \
#         --image myapp:latest \
#         --resource-group dev-container-rg \
#         ../../app
#     EOT
#   }

#   depends_on = [azurerm_container_registry.acr]
# }


