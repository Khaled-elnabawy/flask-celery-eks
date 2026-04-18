##############################################
# Variable Values — Customize as needed
##############################################

region             = "us-east-1"
cluster_name       = "flask-celery-eks"
cluster_version    = "1.31"
vpc_cidr           = "10.0.0.0/16"
node_instance_type = "t3.medium"
node_desired_size  = 2
node_min_size      = 2
node_max_size      = 4
project_name       = "flask-celery"

