quote
    local var"##459" = reserve_url
    local var"##460" = Downloads.download(var"##459", IOBuffer())
    local var"##461" = String(take!(var"##460"))
    local var"##462" = CSV.read(IOBuffer(var"##461"), DataFrame)
    var"##462"
end