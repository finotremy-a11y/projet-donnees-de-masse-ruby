require 'nokogiri'
require 'open-uri'

class Scrapper
  VAL_DOISE_URL = "https://www.annuaire-des-mairies.com/val-d-oise.html"

  def perform
    urls = get_townhall_urls
    results = {}

    urls.each do |town_name, url|
      email = get_townhall_email(url)
      results[town_name] = email
    end

    results
  end

  private

  def get_townhall_urls
    page = Nokogiri::HTML(URI.open(VAL_DOISE_URL))
    links = page.css("a.lientxt")

    urls = {}

    links.each do |link|
      town_name = link.text.strip
      relative_url = link['href'].sub('./', '')
      full_url = "https://www.annuaire-des-mairies.com/#{relative_url}"

      urls[town_name] = full_url
    end

    urls
  end

  def get_townhall_email(url)
    page = Nokogiri::HTML(URI.open(url))
    email = page.css('td:contains("@")').text.strip
    email.empty? ? nil : email
  end
end