require 'stringio'
require_relative '../lib/app/scrapper'

RSpec.describe Scrapper do
	describe '#perform' do
		it 'returns a hash of town names to emails' do
			index_html = <<~HTML
				<html><body>
					<a class="lientxt" href="./95/ableiges.html">Ableiges</a>
					<a class="lientxt" href="./95/another.html">AnotherTown</a>
				</body></html>
			HTML

			town1_html = <<~HTML
				<html><body>
					<table>
						<tr><td>Address</td></tr>
						<tr><td>mairie@ableiges.fr</td></tr>
					</table>
				</body></html>
			HTML

			town2_html = <<~HTML
				<html><body>
					<table>
						<tr><td>Contact</td></tr>
						<tr><td>contact@another.fr</td></tr>
					</table>
				</body></html>
			HTML

			allow(URI).to receive(:open).with(Scrapper::VAL_DOISE_URL).and_return(StringIO.new(index_html))
			allow(URI).to receive(:open).with("https://www.annuaire-des-mairies.com/95/ableiges.html").and_return(StringIO.new(town1_html))
			allow(URI).to receive(:open).with("https://www.annuaire-des-mairies.com/95/another.html").and_return(StringIO.new(town2_html))

			result = Scrapper.new.perform

			expect(result).to eq({
				"Ableiges" => "mairie@ableiges.fr",
				"AnotherTown" => "contact@another.fr"
			})
		end
	end
end

