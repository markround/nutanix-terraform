variable "create_user" {
  description = "Whether to create the Prism Central local user account and the authorization policies that bind to it. When false, only the roles are created."
  type        = bool
  default     = true
}

variable "username" {
  description = "Username for the NKP local user account."
  type        = string
  default     = "nkp"
}

variable "user_description" {
  description = "Description attached to the NKP local user account."
  type        = string
  default     = "NKP User Account"
}

variable "email_id" {
  description = "Email address for the NKP local user account."
  type        = string
  default     = "nkp@example.com"
}

variable "user_type" {
  description = "Type of the NKP user account (e.g. LOCAL, SAML, LDAP, SERVICE_ACCOUNT). NKP uses a LOCAL service account by default."
  type        = string
  default     = "LOCAL"
}

variable "first_name" {
  description = "First name for the NKP local user account."
  type        = string
  default     = "NKP"
}

variable "last_name" {
  description = "Last name for the NKP local user account."
  type        = string
  default     = "Account"
}

variable "password" {
  description = "Password for the NKP local user account. If null (the default), a random password is generated and exposed via the nkp_password output."
  type        = string
  default     = null
  sensitive   = true
}

variable "password_length" {
  description = "Length of the generated password. Only used when var.password is null."
  type        = number
  default     = 16

  validation {
    condition     = var.password_length >= 8
    error_message = "password_length must be at least 8 characters."
  }
}

variable "enable_pc76_operations" {
  description = "Whether to add the extra operations required on Prism Central 7.6 or later to the NKP and CSI roles. Only set this to true when targeting PC 7.6+, as the operations do not exist on earlier versions."
  type        = bool
  default     = false
}
