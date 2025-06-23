data "aws_caller_identity" "this" {}
data "aws_eks_cluster_auth" "this" {
  name = module.eks.cluster_name
}

provider "helm" {
  kubernetes {
    host                   = module.eks.cluster_endpoint
    token                  = data.aws_eks_cluster_auth.this.token
    cluster_ca_certificate = base64decode(module.eks.cluster_certificate_authority_data)
  }
}

module "eks" {
  source  = "terraform-aws-modules/eks/aws"
  version = "20.33.1"

  cluster_name    = var.cluster_name
  cluster_version = var.cluster_version
  cluster_addons  = var.cluster_addons

  enable_cluster_creator_admin_permissions = var.enable_cluster_creator_admin_permissions
  node_security_group_additional_rules     = var.eks_node_security_group_additional_rules
  access_entries = var.enable_cluster_sso_admin_access ? merge({
    admin = {
      principal_arn = "arn:aws:iam::${data.aws_caller_identity.this.account_id}:role/aws-reserved/sso.amazonaws.com/${var.sso_role_name}"
      user_name     = "arn:aws:sts::${data.aws_caller_identity.this.account_id}:assumed-role/${var.sso_role_name}/{{SessionName}}"

      policy_associations = {
        admin = {
          policy_arn = "arn:aws:eks::aws:cluster-access-policy/AmazonEKSClusterAdminPolicy"
          access_scope = {
            type       = "cluster"
            namespaces = []
          }
        }
      }
    }
  }, var.cluster_access_entries) : var.cluster_access_entries

  cluster_endpoint_public_access = var.cluster_endpoint_public_access

  eks_managed_node_groups = var.eks_managed_node_groups

  subnet_ids = slice(module.vpc["idp_vpc"].private_subnets, 0, 2)

  vpc_id     = module.vpc["idp_vpc"].vpc_id
  depends_on = [module.vpc]
}


resource "helm_release" "descheduler" {
  name       = "descheduler"
  repository = "https://kubernetes-sigs.github.io/descheduler/"
  chart      = "descheduler"
  version    = "0.32.2"
  namespace  = "kube-system"
  depends_on = [module.eks]
}

resource "helm_release" "node_termination_handler" {
  name       = "node-termination-handler"
  repository = "https://aws.github.io/eks-charts/"
  chart      = "aws-node-termination-handler"
  version    = "0.21.0"
  namespace  = "kube-system"
  depends_on = [module.eks]

  set {
    name  = "enableRebalanceMonitoring"
    value = "true"
  }
  set {
    name  = "enableRebalanceDraining"
    value = "true"
  }
}
