variable "use_emulator" {
  description = "Use the local AWS Emulator instead of AWS."
  type        = bool
  default     = false
}

variable "aws_region" {
  description = "AWS region for Project Bedrock."
  type        = string
  default     = "us-east-1"
}

variable "student_id" {
  description = "Normalized student ID."
  type        = string
  default     = "altsoebar0260269"
}

variable "project_tag" {
  description = "Required Project tag value."
  type        = string
  default     = "barakat-2026-capstone"
}
