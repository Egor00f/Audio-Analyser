local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local analyzer = require(ReplicatedStorage.Packages.AudioAnalyzer)

local Gui = Players.LocalPlayer.PlayerGui:WaitForChild("ScreenGui")

local player = workspace:WaitForChild("aPlayer")	:: AudioPlayer

local w = workspace:WaitForChild("wire")	:: Wire
w.SourceInstance = player

local a = analyzer.new(Gui:WaitForChild("Frame"), Gui:WaitForChild("SpectreFrame"),  w)

player:Play()
