class PipelineStagesController < ApplicationController
  def create
    @stage          = PipelineStage.new(stage_params)
    @stage.position = PipelineStage.maximum(:position).to_i + 1
    @stage.save!
    redirect_to search_config_path
  end

  def update
    @stage = PipelineStage.find(params[:id])
    @stage.update!(stage_params)
    redirect_to search_config_path
  end

  def destroy
    @stage = PipelineStage.find(params[:id])
    if @stage.destroy
      redirect_to search_config_path
    else
      redirect_to search_config_path, alert: @stage.errors.full_messages.to_sentence
    end
  end

  def reorder
    params[:ids].each_with_index do |id, index|
      PipelineStage.find(id).update_column(:position, index + 1)
    end
    head :ok
  end

  private

  def stage_params
    params.require(:pipeline_stage).permit(:name, :color)
  end
end
