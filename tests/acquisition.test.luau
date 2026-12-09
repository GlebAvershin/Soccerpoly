local acquisition = require("../src/server/Acquisition")
for _, tag in {"football_penalty", "board_clubs", "friend_invite", "github"} do
	local state = {pending = {}}
	local reports = {}
	acquisition.record(state, function(s) table.insert(reports, "joined/" .. s) end)
	assert(not acquisition.resolve(state, nil, false))
	acquisition.record(state, function(s) table.insert(reports, "started/" .. s) end)
	assert(acquisition.resolve(state, tag, false))
	acquisition.record(state, function(s) table.insert(reports, "rolled/" .. s) end)
	assert(acquisition.resolve(state, "ignored", true))
	assert(table.concat(reports, ",") == "joined/" .. tag .. ",started/" .. tag .. ",rolled/" .. tag)
end
local unknown = {pending = {}}
assert(not acquisition.resolve(unknown, "private text from a link", false))
assert(acquisition.resolve(unknown, {}, true) and unknown.source == "unattributed")
print("Acquisition passed: delayed source, ordered delivery, fallback, no duplicate events.")
