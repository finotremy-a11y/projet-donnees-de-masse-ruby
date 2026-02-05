require "google_drive"

class SaveSpreadsheet
  def save_as_spreadsheet(hash)
    # 1. Connexion à Google Drive via config.json
    session = GoogleDrive::Session.from_config("config.json")

    # 2. Récupération ou création du spreadsheet
    spreadsheet = get_or_create_spreadsheet(session)

    # 3. On prend la première feuille
    ws = spreadsheet.worksheets[0]

    # 4. On écrit les en-têtes
    ws[1, 1] = "Ville"
    ws[1, 2] = "Email"

    # 5. On remplit le tableau
    row = 2
    hash.each do |town, email|
      ws[row, 1] = town
      ws[row, 2] = email
      row += 1
    end

    # 6. On sauvegarde
    ws.save

    puts "Spreadsheet mis à jour avec succès."
  end

  private

  def get_or_create_spreadsheet(session)
    file_path = File.join("db", "emails_spreadsheet_id.txt")

    if File.exist?(file_path)
      # On lit l'ID du fichier existant
      spreadsheet_id = File.read(file_path).strip
      return session.spreadsheet_by_key(spreadsheet_id)
    else
      # On crée un nouveau spreadsheet
      spreadsheet = session.create_spreadsheet("Emails Val d'Oise")

      # On sauvegarde son ID pour les prochaines fois
      File.write(file_path, spreadsheet.id)

      return spreadsheet
    end
  end
end