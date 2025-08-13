output "vpc_id" {
 description = "vpc id"
 value = aws_vpc.main_vpc.id
}

output "app-1_sub_id" {
 description = "app 1 subnet id"
 value = aws_subnet.app-1_subnet.id
}

output "app-2_sub_id" {
 description = "app 2 subnet id"
 value = aws_subnet.app-2_subnet.id
}

output "IGW_id" {
 description = "internet gateway id"
 value = aws_internet_gateway.main_IGW.id
}

output "rt_id" {
 description = "route table id"
 value = aws_route_table.main_rt.id
}

output "app-1_eni_id" {
 description = "app 1 eni id"
 value = aws_network_interface.app-1_eni.id
}

output "app-1_pri_ip" {
 description = "app 1 private ip"
 value = aws_network_interface.app-1_eni.private_ip
}

output "app-2_eni_id" {
 description = "app 1 eni id"
 value = aws_network_interface.app-2_eni.id
}

output "app-2_pri_ip" {
 description = "app 2 private ip"
 value = aws_network_interface.app-2_eni.private_ip
}

output "app-1_eip_id" {
 description = "app 1 eip id"
 value = aws_eip.app-1_eip.id
}

output "app-1_pub_ip" {
 description = "app 1 public ip"
 value = aws_eip.app-1_eip.public_ip
}

output "app-2_eip_id" {
 description = "app 2 eip id"
 value = aws_eip.app-2_eip.id
}

output "app-2_pub_ip" {
 description = "app 2 public ip"
 value = aws_eip.app-2_eip.public_ip
}
