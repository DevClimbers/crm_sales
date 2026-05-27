module Audit
  class AiAnalysisService
    SKILL_PATH = Rails.root.join("app/ai/skills/seo_audit.md")
    MODEL      = "claude-sonnet-4-6"
    MAX_TOKENS = 2048

    TOOL_DEFINITION = {
      name:        "web_audit_result",
      description: "Structured result of the web/SEO audit",
      input_schema: {
        type: "object",
        properties: {
          overall_score:   { type: "integer", minimum: 0, maximum: 100 },
          summary:         { type: "string" },
          issues: {
            type: "array",
            items: {
              type: "object",
              properties: {
                category:    { type: "string", enum: %w[seo performance accessibility copy cro] },
                severity:    { type: "string", enum: %w[high medium low] },
                description: { type: "string" }
              },
              required: %w[category severity description]
            }
          },
          recommendations: { type: "array", items: { type: "string" } },
          copy_analysis:   { type: "string" },
          cro_analysis:    { type: "string" }
        },
        required: %w[overall_score summary issues recommendations]
      }
    }.freeze

    def initialize
      @client       = Anthropic::Client.new(api_key: ENV.fetch("ANTHROPIC_API_KEY"))
      @skill_prompt = File.read(SKILL_PATH)
    end

    def analyze(url:)
      response = @client.messages.create(
        model:       MODEL,
        max_tokens:  MAX_TOKENS,
        system:      @skill_prompt,
        tools:       [ TOOL_DEFINITION ],
        tool_choice: { type: "tool", name: "web_audit_result" },
        messages:    [ { role: "user", content: "Audita este sitio web: #{url}" } ]
      )

      tool_use = response.content.find { |b| b.type == "tool_use" }
      tool_use&.input
    rescue => e
      Rails.logger.error "AiAnalysisService failed for #{url}: #{e.message}"
      nil
    end
  end
end
