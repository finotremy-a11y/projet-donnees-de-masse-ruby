require 'json'

class SaveJSON
  def save_as_json(hash)
    file_path = File.join('db', 'emails.json')

    File.open(file_path, 'w') do |file|
      json_content = JSON.pretty_generate(hash)
      file.write(json_content)
    end

    puts "JSON sauvegardé dans #{file_path}"
  end
end