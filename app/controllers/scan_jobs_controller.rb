class ScanJobsController < ApplicationController
  def index
    @scan_jobs = ScanJob.includes(:search_config).order(created_at: :desc).limit(20)
  end

  def create
    if ScanJob.where(status: %w[pending running]).exists?
      respond_to do |fmt|
        fmt.html { redirect_to root_path, alert: "Ya hay un scan en curso." }
        fmt.turbo_stream { render turbo_stream: turbo_stream.replace("last_scan_card", partial: "dashboard/last_scan_running") }
      end
      return
    end

    config    = SearchConfig.current
    @scan_job = ScanJob.create!(
      search_config: config,
      trigger:       "manual",
      status:        "pending",
      started_at:    Time.current
    )
    ProspectSearchJob.perform_later(@scan_job.id)
    respond_to do |fmt|
      fmt.html { redirect_to root_path, notice: "Scan iniciado" }
      fmt.turbo_stream
    end
  end
end
