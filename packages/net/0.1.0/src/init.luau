-- @net 0.1.0 (unapproved).
-- Lua packages call the network through this module. Version 0.1.0 has no
-- approved hosts, so every call fails with a clear error. An approved version
-- lists the hosts it may contact in manifest.toml.
local net = {}

local function denied(action)
    error("net: " .. action .. " needs an approved package with allowed hosts", 2)
end

function net.request(url: string): string
    if type(url) ~= "string" then
        error("net.request: url must be a string", 2)
    end
    denied("request " .. url)
end

function net.serve(port: number)
    if type(port) ~= "number" then
        error("net.serve: port must be a number", 2)
    end
    denied("serve on port " .. tostring(port))
end

return net
