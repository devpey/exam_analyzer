module ExamsManager
  class Creator < ApplicationManager::Creator
    attr_reader :params, :exam

    def initialize(params)
      @params = params
    end

    def create
      exam = super

      if exam && exam.file.attached?
        process_exam_file(exam)
      end

      exam
    end

    private

    def execute_creation
      @exam = Exam.new(params)

      if @exam.save
        @exam # Retorna o exam criado
      else
        false
      end
    end

    def process_exam_file(exam)
      ::ExamsManager::FileProcessor.new(exam).process_exam_file
    end
  end
end
