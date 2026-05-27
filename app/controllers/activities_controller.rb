class ActivitiesController < ApplicationController
  def create
    @prospect = Prospect.find(params[:prospect_id])
    @activity = @prospect.activities.build(activity_params)
    if @activity.save
      respond_to do |fmt|
        fmt.html { redirect_to @prospect }
        fmt.turbo_stream
      end
    else
      render "prospects/show", status: :unprocessable_entity
    end
  end

  def destroy
    @prospect = Prospect.find(params[:prospect_id])
    @activity = @prospect.activities.find(params[:id])
    @activity.destroy
    respond_to do |fmt|
      fmt.html { redirect_to @prospect }
      fmt.turbo_stream { render turbo_stream: turbo_stream.remove(@activity) }
    end
  end

  private

  def activity_params
    params.require(:activity).permit(:activity_type, :description, :scheduled_at)
  end
end
