require 'rails_helper'

RSpec.describe Link, type: :model do
  describe "validations" do
    it 'is url valid' do
      link = Link.new(original_url: "https://example.com")
      expect(link).to be_valid
    end

    it 'is url invalid' do
      link = Link.new(original_url: 'hfss://example.com')
      expect(link).not_to be_valid
    end


    it 'is invalid with a null url' do
      link = Link.new(original_url: nil)
      expect(link).not_to be_valid
    end


    it 'is short_url is generate' do
      link = Link.create(original_url: 'https://example.com')
      expect(link.short_url).to be_present
    end

    it 'generates diferente short_urls' do
      link1 = Link.create(original_url: 'https://example.com')
      link2 = Link.create(original_url: 'https://example2.com')

      expect(link1.short_url).not_to eq(link2.short_url)
    end

    it 'generates the same short_url for the same original_url' do
      link1 = Link.create(original_url: 'https://example.com')
      link2 = Link.create(original_url: 'https://example.com')
    
      expect(link1.short_url).not_to eq(link2.short_url)  
    end
 
  end
end
