module ExamsManager
  class FileProcessor

    attr_reader :exam
    def initialize(exam)
      @exam = exam
    end
    def process_exam_file
      extracted_text = ::ExamsManager::TextExtractor.new(exam.file).extract
      classification = ::ExamsManager::AiClassifier.new(extracted_text).classify

      exam.update(
        exam_type: classification["tipo_exame"],
        results: classification["resultados"]
      )

      exam.reload
    end
  end
end
