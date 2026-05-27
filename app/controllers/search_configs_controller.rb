class SearchConfigsController < ApplicationController
  def show
    @config    = SearchConfig.current
    @scan_jobs = ScanJob.order(created_at: :desc).limit(10)
    @stages    = PipelineStage.all
  end

  def update
    @config = SearchConfig.current
    if @config.update(config_params)
      redirect_to search_config_path, notice: "Configuración guardada"
    else
      render :show, status: :unprocessable_entity
    end
  end

  private

  def config_params
    params.require(:search_config).permit(
      :city, :country, :state, :radius_km, :auto_scan_enabled,
      :auto_scan_interval_hours, :max_prospects_per_scan
    )
  end
end
