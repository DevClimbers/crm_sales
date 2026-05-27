class WebAuditsController < ApplicationController
  def create
    @prospect = Prospect.find(params[:prospect_id])
    WebAuditJob.perform_later(@prospect.id)
    redirect_to @prospect, notice: "Re-auditoría en progreso"
  end
end
