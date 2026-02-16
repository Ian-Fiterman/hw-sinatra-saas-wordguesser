class WordGuesserGame
  # add the necessary class methods, attributes, etc. here
  # to make the tests in spec/wordguesser_game_spec.rb pass.

  # Get a word from remote "random word" service
  
  attr_accessor :word, :guesses, :wrong_guesses

  def initialize(new_word)
    @word = new_word
    @guesses = ''
    @wrong_guesses = ''
  end

  def guess(letter)
    #raise error if bad arg
    raise ArgumentError if letter.nil? || letter.empty? || !letter.match?(/^[a-zA-Z]$/)
    letter.downcase!

    # check if letter already guessed
    if @guesses.include?(letter) || @wrong_guesses.include?(letter)
      return false
    end

    # check if letter is in word
    if @word.include?(letter)
      @guesses += letter
      true
    else
      @wrong_guesses += letter
      true
    end
  end

  def word_with_guesses
    @word.chars.map do |letter|
      # check if letter has been guessed
      if @guesses.include?(letter)
        letter
      else
        '-'
      end
    end.join
  end

  def check_win_or_lose
    # check if all letters guessed
    if word_with_guesses == @word
      :win
    # check if too many wrong guesses
    elsif @wrong_guesses.length >= 7
      :lose
    else
      :play
    end
  end

  # You can test it by installing irb via $ gem install irb
  # and then running $ irb -I. -r app.rb
  # And then in the irb: irb(main):001:0> WordGuesserGame.get_random_word
  #  => "cooking"   <-- some random word
  def self.get_random_word
    require 'uri'
    require 'net/http'
    uri = URI('https://esaas-randomword-27a759b6224d.herokuapp.com/RandomWord') 
    Net::HTTP.start(uri.host, uri.port, use_ssl: true) do |http| 
      return http.post(uri, "").body
    end
  end
end
