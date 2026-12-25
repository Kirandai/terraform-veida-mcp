output "mcp_server_config" {
  description = "Structured Streamable HTTP MCP endpoint configuration for Veida AI."
  value       = local.mcp_server_entry
}

output "claude_desktop_mcp_json" {
  description = "JSON snippet ready to merge into claude_desktop_config.json."
  value       = jsonencode(local.claude_desktop_config)
}

output "cursor_mcp_json" {
  description = "JSON snippet ready to merge into .cursor/mcp.json."
  value       = jsonencode(local.cursor_config)
}

output "openai_client_env" {
  description = "Environment variables for OpenAI-compatible SDKs targeting Veida AI /api/v1."
  value = {
    OPENAI_BASE_URL     = var.api_base_url
    VEIDA_DEFAULT_MODEL = var.default_model
    VEIDA_RESOLUTION    = var.resolution
    VEIDA_BATCH_COUNT   = tostring(var.batch_count)
  }
}

output "selected_model_url" {
  description = "Canonical Veida AI workspace URL for the selected model."
  value       = local.model_pages[var.default_model]
}

output "recommended_plan" {
  description = "Recommended Veida AI unlimited plan metadata for the requested model, resolution, and batch size."
  value = merge(
    { tier = local.recommended_tier },
    local.tier_specs[local.recommended_tier]
  )
}
