variable "iam_users" {
  description = "list of developers usernames"
  type = list(string)
}
variable "bucket_environments" {
  description = "Map of environments and their environment tags"
  type = map(string)
}
