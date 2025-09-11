class ExamsController < ApplicationController
  require 'pdf-reader'
  require 'rtesseract'
  require 'json'

  def new
    @exam = Exam.new
  end

  def create
    creator = ExamsManager::Creator.new(exam_params)
    @exam = creator.create

    if @exam
      redirect_to @exam, notice: "Exame classificado com sucesso!"
    else
      @exam = Exam.new(exam_params)
      render :new, alert: "Erro ao processar o exame."
    end
  rescue => e
    Rails.logger.error "Erro no controller: #{e.message}"
    @exam = Exam.new(exam_params)
    render :new, alert: "Erro inesperado ao processar o exame."
  end

  def show
    @exam = Exam.find(params[:id])
  end

  private

  def exam_params
    params.require(:exam).permit(:file)
  end
end
