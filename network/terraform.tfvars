platform = "idp"
region   = "us-east-1"
owner    = "viacheslav-horbachov"

availability_zones = ["us-east-1a", "us-east-1b", "us-east-1c"]

vpc = {
  idp_vpc = {
    name            = "alpacked-idp-vpc-viacheslav-horbachov"
    cidr            = "10.10.0.0/16"
    service         = "vpc"
    private_subnets = ["10.10.1.0/24", "10.10.2.0/24", "10.10.3.0/24"]
    public_subnets  = ["10.10.21.0/24", "10.10.22.0/24", "10.10.23.0/24"]
    public_subnet_tags = {
      "kubernetes.io/role/elb"                             = 1
      "kubernetes.io/cluster/viacheslav-horbachov-eks-idp" = "owned"
    }
    private_subnet_tags = {
      "kubernetes.io/role/internal-elb"                    = 1
      "kubernetes.io/cluster/viacheslav-horbachov-eks-idp" = "owned"
    }
    nat_enable             = true
    single_nat_gateway     = true
    one_nat_gateway_per_az = false
  }
}

enable_cluster_sso_admin_access = true
sso_role_name                   = "AWSReservedSSO_AdministratorAccess_33ab482a988bca60"

cluster_name    = "viacheslav-horbachov-eks-idp"
cluster_version = "1.32"
cluster_addons = {
  coredns = {
    addon_version               = "v1.11.4-eksbuild.2"
    resolve_conflicts_on_update = "OVERWRITE"
  }
  eks-pod-identity-agent = {
    addon_version               = "v1.3.5-eksbuild.2"
    resolve_conflicts_on_update = "OVERWRITE"
  }
  kube-proxy = {
    addon_version               = "v1.32.0-eksbuild.2"
    resolve_conflicts_on_update = "OVERWRITE"
  }
  vpc-cni = {
    addon_version               = "v1.19.3-eksbuild.1"
    resolve_conflicts_on_update = "OVERWRITE"
  }
  aws-ebs-csi-driver = {
    addon_version               = "v1.40.0-eksbuild.1"
    resolve_conflicts_on_update = "OVERWRITE"
  }
}

#  EKS K8s API cluster needs to be able to talk with the EKS worker nodes with port 15017/TCP and 15012/TCP which is used by Istio
#  Istio in order to create sidecar needs to be able to communicate with webhook and for that network passage to EKS is needed.
eks_node_security_group_additional_rules = {
  ingress_15017 = {
    description                   = "Cluster API - Istio Webhook namespace.sidecar-injector.istio.io"
    protocol                      = "TCP"
    from_port                     = 15017
    to_port                       = 15017
    type                          = "ingress"
    source_cluster_security_group = true
  }
  ingress_15012 = {
    description                   = "Cluster API to nodes ports/protocols"
    protocol                      = "TCP"
    from_port                     = 15012
    to_port                       = 15012
    type                          = "ingress"
    source_cluster_security_group = true
  }
  ingress_32734 = {
    description                   = "Healthcheck https for istio ingress"
    protocol                      = "TCP"
    from_port                     = 443
    to_port                       = 32734
    type                          = "ingress"
    source_cluster_security_group = true
  }
  ingress_31160 = {
    description                   = "Healthcheck http for istio ingress"
    protocol                      = "TCP"
    from_port                     = 80
    to_port                       = 31160
    type                          = "ingress"
    source_cluster_security_group = true
  }
}

eks_managed_node_groups = {
  default = {
    ami_type       = "AL2_x86_64"
    capacity_type  = "SPOT"
    instance_types = ["t3.large", "t3a.large", "t3.xlarge"]
    min_size       = 1
    max_size       = 2
    desired_size   = 1
  }
  on_demand = {
    ami_type       = "AL2_x86_64"
    capacity_type  = "ON_DEMAND"
    instance_types = ["t3.large"]
    min_size       = 1
    max_size       = 2
    desired_size   = 1
  }
}
