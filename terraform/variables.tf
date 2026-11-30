variable "yc_token" {
  description = "Yandex Cloud OAuth token"
  type        = string
  sensitive   = true
}

variable "yc_cloud_id" {
  description = "Yandex Cloud ID"
  type        = string
}

variable "yc_folder_id" {
  description = "Yandex Cloud Folder ID"
  type        = string
}

variable "ssh_public_key" {
  description = "Path to SSH public key"
  type        = string
  default     = "~/.ssh/ssh-key-1771586047288.pub"
}

variable "db_password" {
  description = "MySQL database password"
  type        = string
  sensitive   = true
}

variable "sa_key_file" {
  description = "Path to Yandex Cloud service account authorized key file (JSON)"
  type        = string
  default     = "authorized_key.json"
}
