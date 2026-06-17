require "net/http"
require "json"

class GroqService
  BASE_URL = "https://api.groq.com/openai/v1/chat/completions"

  def self.generate_cover_letter(job_description:, skills:, experience:)
    prompt = <<~PROMPT
      Generate a professional cover letter.

      Job Description:
      #{job_description}

      Skills:
      #{skills}

      Experience:
      #{experience}
    PROMPT

    uri = URI(BASE_URL)

    req = Net::HTTP::Post.new(uri)
    req["Authorization"] = "Bearer #{ENV["GROQ_API_KEY"]}"
    req["Content-Type"] = "application/json"

    req.body = {
      model: "llama-3.1-8b-instant",
      messages: [
        { role: "user", content: prompt }
      ],
      temperature: 0.7
    }.to_json

    response = Net::HTTP.start(uri.hostname, uri.port, use_ssl: true) do |http|
      http.request(req)
    end

    json = JSON.parse(response.body)

    if response.code.to_i != 200
      raise "Groq Error: #{json}"
    end

    json.dig("choices", 0, "message", "content")
  end
end