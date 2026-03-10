# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.

words = {
  "easy" => [
    ["apple", "maçã"], ["book", "livro"], ["car", "carro"], ["dog", "cachorro"],
    ["house", "casa"], ["water", "água"], ["bread", "pão"], ["sun", "sol"],
    ["tree", "árvore"], ["chair", "cadeira"], ["door", "porta"], ["cat", "gato"],
    ["fish", "peixe"], ["moon", "lua"], ["rain", "chuva"], ["flower", "flor"],
    ["table", "mesa"], ["hand", "mão"], ["eye", "olho"], ["friend", "amigo"]
  ],
  "medium" => [
    ["journey", "jornada"], ["language", "idioma"], ["mountain", "montanha"],
    ["kitchen", "cozinha"], ["library", "biblioteca"], ["umbrella", "guarda-chuva"],
    ["remember", "lembrar"], ["tomorrow", "amanhã"], ["butterfly", "borboleta"],
    ["adventure", "aventura"], ["knowledge", "conhecimento"], ["weather", "tempo/clima"],
    ["birthday", "aniversário"], ["hospital", "hospital"], ["schedule", "agenda/horário"],
    ["evening", "noite/tarde"], ["neighbor", "vizinho"], ["develop", "desenvolver"],
    ["culture", "cultura"], ["improve", "melhorar"]
  ],
  "hard" => [
    ["ephemeral", "efêmero"], ["ambiguous", "ambíguo"], ["persevere", "perseverar"],
    ["eloquent", "eloquente"], ["ubiquitous", "onipresente"], ["melancholy", "melancolia"],
    ["precipice", "precipício"], ["sovereignty", "soberania"], ["ambivalent", "ambivalente"],
    ["serendipity", "serendipidade"], ["juxtapose", "justapor"], ["hierarchy", "hierarquia"],
    ["phenomenon", "fenômeno"], ["exacerbate", "exacerbar"], ["resilience", "resiliência"],
    ["clandestine", "clandestino"], ["superfluous", "supérfluo"], ["anecdote", "anedota"],
    ["metaphor", "metáfora"], ["rhetoric", "retórica"]
  ]
}

words.each do |difficulty, pairs|
  pairs.each do |content, translation|
    Word.find_or_create_by!(content: content) do |w|
      w.translation = translation
      w.difficulty  = difficulty
    end
  end
end

puts "Seeded #{Word.count} words."
