resource "null_resource" "local_test" {

  triggers = {
    message = "Hello from Terraform Provisioner"
  }

  provisioner "local-exec" {
    command = "echo Hello from Terraform Provisioner"
  }
}