variable "default_model" {
  description = "Default Veida AI image model slug for generated MCP and REST client configs."
  type        = string
  default     = "gpt-image-2-6"

  validation {
    condition = contains([
      "veida-image-v1",
      "gpt-image-2-6",
      "gpt-image-2-5",
      "nano-banana-3",
      "seedream-5-5"
    ], var.default_model)
    error_message = "default_model must be one of: veida-image-v1, gpt-image-2-6, gpt-image-2-5, nano-banana-3, seedream-5-5."
  }
}

variable "plan_tier" {
  description = "Veida AI subscription tier (free, basic, plus, pro, max)."
  type        = string
  default     = "plus"

  validation {
    condition     = contains(["free", "basic", "plus", "pro", "max"], var.plan_tier)
    error_message = "plan_tier must be one of: free, basic, plus, pro, max."
  }
}

variable "resolution" {
  description = "Target image output resolution (1K, 2K, 4K)."
  type        = string
  default     = "2K"

  validation {
    condition     = contains(["1K", "2K", "4K"], var.resolution)
    error_message = "resolution must be one of: 1K, 2K, 4K."
  }
}

variable "batch_count" {
  description = "Number of images planned per batch workflow (1 to 100)."
  type        = number
  default     = 8

  validation {
    condition     = var.batch_count >= 1 && var.batch_count <= 100
    error_message = "batch_count must be between 1 and 100."
  }
}

variable "mcp_endpoint" {
  description = "Hosted Veida AI Streamable HTTP MCP endpoint URL."
  type        = string
  default     = "https://veida.ai/api/mcp"
}

variable "api_base_url" {
  description = "OpenAI-compatible Veida AI REST API base URL."
  type        = string
  default     = "https://veida.ai/api/v1"
}
