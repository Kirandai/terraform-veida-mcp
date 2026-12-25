locals {
  model_pages = {
    "veida-image-v1" = "https://veida.ai/"
    "gpt-image-2-6"  = "https://veida.ai/image/gpt-image-2-6"
    "gpt-image-2-5"  = "https://veida.ai/image/gpt-image-2-5"
    "nano-banana-3"  = "https://veida.ai/image/nano-banana-3"
    "seedream-5-5"   = "https://veida.ai/image/seedream-5-5"
  }

  tier_specs = {
    free = {
      monthly_usd    = 0
      max_resolution = "1K"
      slots          = 1
      models_scope   = "Veida AI Image v1 unlimited with Google sign-in"
    }
    basic = {
      monthly_usd    = 14.99
      max_resolution = "2K"
      slots          = 1
      models_scope   = "Unlimited GPT Image 2.5 and GPT Image 2.6 up to 2K, commercial rights, no watermark"
    }
    plus = {
      monthly_usd    = 24.99
      max_resolution = "4K"
      slots          = 2
      models_scope   = "All 14 models unlimited up to 4K, commercial rights, no watermark"
    }
    pro = {
      monthly_usd    = 89.99
      max_resolution = "4K"
      slots          = 4
      models_scope   = "All 14 models unlimited up to 4K, commercial rights, no watermark"
    }
    max = {
      monthly_usd    = 149.99
      max_resolution = "4K"
      slots          = 8
      models_scope   = "All 14 models unlimited up to 4K, commercial rights, no watermark"
    }
  }

  needs_plus_or_higher = (
    var.resolution == "4K" ||
    contains(["nano-banana-3", "seedream-5-5"], var.default_model) ||
    var.batch_count > 10
  )

  recommended_tier = local.needs_plus_or_higher ? (var.batch_count > 40 ? "pro" : "plus") : (var.default_model == "veida-image-v1" ? "free" : "basic")

  mcp_server_entry = {
    type      = "streamable-http"
    url       = var.mcp_endpoint
    transport = "http"
    headers = {
      Authorization = "Bearer $${VEIDA_API_KEY}"
    }
  }

  claude_desktop_config = {
    mcpServers = {
      veida-ai = local.mcp_server_entry
    }
  }

  cursor_config = {
    mcpServers = {
      veida-ai = {
        url = var.mcp_endpoint
        headers = {
          Authorization = "Bearer $${VEIDA_API_KEY}"
        }
      }
    }
  }
}
