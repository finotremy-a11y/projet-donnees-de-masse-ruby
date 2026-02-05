require 'csv'

class SaveCSV
  def save_as_csv(hash)
    file_path = File.join('db', 'emails.csv')

    CSV.open(file_path, 'w') do |csv|
      csv << ["Ville", "Email"]

      hash.each do |town, email|
        csv << [town, email]
      end
    end

    puts "CSV sauvegardé dans #{file_path}"
  end
end