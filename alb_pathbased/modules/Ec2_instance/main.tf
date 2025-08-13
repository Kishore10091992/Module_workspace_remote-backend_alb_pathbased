resource "aws_instance" "app-1" {
 ami = var.ami_id
 instance_type= var.instance_type
 key_name = var.keypair

 network_interface {
  device_index = 0
  network_interface_id = var.app-1_eni_id
 }

 user_data = var.app-1_userdata

 tags = {
  Name = var.app-1_tag
 }
}

resource "aws_instance" "app-2" {
 ami = var.ami_id
 instance_type = var.instance_type
 key_name = var.keypair

 network_interface {
  device_index = 0
  network_interface_id = var.app-2_eni_id
 }

 user_data = var.app-2_userdata

 tags = {
  Name = var.app-2_tag
 }
}
