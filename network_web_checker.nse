-- Modern Network Vulnerability Scanner Component

local shortport = require "shortport"
local http = require "http"

-- 1. Metadata for the Nmap Engine
description = [[
  Scans network devices to check if they have unencrypted HTTP (Port 80) running, 
  which could expose admin consoles or credentials over Wi-Fi.
]]
author = "kumokuroi"
categories = {"discovery", "vuln"}

-- 2. Define the Trigger Rule
-- This tells Nmap: "Only run my custom Lua action if you find Port 80 open over TCP."
portrule = shortport.portnumber(80, "tcp", "open")

-- 3. The Security Audit Action
action = function(host, port)
    -- 1. Grab the router's webpage data
    local response = http.get(host, port, "/")
    
    if response and response.status == 200 then
        -- 2. Search the response body for HTML title tags
        local title = string.match(response.body, "<title>(.-)</title>")
        
        if title then
            -- 3. Return a direct string to the terminal output
            return "WARNING: Unencrypted HTTP active! Webpage Title: " .. title
        else
            return "WARNING: Unencrypted HTTP active! (No page title found)"
        end
    end
    
    return "Port 80 is open, but did not respond to standard HTTP GET."
end    
