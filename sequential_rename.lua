obs = obslua

function script_description()
    return "Automatically renames recordings sequentially (1.mkv, 2.mkv, etc.)"
end

function on_event(event)
    if event == obs.OBS_FRONTEND_EVENT_RECORDING_STOPPED then
        local path = obs.obs_frontend_get_last_recording()
        if path ~= nil and path ~= "" then
            local dir = path:match("(.*[/\\])")
            local ext = path:match("^.+(%..+)$")
            local i = 1
            while true do
                local target = dir .. tostring(i) .. ext
                local f = io.open(target, "r")
                if f ~= nil then
                    io.close(f)
                    i = i + 1
                else
                    os.rename(path, target)
                    break
                end
            end
        end
    end
end

function script_load(settings)
    obs.obs_frontend_add_event_callback(on_event)
end
