class PipelineController < ApplicationController
  def index
    @stages    = PipelineStage.includes(prospects: :web_audit).all
    @prospects = Prospect.includes(:pipeline_stage, :web_audit).all
  end
end
