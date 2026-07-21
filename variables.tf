variable "oidc_url" {
  description = "The URL of the identity provider. Corresponds to the iss claim."
  type        = string
  default     = "https://token.actions.githubusercontent.com"
}

variable "client_id_list" {
  description = "A list of client IDs (also known as audiences)."
  type        = list(string)
  default     = ["sts.amazonaws.com"]
}

variable "thumbprint_list" {
  description = "A list of server certificate thumbprints for the OpenID Connect (OIDC) identity provider's server certificate(s)."
  type        = list(string)
  default     = ["6938fd4d98bab03faadb97b34396831e3780aea1"]
}

variable "github_org" {
  description = "GitHub organisation name."
  type        = string
}

variable "github_org_id" {
  description = "GitHub organisation ID for immutable sub claim."
  type        = string
  default     = "*"
}

variable "github_repositories" {
  description = "List of GitHub repository names. Used for OIDC subject claim when github_repository_name_ids is not provided. This is the default for backwards compatibility."
  type        = list(string)
  default     = []
}

variable "github_repository_name_ids" {
  description = "Map of GitHub repository names to their IDs for immutable sub claim. When provided (non-empty), this takes precedence over github_repositories. Use this for more secure, immutable OIDC subject claims."
  type        = map(string)
  default     = {}
}

variable "create_role" {
  type        = bool
  description = "(optional) Whether to create an IAM role for the OIDC provider. Defaults to true."
  default     = true
}

variable "create_provider" {
  type        = bool
  description = "(optional) Whether to create an OIDC provider. Defaults to true."
  default     = true
}

variable "iam_role_name" {
  description = "Friendly name of the role. If omitted, Terraform will assign a random, unique name."
  type        = string
  default     = "GitHubOIDCRole"
}

variable "iam_role_description" {
  description = "Description of the role"
  type        = string
  default     = "IAM role to enable GitHub OIDC access"
}

variable "iam_role_policy_arns" {
  description = "(optional) Arns of the policies to be attached to the role. Defaults to an empty list."
  type        = list(string)
  default     = []
}

variable "iam_role_inline_policies" {
  type        = map(string)
  description = "(optional) map of inline policies to attach to role. Defaults to an empty map."
  default     = {}
}

variable "max_session_duration" {
  default     = 3600
  description = "Maximum session duration in seconds."
  type        = number
}

variable "iam_role_path" {
  default     = "/"
  description = "Path to the IAM role."
  type        = string
}
