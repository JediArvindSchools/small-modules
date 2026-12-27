
resource "aws_security_group" "instance" {

    name = "terraform-example-instance"

    ingress  {
        from_port = var.server_port
        to_port = var.server_port
        protocol = "tcp"
        cidr_blocks = ["0.0.0.0/0"]
    }

    ingress {
        from_port = 22
        to_port = 22
        protocol = "tcp"
        cidr_blocks = ["0.0.0.0/0"]
    }

    egress  {
        from_port = 0
        to_port = 0
        protocol = "-1"
        cidr_blocks = ["0.0.0.0/0"]
    }
  
}


resource "aws_launch_template" "example" {
  
  image_id = "ami-09fb708946dbb656a"
  instance_type =var.instance_type
  vpc_security_group_ids = [aws_security_group.instance.id]
  key_name = "terraform_key_pair"
  /*
    user_data = base64encode( templatefile("${path.module}/user-data.sh", {

        server_port = var.server_port   
        db_address = data.terraform_remote_state.db.outputs.address
        db_port = data.terraform_remote_state.db.outputs.port
    }))
  */

  lifecycle {
    create_before_destroy = true
  }
}


resource "aws_autoscaling_group" "example" {

  name = "example-asg"
  min_size = var.min_size
  max_size = var.max_size
  desired_capacity = 1

  target_group_arns = [aws_lb_target_group.asg.arn]
  health_check_type = "ELB"

  launch_template {
    id = aws_launch_template.example.id
    version = "$Latest"
  }
  vpc_zone_identifier = data.aws_subnets.default.ids

  tag {

    key = "Name"
    value = var.cluster_name
    propagate_at_launch = true
  }

  dynamic "tag" {
    
    for_each = {
      for key,  value in var.custom_tags : 
      key => upper(value)
      if key != "Name"
    }
    
    content {
      key = tag.key
      value = tag.value 
      propagate_at_launch = true
    }
  }
}

resource "aws_autoscaling_schedule" "scale_out_druring_business_hours" {

  count  = var.enable_autoscaling ? 1 : 0
  scheduled_action_name = "scale-out-during-business-hours"
  min_size = 1
  max_size = 2
  desired_capacity = 1
  autoscaling_group_name = aws_autoscaling_group.example.name
  recurrence = "0 9 * * 1-5"
  

}
