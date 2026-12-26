# This file was generated, do not modify it. # hide
using Awabi
tokenizer = if Sys.iswindows()
    Tokenizer(Dict("dicdir" => "C:\\Program Files (x86)\\MeCab\\dic\\ipadic"))
elseif Sys.isapple()
    Tokenizer("/opt/homebrew/etc/mecabrc") # Homebrewでインストールした場合
else
    Tokenizer()
end

tokenize(tokenizer, "すもももももももものうち") |> println