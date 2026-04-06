require 'open-uri'
require 'json'

class GamesController < ApplicationController
  def new
    @letters = Array.new(10) { ('A'..'Z').to_a.sample }
  end

  def score
    @word = params[:word].upcase
    @letters = params[:letters].chars
    if !included?(@word, @letters)
      @message = "Sorry but #{@word} can't be built out of #{@letters.join(', ')}"
    elsif !english_word?(@word)
      @message = "Sorry but #{@word} does not seem to be a valid English word"
    else
      @message = "Congratulations! #{@word} is a valid English word"
    end
  end

  def included?(word, letters)
    word.chars.all? { |letter| word.count(letter) <= letters.count(letter) }
  end

  def english_word?(word)
    url = "https://dictionary.lewagon.com/#{word.downcase}"
    response = URI.open(url).read
    json = JSON.parse(response)
    json["found"]
  end
end
