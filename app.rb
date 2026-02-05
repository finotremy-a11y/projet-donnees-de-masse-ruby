require 'bundler'
Bundler.require

# Ajoute le dossier lib/ au PATH
$:.unshift File.expand_path('./lib', __dir__)

# Require des classes
require 'app/scrapper'
require 'services/save_json'
require 'services/save_csv'
require 'services/save_spreadsheet'

# === MÉTHODES DU MENU ===

def display_menu
  puts "\n=== MENU DE SAUVEGARDE ==="
  puts "1. Sauvegarder en JSON"
  puts "2. Sauvegarder en CSV"
  puts "3. Sauvegarder dans Google Spreadsheet"
  puts "4. Sauvegarder dans tous les formats"
  puts "5. Quitter"
  print "Votre choix : "
  gets.chomp.to_i
end

def handle_choice(choice, results)
  case choice
  when 1
    SaveJSON.new.save_as_json(results)
  when 2
    SaveCSV.new.save_as_csv(results)
  when 3
    SaveSpreadsheet.new.save_as_spreadsheet(results)
  when 4
    SaveJSON.new.save_as_json(results)
    SaveCSV.new.save_as_csv(results)
    SaveSpreadsheet.new.save_as_spreadsheet(results)
  when 5
    puts "Au revoir !"
    exit
  else
    puts "Choix invalide."
  end
end

# === LANCEMENT DU SCRAPPER ===

scrapper = Scrapper.new
results = scrapper.perform
puts "Scrapping terminé, résultats récupérés."

# === BOUCLE DU MENU ===

loop do
  choice = display_menu
  handle_choice(choice, results)
end