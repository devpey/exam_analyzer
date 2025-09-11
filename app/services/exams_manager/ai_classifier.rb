module ExamsManager
  class AiClassifier
    attr_reader :exam_text
    def initialize(exam_text)
      @exam_text = exam_text
    end

    def classify
      return { "tipo_exame" => "Desconhecido", "resultados" => {} } if exam_text.blank?

      api_key = ENV['OPENAI_API_KEY']
      if api_key.blank?
        Rails.logger.error "OPENAI_API_KEY não configurada"
        return { "tipo_exame" => "Desconhecido", "resultados" => {} }
      end

      client = OpenAI::Client.new(access_token: api_key)

      begin
        response = client.chat(
          parameters: {
            model: "gpt-4o-mini",
            messages: [
              {
                role: "system",
                content: "Você é um classificador de exames médicos. Extraia o tipo do exame e os principais resultados numéricos. Responda em JSON."
              },
              {
                role: "user",
                content: "Texto do exame: #{exam_text[0..3000]}...\n\nResponda em JSON com: {\"tipo_exame\": \"nome do exame\", \"resultados\": {\"item1\": \"valor1\", \"item2\": \"valor2\"}}"
              }
            ],
            response_format: { type: "json_object" }
          }
        )

        json_response = response.dig("choices", 0, "message", "content")
        JSON.parse(json_response) || { "tipo_exame" => "Desconhecido", "resultados" => {} }

      rescue => e
        Rails.logger.error "Erro na classificação AI: #{e.message}"
        Rails.logger.error "Resposta completa: #{response.inspect}" if defined?(response)
        { "tipo_exame" => "Desconhecido", "resultados" => {} }
      end
    end
  end
end
