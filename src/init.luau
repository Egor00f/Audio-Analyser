local UIlib = require(script.Parent.UIlib)
local stdlib = require(script.Parent.stdlib)

local analyzer = {}

local dir =
	stdlib.utility.CreateOrFindInstance("AudioAnalyzer", "Folder", workspace)

local ListOfChannels = {
	[0] = "Left",
	"Right",
	"Center",
	"SurroundLeft",
	"SurroundRight",
	"Sub",
	"BackLeft",
	"BackRight",
	"TopLeft",
	"TopRight",
	"TopBackLeft",
	"TopBackRight",
}

function analyzer.new(ChannelsGraph: GuiObject?, Spectre: GuiObject?, input: Wire)
	local splitter = Instance.new("AudioChannelSplitter")
	splitter.Parent = dir
	splitter.Layout = Enum.AudioChannelLayout.Surround_7_1_4

	input.TargetInstance = splitter

	for i, v in pairs(ListOfChannels) do
		local a = Instance.new("AudioAnalyzer")
		a.Parent = dir
		a.Name = v .. "Analyzer"

		local w = Instance.new("Wire")
		w.TargetInstance = a
		w.SourceInstance = splitter
		w.SourceName = v
		w.Parent = dir
		w.Name = v

		if ChannelsGraph then
			local f = Instance.new("Frame")
			f.Parent = ChannelsGraph
			f.Size = UDim2.fromScale(1 / #ListOfChannels, 0.9)
			f.Position = UDim2.fromScale(i / #ListOfChannels, 0)
			f.Rotation = 180

			local label = Instance.new("TextLabel")
			label.Parent = ChannelsGraph
			label.Size = UDim2.fromScale(1 / #ListOfChannels, 0.1)
			label.Position = UDim2.fromScale(i / #ListOfChannels, 0.9)
			label.Text = v

			local bar = UIlib.bar.new(f, 0)
			bar.BarFill.BackgroundColor3 = Color3.new()

			task.spawn(function()
				while a do
					bar.Fill.Value = a.PeakLevel

					task.wait()
				end
			end)
		end

		if Spectre then
			if a.SpectrumEnabled then
			else
				warn("Spectre not enabled")
			end
		end
	end
end

return analyzer
