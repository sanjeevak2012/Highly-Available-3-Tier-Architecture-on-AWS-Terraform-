output "alb_dns" {
  value = aws_lb.app_alb.dns_name
}

output "rds_endpoint" {
  value = aws_db_instance.mysql.endpoint
}

output "asg_name" {
  value = aws_autoscaling_group.app_asg.name
}