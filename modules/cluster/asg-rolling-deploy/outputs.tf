output "asg_arn" {

  value = aws_autoscaling_group.example.arn
  description = "The Public IP address of the web server"
}

output "asg_name" {

  value = aws_autoscaling_group.example.name
  description = "The Auto sccaling group namer"
}

output "instance_security_group_id" {
  value = aws_security_group.instance.id
  description = "The ID of the ECE Instance  Security Group"
}
