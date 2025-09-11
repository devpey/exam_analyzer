class ExamsController < ApplicationController
  require 'pdf-reader'
  require 'rtesseract'
  require 'json'

  skip_forgery_protection

  def new
    @exam = Exam.new
  end

  def create
    creator = ExamsManager::Creator.new(exam_params)
    @exam = creator.create

    if @exam
      render json: @exam, status: :created
    else
      render json: { error: "Erro ao processar o exame" }, status: :unprocessable_entity
    end
  rescue => e
    Rails.logger.error "Erro no controller: #{e.message}"
    render json: { error: "Erro inesperado ao processar o exame" }, status: :internal_server_error
  end

  def show
    @exam = Exam.find(params[:id])
  end

  private

  def exam_params
    params.require(:exam).permit(:file)
  end
end
