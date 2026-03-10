class WordsController < ApplicationController
  def random
    difficulty = params[:difficulty].presence_in(Word::DIFFICULTIES) || "easy"
    word = Word.random_for(difficulty)

    if word
      render json: { content: word.content, translation: word.translation }
    else
      render json: { error: "No words found" }, status: :not_found
    end
  end
end
