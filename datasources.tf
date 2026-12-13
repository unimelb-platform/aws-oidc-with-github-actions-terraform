data "aws_iam_openid_connect_provider" "github" {
  for_each = var.create_provider ? toset([]) : toset(["github"])
  url      = var.oidc_url
}

locals {
  provider_arn = var.create_provider ? aws_iam_openid_connect_provider.github[0].arn : data.aws_iam_openid_connect_provider.github["github"].arn

  sub_values = length(var.github_repository_name_ids) > 0 ? flatten([
    for repo, id in var.github_repository_name_ids : ["repo:${var.github_org}@${var.github_org_id}/${repo}@${id}:*"]
    ]) : flatten([
    for repo in var.github_repositories : ["repo:${var.github_org}/${repo}:*"]
  ])

  assume_role_policy = jsonencode({
    Version = "2012-10-17"
    Statement = [{
      Sid       = "1"
      Effect    = "Allow"
      Action    = "sts:AssumeRoleWithWebIdentity"
      Principal = { Federated = local.provider_arn }
      Condition = { StringLike = { "token.actions.githubusercontent.com:sub" = local.sub_values } }
    }]
  })
}
