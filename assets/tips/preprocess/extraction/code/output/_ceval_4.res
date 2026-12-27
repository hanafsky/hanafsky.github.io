quote
    local var"##320" = reserve_url
    local var"##321" = Downloads.download(var"##320", IOBuffer())
    local var"##322" = String(take!(var"##321"))
    local var"##323" = CSV.read(IOBuffer(var"##322"), DataFrame)
    var"##323"
end