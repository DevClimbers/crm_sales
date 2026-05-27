class ScheduledScanJob < ApplicationJob
  queue_as :default

  MAX_SCANS_PER_DAY = 1

  def perform
    config = SearchConfig.current
    return unless config.auto_scan_enabled

    today_count = ScanJob.where(trigger: "scheduled")
                         .where(created_at: Time.current.all_day)
                         .count
    return if today_count >= MAX_SCANS_PER_DAY

    min_hours  = [ config.auto_scan_interval_hours, 12 ].max
    last_scan  = ScanJob.where(trigger: "scheduled").order(:created_at).last
    return if last_scan && last_scan.created_at > min_hours.hours.ago

    scan_job = ScanJob.create!(
      search_config: config,
      trigger:       "scheduled",
      status:        "pending",
      started_at:    Time.current
    )
    ProspectSearchJob.perform_later(scan_job.id)
  end
end
