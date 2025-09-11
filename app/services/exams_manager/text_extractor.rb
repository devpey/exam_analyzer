module ExamsManager
  class TextExtractor
    attr_reader :exam_file
    def initialize(exam_file)
      @exam_file = exam_file
    end

    def extract
      return "" unless exam_file.attached?

      tempfile = Tempfile.new(['exam', '.pdf'], encoding: 'ascii-8bit')

      begin
        # Download seguro do arquivo
        exam_file.download do |chunk|
          tempfile.write(chunk)
        end
        tempfile.rewind

        if exam_file.content_type == "application/pdf"
          extract_text_from_pdf(tempfile.path)
        else
          extract_text_from_image(tempfile.path)
        end

      rescue => e
        Rails.logger.error "Erro na extração de texto: #{e.message}"
        ""
      ensure
        tempfile.close
        tempfile.unlink if tempfile
      end
    end

    private

    def extract_text_from_pdf(file_path)
      text = ""
      PDF::Reader.new(file_path).pages.each { |page| text << page.text }
      text
    rescue => e
      Rails.logger.error "Erro na leitura do PDF: #{e.message}"
      ""
    end

    def extract_text_from_image(file_path)
      RTesseract.new(file_path).to_s
    rescue => e
      Rails.logger.error "Erro no OCR: #{e.message}"
      ""
    end
  end
end
