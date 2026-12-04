--========================================--
--          QuangNhat36 MUSIC HUB           --
--========================================--

local Players = game:GetService("Quang nhat")
local SoundService = game:GetService("Quang nhat")

local player = Players.LocalPlayer

--========== MUSIC CONFIG ==========--

local Songs = {
    {
        Name = "Thành Đô remix",
        ID = "https://mild-ivory-mwxeczbe.edgeone.dev"
    },
    {
        Name = "Song 02",
        ID = "rbxassetid://0000000000"
    },
    {
        Name = "Song 03",
        ID = "rbxassetid://0000000000"
    },
    {
        Name = "Song 04",
        ID = "rbxassetid://0000000000"
    }
}

--========== SOUND ==========--

local Sound = Instance.new("Sound")
Sound.Name = "QuangNhatMusic"
Sound.Volume = 0.5
Sound.Looped = false
Sound.Parent = SoundService

local CurrentSong = 1

--========== GUI ==========--

local GUI = Instance.new("ScreenGui")
GUI.Name = "QuangNhatMusicHub"
GUI.ResetOnSpawn = false
GUI.Parent = player:WaitForChild("PlayerGui")

local Frame = Instance.new("Frame")
Frame.Size = UDim2.new(0, 300, 0, 190)
Frame.Position = UDim2.new(0.5, -150, 0.5, -95)
Frame.BackgroundColor3 = Color3.fromRGB(20, 20, 30)
Frame.Parent = GUI

Instance.new("UICorner", Frame).CornerRadius = UDim.new(0, 12)

local Title = Instance.new("TextLabel")
Title.Size = UDim2.new(1, 0, 0, 40)
Title.BackgroundTransparency = 1
Title.Text = "QUANGNHAT MUSIC"
Title.TextColor3 = Color3.fromRGB(0, 255, 180)
Title.TextSize = 19
Title.Font = Enum.Font.GothamBold
Title.Parent = Frame

local SongName = Instance.new("TextLabel")
SongName.Position = UDim2.new(0, 0, 0, 48)
SongName.Size = UDim2.new(1, 0, 0, 30)
SongName.BackgroundTransparency = 1
SongName.TextColor3 = Color3.new(1,1,1)
SongName.Text = "Chưa phát nhạc"
SongName.TextSize = 15
SongName.Parent = Frame

local function Button(text, x, width)
    local btn = Instance.new("TextButton")
    btn.Size = UDim2.new(0, width, 0, 35)
    btn.Position = UDim2.new(0, x, 0, 95)
    btn.BackgroundColor3 = Color3.fromRGB(35, 45, 55)
    btn.TextColor3 = Color3.new(1,1,1)
    btn.TextSize = 16
    btn.Text = text
    btn.Parent = Frame
    Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 8)
    return btn
end

local Previous = Button("⏮", 25, 65)
local Play = Button("▶", 110, 65)
local Next = Button("⏭", 195, 65)

--========== PLAY MUSIC ==========--

local function PlaySong(index)
    CurrentSong = index

    local song = Songs[CurrentSong]

    Sound:Stop()
    Sound.SoundId = song.ID
    Sound:Play()

    SongName.Text = "♪ " .. song.Name
    Play.Text = "⏸"
end

Previous.MouseButton1Click:Connect(function()
    local index = CurrentSong - 1

    if index < 1 then
        index = #Songs
    end

    PlaySong(index)
end)

Next.MouseButton1Click:Connect(function()
    local index = CurrentSong + 1

    if index > #Songs then
        index = 1
    end

    PlaySong(index)
end)

Play.MouseButton1Click:Connect(function()
    if Sound.IsPlaying then
        Sound:Pause()
        Play.Text = "▶"
    else
        if Sound.SoundId == "" then
            PlaySong(CurrentSong)
        else
            Sound:Resume()
            Play.Text = "⏸"
        end
    end
end)

Sound.Ended:Connect(function()
    local index = CurrentSong + 1

    if index > #Songs then
        index = 1
    end

    PlaySong(index)
end)

--========== AUTO START ==========--

PlaySong(1)
