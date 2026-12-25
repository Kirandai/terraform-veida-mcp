module "veida_mcp" {
  source = "../.."

  default_model = "gpt-image-2-6"
  plan_tier     = "plus"
  resolution    = "4K"
  batch_count   = 16
}

output "cursor_mcp_json" {
  value = module.veida_mcp.cursor_mcp_json
}

output "recommended_plan" {
  value = module.veida_mcp.recommended_plan
}
