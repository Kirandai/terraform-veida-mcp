# terraform-veida-mcp

Unlimited free AI image generator. Sign in with Google to make pictures and edit your own photos on Veida AI Image v1 with no limit and no card.

Zero-provider Terraform and OpenTofu module that generates deterministic Streamable HTTP MCP client configs (`claude_desktop_config.json`, `.cursor/mcp.json`), OpenAI-compatible `/api/v1` environment maps, and unlimited plan recommendations for [Veida AI](https://veida.ai/) and its [bulk image generator](https://veida.ai/image/bulk-image-generator) workflows.

## Usage

```hcl
module "veida_mcp" {
  source  = "Kirandai/mcp/veida"
  version = "~> 0.1"

  default_model = "gpt-image-2-6"
  plan_tier     = "plus"
  resolution    = "4K"
  batch_count   = 16
}

output "cursor_mcp_json" {
  value = module.veida_mcp.cursor_mcp_json
}
```

## Paid Unlimited Plan Matrix

[Veida AI](https://veida.ai/) supports flat-rate unlimited image generation and photo editing for high-volume [bulk image generator](https://veida.ai/image/bulk-image-generator) runs:

| Plan | Price | Unlimited Models | Max Resolution | Commercial Rights |
| --- | --- | --- | --- | --- |
| Basic | $14.99/mo | GPT Image 2.5, GPT Image 2.6 | Up to 2K (1 slot) | Yes, no watermark |
| Plus | $24.99/mo | All 14 models | Up to 4K (2 slots) | Yes, no watermark |
| Pro | $89.99/mo | All 14 models | Up to 4K (4 slots) | Yes, no watermark |
| Max | $149.99/mo | All 14 models | Up to 4K (8 slots) | Yes, no watermark |

## Model & Commercial Workflow Links

- Main workspace & plans: https://veida.ai/ · https://veida.ai/pricing
- Flagship image models: https://veida.ai/image/gpt-image-2-6 · https://veida.ai/image/gpt-image-2-5 · https://veida.ai/image/nano-banana-3 · https://veida.ai/image/seedream-5-5
- Specialized workflows: https://veida.ai/image/nano-banana-api · https://veida.ai/image/ai-pixel-art-generator · https://veida.ai/image/ai-sprite-sheet-generator · https://veida.ai/image/ai-texture-generator · https://veida.ai/image/ai-manga-generator · https://veida.ai/image/ai-photo-retouching · https://veida.ai/image/ai-inpainting · https://veida.ai/image/3d-floor-plan-rendering
- Hosted MCP & specs: https://veida.ai/mcp · https://veida.ai/api/mcp · https://veida.ai/llms.txt
- Companion developer docs & SDKs: https://veidaai.documentationai.com/ · https://github.com/Kirandai/veida-mcp-go · https://gitlab.com/jgautam/veida-gamedev-image-toolkit · https://gitlab.com/jgautam/veida-nano-banana-api-sdk

## Inputs

| Name | Type | Default | Description |
| --- | --- | --- | --- |
| `default_model` | `string` | `"gpt-image-2-6"` | Default image model slug |
| `plan_tier` | `string` | `"plus"` | Subscription tier (`free`, `basic`, `plus`, `pro`, `max`) |
| `resolution` | `string` | `"2K"` | Output resolution (`1K`, `2K`, `4K`) |
| `batch_count` | `number` | `8` | Planned batch size (1–100) |
| `mcp_endpoint` | `string` | `"https://veida.ai/api/mcp"` | Streamable HTTP MCP URL |
| `api_base_url` | `string` | `"https://veida.ai/api/v1"` | OpenAI-compatible REST base URL |

## Outputs

- `mcp_server_config`: Streamable HTTP MCP object
- `claude_desktop_mcp_json`: JSON for Claude Desktop
- `cursor_mcp_json`: JSON for Cursor `.cursor/mcp.json`
- `openai_client_env`: Environment map for OpenAI-compatible SDKs
- `selected_model_url`: Canonical model URL on Veida AI
- `recommended_plan`: Matching unlimited plan metadata
