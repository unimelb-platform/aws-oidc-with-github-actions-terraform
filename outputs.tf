output "iam_role" {
  value = try(aws_iam_role.github[0], null)
}

output "assume_role_policy" {
  value       = local.assume_role_policy
  description = "The assume role policy document for the IAM role."
}
