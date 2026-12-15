local name
for line in io.lines(".env") do
    local found = line:match("^NAME=(.*)$")
    if found then
        name = found
        break
    end
end
if not name then
    error("NAME is missing from .env")
end
tex.sprint(-2, name)
