class ProspectsController < ApplicationController
  def index
    @prospects = Prospect.includes(:pipeline_stage, :web_audit)
                         .filter_by(filter_params)
                         .order(found_at: :desc)
                         .page(params[:page])
    @pipeline_stages = PipelineStage.all
  end

  def show
    @prospect = Prospect.includes(:web_audit, :activities, :pipeline_stage).find(params[:id])
    @activity = Activity.new
    @stages   = PipelineStage.all
  end

  def update
    @prospect = Prospect.find(params[:id])
    if @prospect.update(prospect_params)
      respond_to do |fmt|
        fmt.html { redirect_to @prospect }
        fmt.turbo_stream
      end
    else
      render :show, status: :unprocessable_entity
    end
  end

  private

  def prospect_params
    params.require(:prospect).permit(:pipeline_stage_id, :notes)
  end

  def filter_params
    params.permit(:city, :has_website, :min_seo, :max_seo, :category, :pipeline_stage_id, :stage_id)
  end
end
