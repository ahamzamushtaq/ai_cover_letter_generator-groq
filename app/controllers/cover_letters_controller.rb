class CoverLettersController < ApplicationController
  def create
    @cover_letter = GroqService.generate_cover_letter(
  job_description: params[:job_description],
  skills: params[:skills],
  experience: params[:experience]
)

    render "pages/result"
  end
end