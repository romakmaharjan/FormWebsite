class SubmissionsController < ApplicationController
  def index
    @submissions = Submission.all
  end

  def new
    @submission = Submission.new
  end

  def create
    @submission = Submission.new(submission_params)
    if @submission.save
      redirect_to submissions_path, notice: 'Submission was successfully created.'
    else
      render :new, status: :unprocessable_entity
    end
  end

  private

  def submission_params
    params.require(:submission).permit(:name, :address, :contact_no)
  end
end
