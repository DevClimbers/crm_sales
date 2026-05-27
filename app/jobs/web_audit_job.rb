class WebAuditJob < ApplicationJob
  queue_as :audit
  retry_on StandardError, wait: :polynomially_longer, attempts: 3

  def perform(prospect_id)
    prospect = Prospect.find(prospect_id)
    url      = prospect.website_url
    has_ssl  = url.start_with?("https://")

    pagespeed_result = nil
    ai_result        = nil

    threads = [
      Thread.new { pagespeed_result = Audit::PageSpeedService.new.analyze(url: url) },
      Thread.new { ai_result        = Audit::AiAnalysisService.new.analyze(url: url) }
    ]
    threads.each(&:join)

    audit_attrs = {
      has_ssl:     has_ssl,
      ai_analysis: ai_result,
      audited_at:  Time.current
    }.merge(pagespeed_result || {})

    audit = WebAudit.find_or_initialize_by(prospect: prospect)
    audit.update!(audit_attrs)

    Turbo::StreamsChannel.broadcast_replace_to(
      "prospect_#{prospect_id}",
      target:  "web_audit_#{prospect_id}",
      partial: "prospects/web_audit",
      locals:  { web_audit: audit }
    )
  end
end
