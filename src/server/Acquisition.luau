--!strict
-- Roblox may attach LaunchData after PlayerAdded. Keep the first few events in order.
local Acquisition = {}
local campaigns: {[string]: boolean} = {football_penalty = true, board_clubs = true, github = true, friend_invite = true}
type Report = (string) -> ()
export type Attribution = {source: string?, pending: {Report}}

function Acquisition.record(state: Attribution, report: Report)
	if state.source then report(state.source) else table.insert(state.pending, report) end
end

function Acquisition.resolve(state: Attribution, tag: any, lastAttempt: boolean): boolean
	if state.source then return true end
	local source = if type(tag) == "string" and campaigns[tag] then tag elseif lastAttempt then "unattributed" else nil
	if not source then return false end
	state.source = source
	for _, report in state.pending do report(source) end
	table.clear(state.pending)
	return true
end

return Acquisition
