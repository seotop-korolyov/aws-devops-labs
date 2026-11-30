resource "local_file" "configuration" {
  filename = "${path.module}/configuration.txt"
  content  = "Application configuration managed by Terraform.\n"
}
