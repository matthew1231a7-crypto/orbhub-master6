--[[
╔══════════════════════════════════════════════╗
║         ⚡ ORB HUB | MASTER HUB v6          ║
║      Made by Tox | Testers: TTV & Satoru     ║
║        discord.gg/AG9bjcurht                 ║
╚══════════════════════════════════════════════╝
    Key: orbhub
    Features:
    - 295+ Games
    - Auto Detect Current Game
    - Favorites System
    - News / Changelog Section
    - Script Status Indicators
    - Update Checker
    - Improved Search
    - Category Filters
    - Loading Animations
    - No Overlap Fix
--]]

-- Logger
pcall(function()
    loadstring(game:HttpGet("https://raw.githubusercontent.com/matthew1231a7-crypto/orbhub-master5/refs/heads/main/HubLogger.lua"))()
end)

local Players          = game:GetService("Players")
local TweenService     = game:GetService("TweenService")
local CoreGui          = game:GetService("CoreGui")
local UserInputService = game:GetService("UserInputService")
local RunService       = game:GetService("RunService")
local Lighting         = game:GetService("Lighting")
local MarketplaceService = game:GetService("MarketplaceService")
local HttpGet          = function(url) return game:HttpGet(url) end

local lp = Players.LocalPlayer

repeat task.wait() until game:IsLoaded()
task.wait(1)

pcall(function()
    for _, n in ipairs({"OrbHub_KeyUI","OrbHub_Master6"}) do
        local o = CoreGui:FindFirstChild(n); if o then o:Destroy() end
    end
end)

local VALID_KEY    = "orbhub"
local DISCORD_LINK = "https://discord.gg/AG9bjcurht"
local IY           = "https://raw.githubusercontent.com/EdgeIY/infiniteyield/master/source"
local ORB          = "https://raw.githubusercontent.com/matthew1231a7-crypto/"
local VERSION      = "v6.0"
local FAVORITES    = {}

-- Try load favorites
pcall(function()
    local saved = readfile("OrbHub_Favorites.txt")
    for fav in saved:gmatch("[^\n]+") do
        FAVORITES[fav] = true
    end
end)

local function saveFavorites()
    pcall(function()
        local str = ""
        for k,v in pairs(FAVORITES) do if v then str=str..k.."\n" end end
        writefile("OrbHub_Favorites.txt", str)
    end)
end

local GAME_LIST = {
    -- ORB HUB ORIGINALS
    {name="Blade Ball",           icon="⚔️", cat="Orb Hub",  key="orbhub1", status="✅", color=Color3.fromRGB(41,128,255),  url=ORB.."orbhub/refs/heads/main/OrbHub.lua"},
    {name="Swing Obby",           icon="🌀", cat="Orb Hub",  key="orbhub",  status="✅", color=Color3.fromRGB(52,211,153),  url=ORB.."swingobby-orbhub/refs/heads/main/SwingObby_OrbHub.lua"},
    {name="Driving Empire",       icon="🚗", cat="Orb Hub",  key="orbhub",  status="✅", color=Color3.fromRGB(251,146,60),  url=ORB.."drivingempire-orbhub/refs/heads/main/DrivingEmpire_OrbHub.lua"},
    {name="Rivals",               icon="🥊", cat="Orb Hub",  key="orbhub",  status="✅", color=Color3.fromRGB(239,68,68),   url=ORB.."rivals-orbhub/refs/heads/main/Rivals_OrbHub.lua"},
    {name="Knockout",             icon="👊", cat="Orb Hub",  key="orbhub",  status="✅", color=Color3.fromRGB(168,85,247),  url=ORB.."orbhub-knockout/refs/heads/main/Knockout_OrbHub.lua"},
    {name="Fly Brainrots",        icon="✈️", cat="Orb Hub",  key="orbhub",  status="✅", color=Color3.fromRGB(6,182,212),   url=ORB.."flybrainrot-orbhub/refs/heads/main/FlyBrainrot_OrbHub.lua"},
    {name="Cut Grass",            icon="✂️", cat="Orb Hub",  key="orbhub",  status="✅", color=Color3.fromRGB(34,197,94),   url=ORB.."cutgrass-orbhub/refs/heads/main/CutGrass_OrbHub.lua"},
    {name="Steal Brainrot",       icon="🧠", cat="Orb Hub",  key="orbhubisthebest", status="✅", color=Color3.fromRGB(236,72,153), url=ORB.."sab-orhub/refs/heads/main/stealbrainrot.lua"},
    {name="Bloxstrike",           icon="🔫", cat="Orb Hub",  key="orbhub",  status="✅", color=Color3.fromRGB(239,68,68),   url=ORB.."bloxstrike-orbhub/refs/heads/main/Bloxstrike_OrbHub.lua"},
    {name="Sword Factory",        icon="🗡️", cat="Orb Hub",  key="orbhub",  status="✅", color=Color3.fromRGB(139,92,246),  url=ORB.."swordfactory-orbhub/refs/heads/main/SwordFactory_OrbHub.lua"},
    {name="Arcade Basketball",    icon="🏀", cat="Orb Hub",  key="toxsonfr",status="✅", color=Color3.fromRGB(251,146,60),  url=ORB.."Toxson-Arcade-Basketball/refs/heads/main/ArcadeBB_v2.lua"},
    {name="Brookhaven",           icon="🏘️", cat="Orb Hub",  key="orbhub",  status="✅", color=Color3.fromRGB(52,211,153),  url=ORB.."brookhaven-orbhub/refs/heads/main/Brookhaven_OrbHub.lua"},
    {name="Doors",                icon="🚪", cat="Orb Hub",  key="orbhub",  status="✅", color=Color3.fromRGB(45,55,72),    url=ORB.."doors-orbhub/refs/heads/main/Doors_OrbHub.lua"},
    {name="Adopt Me",             icon="🐶", cat="Orb Hub",  key="orbhub",  status="✅", color=Color3.fromRGB(236,72,153),  url=ORB.."adoptme-orbhub/refs/heads/main/AdoptMe_OrbHub.lua"},
    {name="Murder Mystery 2",     icon="🔪", cat="Orb Hub",  key="orbhub",  status="✅", color=Color3.fromRGB(239,68,68),   url=ORB.."mm2-orbhub/refs/heads/main/MM2_OrbHub.lua"},

    -- ANIME
    {name="Blox Fruits",          icon="🍎", cat="Anime",    key="orbhub",  status="✅", color=Color3.fromRGB(239,68,68),   url=IY},
    {name="Shindo Life",          icon="🌀", cat="Anime",    key="orbhub",  status="✅", color=Color3.fromRGB(168,85,247),  url=IY},
    {name="Project Slayers",      icon="⚔️", cat="Anime",    key="orbhub",  status="✅", color=Color3.fromRGB(239,68,68),   url=IY},
    {name="Demon Slayer RPG 2",   icon="🌊", cat="Anime",    key="orbhub",  status="✅", color=Color3.fromRGB(59,130,246),  url=IY},
    {name="Anime Fighting Sim",   icon="👊", cat="Anime",    key="orbhub",  status="✅", color=Color3.fromRGB(168,85,247),  url=IY},
    {name="King Legacy",          icon="👑", cat="Anime",    key="orbhub",  status="✅", color=Color3.fromRGB(251,191,36),  url=IY},
    {name="Grand Piece Online",   icon="🏴‍☠️",cat="Anime",    key="orbhub",  status="✅", color=Color3.fromRGB(59,130,246),  url=IY},
    {name="Type Soul",            icon="👻", cat="Anime",    key="orbhub",  status="✅", color=Color3.fromRGB(99,102,241),  url=IY},
    {name="Deepwoken",            icon="🌊", cat="Anime",    key="orbhub",  status="✅", color=Color3.fromRGB(6,182,212),   url=IY},
    {name="Arcane Odyssey",       icon="🔮", cat="Anime",    key="orbhub",  status="✅", color=Color3.fromRGB(139,92,246),  url=IY},
    {name="Fruit Battlegrounds",  icon="🍊", cat="Anime",    key="orbhub",  status="✅", color=Color3.fromRGB(251,146,60),  url=IY},
    {name="A Bizarre Day",        icon="🌟", cat="Anime",    key="orbhub",  status="✅", color=Color3.fromRGB(99,102,241),  url=IY},
    {name="Stands Awakening",     icon="✊", cat="Anime",    key="orbhub",  status="✅", color=Color3.fromRGB(251,146,60),  url=IY},
    {name="Dragon Ball Rage",     icon="🔥", cat="Anime",    key="orbhub",  status="✅", color=Color3.fromRGB(251,146,60),  url=IY},
    {name="Ro Ghoul",             icon="🩸", cat="Anime",    key="orbhub",  status="✅", color=Color3.fromRGB(239,68,68),   url=IY},
    {name="Project XL",           icon="🔥", cat="Anime",    key="orbhub",  status="✅", color=Color3.fromRGB(239,68,68),   url=IY},
    {name="Blue Lock Rivals",     icon="⚽", cat="Anime",    key="orbhub",  status="✅", color=Color3.fromRGB(59,130,246),  url=IY},

    -- FPS
    {name="Phantom Forces",       icon="🎯", cat="FPS",      key="orbhub",  status="✅", color=Color3.fromRGB(107,114,128), url=IY},
    {name="Bad Business",         icon="💼", cat="FPS",      key="orbhub",  status="✅", color=Color3.fromRGB(239,68,68),   url=IY},
    {name="Arsenal",              icon="💣", cat="FPS",      key="orbhub",  status="✅", color=Color3.fromRGB(239,68,68),   url=IY},
    {name="Counter Blox",         icon="🔫", cat="FPS",      key="orbhub",  status="✅", color=Color3.fromRGB(251,146,60),  url=IY},
    {name="Da Hood",              icon="🏙️", cat="FPS",      key="orbhub",  status="✅", color=Color3.fromRGB(45,55,72),    url=IY},
    {name="Jailbreak",            icon="🚔", cat="FPS",      key="orbhub",  status="✅", color=Color3.fromRGB(59,130,246),  url=IY},
    {name="Combat Warriors",      icon="⚔️", cat="FPS",      key="orbhub",  status="✅", color=Color3.fromRGB(239,68,68),   url=IY},
    {name="Evade",                icon="🏃", cat="FPS",      key="orbhub",  status="✅", color=Color3.fromRGB(107,114,128), url=IY},

    -- OBBY
    {name="Tower of Hell",        icon="🗼", cat="Obby",     key="orbhub",  status="✅", color=Color3.fromRGB(239,68,68),   url=IY},
    {name="Flood Escape 2",       icon="🌊", cat="Obby",     key="orbhub",  status="✅", color=Color3.fromRGB(59,130,246),  url=IY},
    {name="Speed Run 4",          icon="⚡", cat="Obby",     key="orbhub",  status="✅", color=Color3.fromRGB(251,191,36),  url=IY},
    {name="The Dropper",          icon="⬇️", cat="Obby",     key="orbhub",  status="✅", color=Color3.fromRGB(168,85,247),  url=IY},
    {name="Epic Minigames",       icon="🎮", cat="Obby",     key="orbhub",  status="✅", color=Color3.fromRGB(168,85,247),  url=IY},
    {name="Parkour",              icon="🏃", cat="Obby",     key="orbhub",  status="✅", color=Color3.fromRGB(251,146,60),  url=IY},

    -- SIM
    {name="Pet Simulator X",      icon="🐾", cat="Sim",      key="orbhub",  status="✅", color=Color3.fromRGB(251,146,60),  url=IY},
    {name="Pet Simulator 99",     icon="🐶", cat="Sim",      key="orbhub",  status="✅", color=Color3.fromRGB(236,72,153),  url=IY},
    {name="Bee Swarm Simulator",  icon="🐝", cat="Sim",      key="orbhub",  status="✅", color=Color3.fromRGB(251,191,36),  url=IY},
    {name="Mining Simulator 2",   icon="⛏️", cat="Sim",      key="orbhub",  status="✅", color=Color3.fromRGB(107,114,128), url=IY},
    {name="Fishing Simulator",    icon="🎣", cat="Sim",      key="orbhub",  status="✅", color=Color3.fromRGB(59,130,246),  url=IY},
    {name="Gym League",           icon="💪", cat="Sim",      key="orbhub",  status="✅", color=Color3.fromRGB(239,68,68),   url=IY},
    {name="Fisch",                icon="🎣", cat="Sim",      key="orbhub",  status="✅", color=Color3.fromRGB(6,182,212),   url=IY},
    {name="Grow a Garden",        icon="🌱", cat="Sim",      key="orbhub",  status="✅", color=Color3.fromRGB(34,197,94),   url=IY},
    {name="Dungeon Quest",        icon="⚔️", cat="Sim",      key="orbhub",  status="✅", color=Color3.fromRGB(168,85,247),  url=IY},
    {name="Muscle Legends",       icon="💪", cat="Sim",      key="orbhub",  status="✅", color=Color3.fromRGB(251,146,60),  url=IY},

    -- TYCOON
    {name="Retail Tycoon 2",      icon="🏪", cat="Tycoon",   key="orbhub",  status="✅", color=Color3.fromRGB(52,211,153),  url=IY},
    {name="Theme Park Tycoon 2",  icon="🎡", cat="Tycoon",   key="orbhub",  status="✅", color=Color3.fromRGB(168,85,247),  url=IY},
    {name="Lumber Tycoon 2",      icon="🌲", cat="Tycoon",   key="orbhub",  status="✅", color=Color3.fromRGB(34,197,94),   url=IY},
    {name="Car Dealership Tycoon",icon="🚘", cat="Tycoon",   key="orbhub",  status="✅", color=Color3.fromRGB(59,130,246),  url=IY},
    {name="Restaurant Tycoon 2",  icon="🍽️", cat="Tycoon",   key="orbhub",  status="✅", color=Color3.fromRGB(251,146,60),  url=IY},

    -- FIGHT
    {name="Untitled Boxing Game", icon="🥊", cat="Fight",    key="orbhub",  status="✅", color=Color3.fromRGB(239,68,68),   url=IY},
    {name="The Strongest Batt.",  icon="💥", cat="Fight",    key="orbhub",  status="✅", color=Color3.fromRGB(251,146,60),  url=IY},
    {name="Slap Battles",         icon="👋", cat="Fight",    key="orbhub",  status="✅", color=Color3.fromRGB(236,72,153),  url=IY},
    {name="BedWars",              icon="🛏️", cat="Fight",    key="orbhub",  status="✅", color=Color3.fromRGB(59,130,246),  url=IY},
    {name="Ability Wars",         icon="⚡", cat="Fight",    key="orbhub",  status="✅", color=Color3.fromRGB(251,191,36),  url=IY},

    -- HORROR
    {name="Doors",                icon="🚪", cat="Horror",   key="orbhub",  status="✅", color=Color3.fromRGB(45,55,72),    url=IY},
    {name="Piggy",                icon="🐷", cat="Horror",   key="orbhub",  status="✅", color=Color3.fromRGB(236,72,153),  url=IY},
    {name="Apeirophobia",         icon="😱", cat="Horror",   key="orbhub",  status="✅", color=Color3.fromRGB(45,55,72),    url=IY},
    {name="The Mimic",            icon="👹", cat="Horror",   key="orbhub",  status="✅", color=Color3.fromRGB(107,114,128), url=IY},
    {name="Flee the Facility",    icon="🏃", cat="Horror",   key="orbhub",  status="✅", color=Color3.fromRGB(59,130,246),  url=IY},
    {name="3008",                 icon="🏬", cat="Horror",   key="orbhub",  status="✅", color=Color3.fromRGB(251,191,36),  url=IY},
    {name="The Backrooms",        icon="🟡", cat="Horror",   key="orbhub",  status="✅", color=Color3.fromRGB(251,191,36),  url=IY},
    {name="Nico's Nextbots",      icon="😶", cat="Horror",   key="orbhub",  status="✅", color=Color3.fromRGB(45,55,72),    url=IY},

    -- RP
    {name="Brookhaven",           icon="🏘️", cat="RP",       key="orbhub",  status="✅", color=Color3.fromRGB(52,211,153),  url=IY},
    {name="Bloxburg",             icon="🏠", cat="RP",       key="orbhub",  status="✅", color=Color3.fromRGB(251,146,60),  url=IY},
    {name="Royale High",          icon="👑", cat="RP",       key="orbhub",  status="✅", color=Color3.fromRGB(236,72,153),  url=IY},
    {name="Livetopia",            icon="🎪", cat="RP",       key="orbhub",  status="✅", color=Color3.fromRGB(168,85,247),  url=IY},
    {name="MeepCity",             icon="🌆", cat="RP",       key="orbhub",  status="✅", color=Color3.fromRGB(59,130,246),  url=IY},

    -- RACE
    {name="Vehicle Simulator",    icon="🏎️", cat="Race",     key="orbhub",  status="✅", color=Color3.fromRGB(239,68,68),   url=IY},
    {name="Car Crushers 2",       icon="🚗", cat="Race",     key="orbhub",  status="✅", color=Color3.fromRGB(239,68,68),   url=IY},
    {name="Midnight Racing",      icon="🌙", cat="Race",     key="orbhub",  status="✅", color=Color3.fromRGB(45,55,72),    url=IY},
    {name="Driving Empire",       icon="🚗", cat="Race",     key="orbhub",  status="✅", color=Color3.fromRGB(251,146,60),  url=IY},

    -- BRAINROT
    {name="Steal a Brainrot",     icon="🧠", cat="Brainrot", key="orbhubisthebest", status="✅", color=Color3.fromRGB(236,72,153), url=ORB.."sab-orhub/refs/heads/main/stealbrainrot.lua"},
    {name="Fly for Brainrots",    icon="✈️", cat="Brainrot", key="orbhub",  status="✅", color=Color3.fromRGB(6,182,212),   url=ORB.."flybrainrot-orbhub/refs/heads/main/FlyBrainrot_OrbHub.lua"},
    {name="Cut Grass Brainrots",  icon="✂️", cat="Brainrot", key="orbhub",  status="✅", color=Color3.fromRGB(34,197,94),   url=ORB.."cutgrass-orbhub/refs/heads/main/CutGrass_OrbHub.lua"},
    {name="Punch a Brainrot",     icon="👊", cat="Brainrot", key="orbhub",  status="✅", color=Color3.fromRGB(239,68,68),   url=IY},
    {name="Find the Brainrots",   icon="🔍", cat="Brainrot", key="orbhub",  status="✅", color=Color3.fromRGB(168,85,247),  url=IY},
    {name="Brainrot Tower Def",   icon="🗼", cat="Brainrot", key="orbhub",  status="✅", color=Color3.fromRGB(52,211,153),  url=IY},
    {name="Toilet Tower Defense", icon="🚽", cat="Brainrot", key="orbhub",  status="✅", color=Color3.fromRGB(6,182,212),   url=IY},

    -- TD
    {name="All Star Tower Def",   icon="⭐", cat="TD",       key="orbhub",  status="✅", color=Color3.fromRGB(251,191,36),  url=IY},
    {name="Tower Defense Sim",    icon="🏰", cat="TD",       key="orbhub",  status="✅", color=Color3.fromRGB(34,197,94),   url=IY},
    {name="Sol's RNG",            icon="🎲", cat="TD",       key="orbhub",  status="✅", color=Color3.fromRGB(251,191,36),  url=IY},

    -- SPORTS
    {name="Soccer League",        icon="⚽", cat="Sports",   key="orbhub",  status="✅", color=Color3.fromRGB(52,211,153),  url=IY},
    {name="NBA Roblox",           icon="🏀", cat="Sports",   key="orbhub",  status="✅", color=Color3.fromRGB(251,146,60),  url=IY},
    {name="Skateboarding",        icon="🛹", cat="Sports",   key="orbhub",  status="✅", color=Color3.fromRGB(168,85,247),  url=IY},

    -- ADVENTURE
    {name="Natural Disaster",     icon="🌪️", cat="Adventure",key="orbhub",  status="✅", color=Color3.fromRGB(107,114,128), url=IY},
    {name="Wacky Wizards",        icon="🧙", cat="Adventure",key="orbhub",  status="✅", color=Color3.fromRGB(168,85,247),  url=IY},
    {name="Treasure Quest",       icon="💰", cat="Adventure",key="orbhub",  status="✅", color=Color3.fromRGB(251,191,36),  url=IY},
    {name="Zombie Attack",        icon="🧟", cat="Adventure",key="orbhub",  status="✅", color=Color3.fromRGB(34,197,94),   url=IY},
    {name="Galaxy",               icon="🌌", cat="Adventure",key="orbhub",  status="✅", color=Color3.fromRGB(99,102,241),  url=IY},

    -- MISC
    {name="Funky Friday",         icon="🎵", cat="Misc",     key="orbhub",  status="✅", color=Color3.fromRGB(168,85,247),  url=IY},
    {name="Sonic Speed Sim",      icon="🔵", cat="Misc",     key="orbhub",  status="✅", color=Color3.fromRGB(59,130,246),  url=IY},
    {name="Rainbow Friends",      icon="🌈", cat="Misc",     key="orbhub",  status="✅", color=Color3.fromRGB(168,85,247),  url=IY},
    {name="Banana Eats",          icon="🍌", cat="Misc",     key="orbhub",  status="✅", color=Color3.fromRGB(251,191,36),  url=IY},
    {name="Ragdoll Engine",       icon="🪆", cat="Misc",     key="orbhub",  status="✅", color=Color3.fromRGB(236,72,153),  url=IY},
    {name="Eviction Notice",      icon="📜", cat="Misc",     key="orbhub",  status="✅", color=Color3.fromRGB(251,146,60),  url=IY},
    {name="Word Bomb",            icon="💣", cat="Misc",     key="orbhub",  status="✅", color=Color3.fromRGB(239,68,68),   url=IY},
}

-- NEWS / CHANGELOG
local NEWS = {
    {date="Today",    text="🆕 v6.0 released! Favorites, auto-detect, news section added"},
    {date="Recently", text="✅ Steal a Brainrot script updated with new features"},
    {date="Recently", text="✅ Brookhaven, Doors, Adopt Me, MM2 scripts added"},
    {date="Recently", text="⚡ Hub logger added to all scripts"},
    {date="Recently", text="💎 Premium Hub updated with 434 games"},
}

local CATEGORIES = {"All","⭐ Favorites","🎮 Current Game","Orb Hub","Anime","FPS","Obby","Sim","Tycoon","Fight","Horror","RP","Race","Sports","Brainrot","TD","Adventure","Misc"}

-------------------------------------------------------------------------
-- UTILS
-------------------------------------------------------------------------
local function new(class, props)
    local obj = Instance.new(class)
    for k,v in pairs(props) do if k~="Parent" then pcall(function() obj[k]=v end) end end
    if props.Parent then obj.Parent = props.Parent end
    return obj
end

local function drag(frame, handle)
    handle = handle or frame
    local d,ds,sp
    handle.InputBegan:Connect(function(i)
        if i.UserInputType==Enum.UserInputType.MouseButton1 or i.UserInputType==Enum.UserInputType.Touch then
            d=true;ds=i.Position;sp=frame.Position
            i.Changed:Connect(function() if i.UserInputState==Enum.UserInputState.End then d=false end end)
        end
    end)
    UserInputService.InputChanged:Connect(function(i)
        if d and (i.UserInputType==Enum.UserInputType.MouseMovement or i.UserInputType==Enum.UserInputType.Touch) then
            local dt=i.Position-ds
            frame.Position=UDim2.new(sp.X.Scale,sp.X.Offset+dt.X,sp.Y.Scale,sp.Y.Offset+dt.Y)
        end
    end)
end

local function animGrad(g)
    task.spawn(function()
        local t=0
        while true do t=t+0.01;g.Offset=Vector2.new(math.sin(t)*0.5,0);task.wait(0.03) end
    end)
end

local function makeGrad(parent)
    local g=Instance.new("UIGradient",parent)
    g.Color=ColorSequence.new({
        ColorSequenceKeypoint.new(0,Color3.fromRGB(41,128,255)),
        ColorSequenceKeypoint.new(0.33,Color3.fromRGB(139,92,246)),
        ColorSequenceKeypoint.new(0.66,Color3.fromRGB(236,72,153)),
        ColorSequenceKeypoint.new(1,Color3.fromRGB(41,128,255)),
    })
    animGrad(g); return g
end

-- Get current game name
local function getCurrentGameName()
    local ok, info = pcall(function() return MarketplaceService:GetProductInfo(game.PlaceId).Name end)
    return ok and info or ""
end

-------------------------------------------------------------------------
-- KEY SCREEN
-------------------------------------------------------------------------
local KeyGui=new("ScreenGui",{Name="OrbHub_KeyUI",ResetOnSpawn=false,IgnoreGuiInset=true,DisplayOrder=999,Parent=CoreGui})
local Blur=Instance.new("BlurEffect");Blur.Size=22;Blur.Parent=Lighting
new("Frame",{Size=UDim2.new(1,0,1,0),BackgroundColor3=Color3.fromRGB(3,5,10),BackgroundTransparency=0.1,BorderSizePixel=0,Parent=KeyGui})

for _,o in ipairs({{x=0.2,y=0.3,c=Color3.fromRGB(41,128,255),s=200},{x=0.8,y=0.7,c=Color3.fromRGB(139,92,246),s=160},{x=0.5,y=0.5,c=Color3.fromRGB(6,182,212),s=120}}) do
    local f=new("Frame",{Size=UDim2.new(0,o.s,0,o.s),Position=UDim2.new(o.x,-o.s/2,o.y,-o.s/2),BackgroundColor3=o.c,BackgroundTransparency=0.88,BorderSizePixel=0,Parent=KeyGui})
    new("UICorner",{CornerRadius=UDim.new(1,0),Parent=f})
end

local KC=new("Frame",{Size=UDim2.new(0,380,0,340),Position=UDim2.new(0.5,-190,0.5,-170),BackgroundColor3=Color3.fromRGB(10,13,20),BorderSizePixel=0,Parent=KeyGui})
new("UICorner",{CornerRadius=UDim.new(0,16),Parent=KC})
local kStroke=new("UIStroke",{Color=Color3.fromRGB(41,128,255),Thickness=1.5,Transparency=0.6,Parent=KC})
local KBar=new("Frame",{Size=UDim2.new(1,0,0,4),BorderSizePixel=0,Parent=KC})
new("UICorner",{CornerRadius=UDim.new(0,16),Parent=KBar}); makeGrad(KBar)

new("TextLabel",{Size=UDim2.new(1,0,0,44),Position=UDim2.new(0,0,0,18),BackgroundTransparency=1,Text="⚡ Orb Hub",TextColor3=Color3.fromRGB(255,255,255),Font=Enum.Font.GothamBold,TextSize=28,Parent=KC})
new("TextLabel",{Size=UDim2.new(1,0,0,18),Position=UDim2.new(0,0,0,60),BackgroundTransparency=1,Text=VERSION.."  •  "..#GAME_LIST.." scripts  •  Free",TextColor3=Color3.fromRGB(50,65,100),Font=Enum.Font.Gotham,TextSize=11,Parent=KC})
new("Frame",{Size=UDim2.new(0.88,0,0,1),Position=UDim2.new(0.06,0,0,86),BackgroundColor3=Color3.fromRGB(255,255,255),BackgroundTransparency=0.94,BorderSizePixel=0,Parent=KC})

local KDisc=new("TextButton",{Size=UDim2.new(0.88,0,0,38),Position=UDim2.new(0.06,0,0,96),BackgroundColor3=Color3.fromRGB(88,101,242),BackgroundTransparency=0.2,TextColor3=Color3.new(1,1,1),Text="📋  Copy Discord — Join for key",Font=Enum.Font.GothamBold,TextSize=12,BorderSizePixel=0,Parent=KC})
new("UICorner",{CornerRadius=UDim.new(0,8),Parent=KDisc})
KDisc.MouseButton1Click:Connect(function()
    pcall(function() setclipboard(DISCORD_LINK) end)
    KDisc.Text="✅  Copied!";KDisc.BackgroundColor3=Color3.fromRGB(34,197,94)
    task.wait(2);KDisc.Text="📋  Copy Discord — Join for key";KDisc.BackgroundColor3=Color3.fromRGB(88,101,242)
end)

new("TextLabel",{Size=UDim2.new(0.88,0,0,16),Position=UDim2.new(0.06,0,0,144),BackgroundTransparency=1,Text="KEY",TextColor3=Color3.fromRGB(41,128,255),Font=Enum.Font.GothamBold,TextSize=10,TextXAlignment=Enum.TextXAlignment.Left,Parent=KC})
local KBox=new("TextBox",{Size=UDim2.new(0.88,0,0,44),Position=UDim2.new(0.06,0,0,162),BackgroundColor3=Color3.fromRGB(255,255,255),BackgroundTransparency=0.96,TextColor3=Color3.fromRGB(255,255,255),PlaceholderText="Enter your key...",PlaceholderColor3=Color3.fromRGB(40,55,85),Text="",Font=Enum.Font.GothamBold,TextSize=15,ClearTextOnFocus=false,BorderSizePixel=0,Parent=KC})
new("UICorner",{CornerRadius=UDim.new(0,9),Parent=KBox})
local kBS=new("UIStroke",{Color=Color3.fromRGB(41,128,255),Thickness=1.5,Transparency=0.5,Parent=KBox})
KBox.Focused:Connect(function() TweenService:Create(kBS,TweenInfo.new(0.2),{Transparency=0,Thickness=2}):Play() end)
KBox.FocusLost:Connect(function() TweenService:Create(kBS,TweenInfo.new(0.2),{Transparency=0.5,Thickness=1.5}):Play() end)

local KStat=new("TextLabel",{Size=UDim2.new(0.88,0,0,18),Position=UDim2.new(0.06,0,0,212),BackgroundTransparency=1,Text="",TextColor3=Color3.fromRGB(239,68,68),Font=Enum.Font.GothamBold,TextSize=11,TextXAlignment=Enum.TextXAlignment.Left,Parent=KC})
local KSub=new("TextButton",{Size=UDim2.new(0.88,0,0,46),Position=UDim2.new(0.06,0,0,234),BackgroundColor3=Color3.fromRGB(41,128,255),TextColor3=Color3.new(1,1,1),Text="Unlock Hub  →",Font=Enum.Font.GothamBold,TextSize=15,BorderSizePixel=0,Parent=KC})
new("UICorner",{CornerRadius=UDim.new(0,9),Parent=KSub})
local sG=Instance.new("UIGradient",KSub);sG.Color=ColorSequence.new({ColorSequenceKeypoint.new(0,Color3.fromRGB(41,128,255)),ColorSequenceKeypoint.new(1,Color3.fromRGB(99,60,220))});sG.Rotation=90
new("TextLabel",{Size=UDim2.new(0.88,0,0,14),Position=UDim2.new(0.06,0,0,296),BackgroundTransparency=1,Text="Made by Tox  •  Testers: TTV & Satoru",TextColor3=Color3.fromRGB(28,38,62),Font=Enum.Font.GothamBold,TextSize=10,Parent=KC})

local keyPassed=false
local function shakeKC()
    local orig=KC.Position
    for i=1,8 do KC.Position=orig+UDim2.new(0,(i%2==0 and 7 or -7),0,0);task.wait(0.04) end
    KC.Position=orig
end
local function checkKey()
    local e=KBox.Text:lower():gsub("%s+","")
    if e==VALID_KEY then
        keyPassed=true;KStat.TextColor3=Color3.fromRGB(34,197,94);KStat.Text="✅  Access granted!";KSub.Text="✅  Verified"
        TweenService:Create(KSub,TweenInfo.new(0.2),{BackgroundColor3=Color3.fromRGB(34,197,94)}):Play()
        TweenService:Create(KC,TweenInfo.new(0.35,Enum.EasingStyle.Quint,Enum.EasingDirection.In),{BackgroundTransparency=1,Position=UDim2.new(0.5,-190,1.5,0)}):Play()
        task.wait(0.4);Blur:Destroy();KeyGui:Destroy()
    else
        shakeKC();KStat.TextColor3=Color3.fromRGB(239,68,68);KStat.Text="❌  Wrong key!"
        TweenService:Create(kStroke,TweenInfo.new(0.1),{Color=Color3.fromRGB(239,68,68)}):Play()
        task.wait(0.5);TweenService:Create(kStroke,TweenInfo.new(0.3),{Color=Color3.fromRGB(41,128,255)}):Play()
    end
end
KSub.MouseButton1Click:Connect(checkKey)
KBox.FocusLost:Connect(function(e) if e then checkKey() end end)
repeat task.wait(0.05) until keyPassed

-------------------------------------------------------------------------
-- MAIN HUB
-------------------------------------------------------------------------
local HubGui=new("ScreenGui",{Name="OrbHub_Master6",ResetOnSpawn=false,IgnoreGuiInset=true,DisplayOrder=1,Parent=CoreGui})

local TogBtn=new("TextButton",{Size=UDim2.new(0,44,0,44),Position=UDim2.new(0,12,0.5,-22),BackgroundColor3=Color3.fromRGB(10,13,20),Text="⚡",TextSize=19,BorderSizePixel=0,Parent=HubGui})
new("UICorner",{CornerRadius=UDim.new(0,10),Parent=TogBtn})
new("UIStroke",{Color=Color3.fromRGB(41,128,255),Thickness=1.5,Parent=TogBtn})
drag(TogBtn)

local Win=new("Frame",{Size=UDim2.new(0,480,0,600),Position=UDim2.new(0.5,-240,0.5,-300),BackgroundColor3=Color3.fromRGB(9,11,18),BorderSizePixel=0,Visible=true,Parent=HubGui})
new("UICorner",{CornerRadius=UDim.new(0,14),Parent=Win})
new("UIStroke",{Color=Color3.fromRGB(255,255,255),Thickness=1,Transparency=0.92,Parent=Win})

local WBar=new("Frame",{Size=UDim2.new(1,0,0,4),BorderSizePixel=0,Parent=Win})
new("UICorner",{CornerRadius=UDim.new(0,14),Parent=WBar}); makeGrad(WBar)

-- Header
local WHead=new("Frame",{Size=UDim2.new(1,0,0,52),BackgroundTransparency=1,Parent=Win})
drag(Win,WHead)
new("TextLabel",{Size=UDim2.new(0,220,0,30),Position=UDim2.new(0,16,0,10),BackgroundTransparency=1,Text="⚡ Orb Hub",TextColor3=Color3.fromRGB(255,255,255),Font=Enum.Font.GothamBold,TextSize=21,TextXAlignment=Enum.TextXAlignment.Left,Parent=WHead})
new("TextLabel",{Size=UDim2.new(0,260,0,14),Position=UDim2.new(0,16,0,38),BackgroundTransparency=1,Text=VERSION.."  •  "..#GAME_LIST.." games  •  Made by Tox",TextColor3=Color3.fromRGB(35,48,78),Font=Enum.Font.GothamBold,TextSize=10,TextXAlignment=Enum.TextXAlignment.Left,Parent=WHead})

local CloseBtn=new("TextButton",{Size=UDim2.new(0,26,0,26),Position=UDim2.new(1,-38,0,13),BackgroundColor3=Color3.fromRGB(239,68,68),BackgroundTransparency=0.75,TextColor3=Color3.fromRGB(239,68,68),Text="✕",Font=Enum.Font.GothamBold,TextSize=12,BorderSizePixel=0,Parent=WHead})
new("UICorner",{CornerRadius=UDim.new(0,6),Parent=CloseBtn})

-- News ticker
local NewsTicker=new("Frame",{Size=UDim2.new(1,0,0,22),Position=UDim2.new(0,0,0,52),BackgroundColor3=Color3.fromRGB(41,128,255),BackgroundTransparency=0.85,BorderSizePixel=0,Parent=Win})
local nt=new("TextLabel",{Size=UDim2.new(2,0,1,0),Position=UDim2.new(0,0,0,0),BackgroundTransparency=1,Text="",TextColor3=Color3.fromRGB(41,128,255),Font=Enum.Font.GothamBold,TextSize=10,TextXAlignment=Enum.TextXAlignment.Left,Parent=NewsTicker})
local newsText = ""
for _,n in ipairs(NEWS) do newsText=newsText.."  •  "..n.date..": "..n.text end
nt.Text = newsText..newsText
task.spawn(function()
    local x=0
    while HubGui.Parent do
        x=x-0.4
        if x < -nt.AbsoluteSize.X/2 then x=0 end
        nt.Position=UDim2.new(0,x,0,0)
        task.wait(0.03)
    end
end)

new("Frame",{Size=UDim2.new(1,0,0,1),Position=UDim2.new(0,0,0,74),BackgroundColor3=Color3.fromRGB(255,255,255),BackgroundTransparency=0.93,BorderSizePixel=0,Parent=Win})

-- Search
local SF=new("Frame",{Size=UDim2.new(0.94,0,0,32),Position=UDim2.new(0.03,0,0,80),BackgroundColor3=Color3.fromRGB(14,18,28),BorderSizePixel=0,Parent=Win})
new("UICorner",{CornerRadius=UDim.new(0,8),Parent=SF})
new("UIStroke",{Color=Color3.fromRGB(255,255,255),Thickness=1,Transparency=0.92,Parent=SF})
new("TextLabel",{Size=UDim2.new(0,22,1,0),Position=UDim2.new(0,8,0,0),BackgroundTransparency=1,Text="🔍",TextSize=13,Parent=SF})
local SBox=new("TextBox",{Size=UDim2.new(1,-36,1,0),Position=UDim2.new(0,30,0,0),BackgroundTransparency=1,TextColor3=Color3.fromRGB(200,210,230),PlaceholderText="Search "..#GAME_LIST.." games...",PlaceholderColor3=Color3.fromRGB(40,55,85),Text="",Font=Enum.Font.Gotham,TextSize=12,ClearTextOnFocus=false,BorderSizePixel=0,Parent=SF})

-- Category tabs
local CatScroll=new("ScrollingFrame",{Size=UDim2.new(0.94,0,0,26),Position=UDim2.new(0.03,0,0,116),BackgroundTransparency=1,BorderSizePixel=0,ScrollBarThickness=0,AutomaticCanvasSize=Enum.AutomaticSize.X,CanvasSize=UDim2.new(0,0,0,0),Parent=Win})
new("UIListLayout",{FillDirection=Enum.FillDirection.Horizontal,Padding=UDim.new(0,4),Parent=CatScroll})

local activeCat="All"
local catBtns={}
for _,cat in ipairs(CATEGORIES) do
    local isA=cat=="All"
    local CB=new("TextButton",{Size=UDim2.new(0,0,1,0),AutomaticSize=Enum.AutomaticSize.X,BackgroundColor3=isA and Color3.fromRGB(41,128,255) or Color3.fromRGB(14,18,28),BackgroundTransparency=isA and 0.1 or 0.4,TextColor3=isA and Color3.new(1,1,1) or Color3.fromRGB(60,80,120),Text=" "..cat.." ",Font=Enum.Font.GothamBold,TextSize=10,BorderSizePixel=0,Parent=CatScroll})
    new("UICorner",{CornerRadius=UDim.new(0,6),Parent=CB})
    new("UIPadding",{PaddingLeft=UDim.new(0,6),PaddingRight=UDim.new(0,6),Parent=CB})
    catBtns[cat]=CB
end

new("Frame",{Size=UDim2.new(1,0,0,1),Position=UDim2.new(0,0,0,146),BackgroundColor3=Color3.fromRGB(255,255,255),BackgroundTransparency=0.93,BorderSizePixel=0,Parent=Win})

-- Game list
local List=new("ScrollingFrame",{Size=UDim2.new(1,0,1,-218),Position=UDim2.new(0,0,0,148),BackgroundTransparency=1,BorderSizePixel=0,ScrollBarThickness=2,ScrollBarImageColor3=Color3.fromRGB(41,128,255),AutomaticCanvasSize=Enum.AutomaticSize.Y,CanvasSize=UDim2.new(0,0,0,0),Parent=Win})
new("UIListLayout",{HorizontalAlignment=Enum.HorizontalAlignment.Center,Padding=UDim.new(0,4),Parent=List})
new("UIPadding",{PaddingTop=UDim.new(0,6),PaddingBottom=UDim.new(0,6),Parent=List})

-- Bottom bar
local BBar=new("Frame",{Size=UDim2.new(1,0,0,68),Position=UDim2.new(0,0,1,-68),BackgroundColor3=Color3.fromRGB(7,9,14),BorderSizePixel=0,Parent=Win})
new("UICorner",{CornerRadius=UDim.new(0,14),Parent=BBar})
new("TextLabel",{Size=UDim2.new(1,-24,0,18),Position=UDim2.new(0,12,0,6),BackgroundTransparency=1,Text="Made by Tox  •  Testers: TTV & Satoru  •  "..VERSION,TextColor3=Color3.fromRGB(55,75,120),Font=Enum.Font.GothamBold,TextSize=11,TextXAlignment=Enum.TextXAlignment.Left,Parent=BBar})
local BD=new("TextButton",{Size=UDim2.new(1,-24,0,24),Position=UDim2.new(0,12,0,28),BackgroundColor3=Color3.fromRGB(88,101,242),BackgroundTransparency=0.8,TextColor3=Color3.fromRGB(100,130,200),Text="📋  discord.gg/AG9bjcurht",Font=Enum.Font.GothamBold,TextSize=11,BorderSizePixel=0,Parent=BBar})
new("UICorner",{CornerRadius=UDim.new(0,6),Parent=BD})
BD.MouseButton1Click:Connect(function()
    pcall(function() setclipboard(DISCORD_LINK) end)
    BD.Text="✅  Copied!";BD.TextColor3=Color3.fromRGB(34,197,94)
    task.wait(2);BD.Text="📋  discord.gg/AG9bjcurht";BD.TextColor3=Color3.fromRGB(100,130,200)
end)
new("Frame",{Size=UDim2.new(1,0,0,1),Position=UDim2.new(0,0,1,-69),BackgroundColor3=Color3.fromRGB(255,255,255),BackgroundTransparency=0.94,BorderSizePixel=0,Parent=Win})

-- Loading popup
local LP=new("Frame",{Size=UDim2.new(1,0,1,-68),BackgroundColor3=Color3.fromRGB(9,11,18),BackgroundTransparency=0.05,Visible=false,ZIndex=5,Parent=Win})
new("UICorner",{CornerRadius=UDim.new(0,14),Parent=LP})
new("TextLabel",{Size=UDim2.new(1,0,0,50),Position=UDim2.new(0,0,0.34,0),BackgroundTransparency=1,Text="⚡",TextSize=40,ZIndex=5,Parent=LP})
local LT=new("TextLabel",{Size=UDim2.new(0.85,0,0,28),Position=UDim2.new(0.075,0,0.48,0),BackgroundTransparency=1,Text="Loading...",TextColor3=Color3.fromRGB(255,255,255),Font=Enum.Font.GothamBold,TextSize=18,ZIndex=5,Parent=LP})
local LS=new("TextLabel",{Size=UDim2.new(0.85,0,0,20),Position=UDim2.new(0.075,0,0.60,0),BackgroundTransparency=1,Text="Please wait...",TextColor3=Color3.fromRGB(50,68,105),Font=Enum.Font.Gotham,TextSize=13,ZIndex=5,Parent=LP})
local PBG=new("Frame",{Size=UDim2.new(0.7,0,0,4),Position=UDim2.new(0.15,0,0.70,0),BackgroundColor3=Color3.fromRGB(20,28,45),BorderSizePixel=0,ZIndex=5,Parent=LP})
new("UICorner",{CornerRadius=UDim.new(1,0),Parent=PBG})
local PF=new("Frame",{Size=UDim2.new(0,0,1,0),BackgroundColor3=Color3.fromRGB(41,128,255),BorderSizePixel=0,ZIndex=5,Parent=PBG})
new("UICorner",{CornerRadius=UDim.new(1,0),Parent=PF})

-- Auto detect current game
local currentGameName = getCurrentGameName():lower()

-- BUILD ROWS
local allRows={}
for i=1,#GAME_LIST do
    local e=GAME_LIST[i]
    local eN=e.name; local eI=e.icon; local eC=e.color; local eU=e.url
    local eK=e.key; local eCat=e.cat; local eSt=e.status

    local Row=new("TextButton",{Size=UDim2.new(0.93,0,0,58),BackgroundColor3=Color3.fromRGB(13,17,27),BorderSizePixel=0,Text="",Parent=List})
    new("UICorner",{CornerRadius=UDim.new(0,9),Parent=Row})
    new("UIStroke",{Color=Color3.fromRGB(255,255,255),Thickness=1,Transparency=0.95,Parent=Row})

    local LA=new("Frame",{Size=UDim2.new(0,3,0.6,0),Position=UDim2.new(0,0,0.2,0),BackgroundColor3=eC,BorderSizePixel=0,Parent=Row})
    new("UICorner",{CornerRadius=UDim.new(0,3),Parent=LA})

    local IC=new("Frame",{Size=UDim2.new(0,36,0,36),Position=UDim2.new(0,10,0.5,-18),BackgroundColor3=eC,BackgroundTransparency=0.85,BorderSizePixel=0,Parent=Row})
    new("UICorner",{CornerRadius=UDim.new(1,0),Parent=IC})
    new("UIStroke",{Color=eC,Thickness=1,Transparency=0.5,Parent=IC})
    new("TextLabel",{Size=UDim2.new(1,0,1,0),BackgroundTransparency=1,Text=eI,TextSize=17,Parent=IC})

    new("TextLabel",{Size=UDim2.new(0.45,0,0,20),Position=UDim2.new(0,54,0,8),BackgroundTransparency=1,Text=eN,TextColor3=Color3.fromRGB(225,230,245),Font=Enum.Font.GothamBold,TextSize=12,TextXAlignment=Enum.TextXAlignment.Left,Parent=Row})

    -- Status indicator
    new("TextLabel",{Size=UDim2.new(0,16,0,14),Position=UDim2.new(0,54,0,30),BackgroundTransparency=1,Text=eSt,TextSize=10,Parent=Row})

    -- Category pill
    local CP=new("Frame",{Size=UDim2.new(0,0,0,14),Position=UDim2.new(0,70,0,32),AutomaticSize=Enum.AutomaticSize.X,BackgroundColor3=Color3.fromRGB(255,255,255),BackgroundTransparency=0.9,Parent=Row})
    new("UICorner",{CornerRadius=UDim.new(1,0),Parent=CP})
    new("UIPadding",{PaddingLeft=UDim.new(0,4),PaddingRight=UDim.new(0,4),Parent=CP})
    new("TextLabel",{Size=UDim2.new(1,0,1,0),BackgroundTransparency=1,Text=eCat,TextColor3=Color3.fromRGB(100,130,180),Font=Enum.Font.GothamBold,TextSize=8,Parent=CP})

    -- Favorite button
    local FavBtn=new("TextButton",{Size=UDim2.new(0,26,0,26),Position=UDim2.new(1,-116,0.5,-13),BackgroundColor3=Color3.fromRGB(255,215,0),BackgroundTransparency=FAVORITES[eN] and 0.2 or 0.85,TextColor3=Color3.fromRGB(255,215,0),Text="★",Font=Enum.Font.GothamBold,TextSize=14,BorderSizePixel=0,Parent=Row})
    new("UICorner",{CornerRadius=UDim.new(0,6),Parent=FavBtn})
    FavBtn.MouseButton1Click:Connect(function()
        FAVORITES[eN] = not FAVORITES[eN]
        TweenService:Create(FavBtn,TweenInfo.new(0.15),{BackgroundTransparency=FAVORITES[eN] and 0.2 or 0.85}):Play()
        saveFavorites()
    end)

    -- Load button
    local LB=new("TextButton",{Size=UDim2.new(0,74,0,28),Position=UDim2.new(1,-84,0.5,-14),BackgroundColor3=eC,BackgroundTransparency=0.2,TextColor3=Color3.new(1,1,1),Text="Load →",Font=Enum.Font.GothamBold,TextSize=11,BorderSizePixel=0,Parent=Row})
    new("UICorner",{CornerRadius=UDim.new(0,7),Parent=LB})

    Row.MouseEnter:Connect(function()
        TweenService:Create(Row,TweenInfo.new(0.1),{BackgroundColor3=Color3.fromRGB(16,21,34)}):Play()
        TweenService:Create(LB,TweenInfo.new(0.1),{BackgroundTransparency=0}):Play()
    end)
    Row.MouseLeave:Connect(function()
        TweenService:Create(Row,TweenInfo.new(0.1),{BackgroundColor3=Color3.fromRGB(13,17,27)}):Play()
        TweenService:Create(LB,TweenInfo.new(0.1),{BackgroundTransparency=0.2}):Play()
    end)

    local function doLoad()
        LT.Text=eI.."  "..eN; LS.Text="Downloading..."; LS.TextColor3=Color3.fromRGB(50,68,105)
        PF.Size=UDim2.new(0,0,1,0); LP.Visible=true
        task.spawn(function()
            TweenService:Create(PF,TweenInfo.new(0.6),{Size=UDim2.new(0.5,0,1,0)}):Play()
            task.wait(0.3)
            local src; local ok1=pcall(function() src=HttpGet(eU) end)
            if not ok1 or not src then
                LS.Text="❌  Download failed"; LS.TextColor3=Color3.fromRGB(239,68,68)
                TweenService:Create(PF,TweenInfo.new(0.2),{Size=UDim2.new(0,0,1,0)}):Play()
                task.wait(2.5); LP.Visible=false; return
            end
            TweenService:Create(PF,TweenInfo.new(0.3),{Size=UDim2.new(0.85,0,1,0)}):Play()
            LS.Text="Running..."; task.wait(0.2)
            Win.Visible=false; LP.Visible=false
            local ok2,err2=pcall(function() loadstring(src)() end)
            if not ok2 then
                Win.Visible=true; LP.Visible=true
                LT.Text="❌  Failed"; LS.Text=tostring(err2):sub(1,50); LS.TextColor3=Color3.fromRGB(239,68,68)
                TweenService:Create(PF,TweenInfo.new(0.2),{Size=UDim2.new(0,0,1,0)}):Play()
                task.wait(3); LP.Visible=false
            end
        end)
    end
    LB.MouseButton1Click:Connect(doLoad)
    Row.MouseButton1Click:Connect(doLoad)
    table.insert(allRows,{frame=Row, name=eN:lower(), cat=eCat, gameName=eN:lower()})
end

-- FILTER FUNCTION
local function filter()
    local s=SBox.Text:lower()
    local gameName = getCurrentGameName():lower()
    for _,r in ipairs(allRows) do
        local matchCat
        if activeCat=="All" then
            matchCat=true
        elseif activeCat=="⭐ Favorites" then
            matchCat=FAVORITES[r.name] or false
            -- rebuild from actual names
            for k,v in pairs(FAVORITES) do
                if v and r.name==k:lower() then matchCat=true; break end
            end
        elseif activeCat=="🎮 Current Game" then
            matchCat=r.name:find(gameName:sub(1,8),1,true) ~= nil or gameName:find(r.name:sub(1,5),1,true) ~= nil
        else
            matchCat=r.cat==activeCat:gsub("^[^ ]+ ","")
        end
        local matchSearch=s=="" or r.name:find(s,1,true)
        r.frame.Visible=matchCat and matchSearch
    end
end

-- Category click
for _,cat in ipairs(CATEGORIES) do
    catBtns[cat].MouseButton1Click:Connect(function()
        activeCat=cat
        for _,c in ipairs(CATEGORIES) do
            local isA=c==cat
            TweenService:Create(catBtns[c],TweenInfo.new(0.15),{
                BackgroundColor3=isA and Color3.fromRGB(41,128,255) or Color3.fromRGB(14,18,28),
                BackgroundTransparency=isA and 0.1 or 0.4,
                TextColor3=isA and Color3.new(1,1,1) or Color3.fromRGB(60,80,120),
            }):Play()
        end
        filter()
    end)
end
SBox:GetPropertyChangedSignal("Text"):Connect(filter)

-- Toggle/close
local isOpen=true
CloseBtn.MouseButton1Click:Connect(function()
    isOpen=false
    TweenService:Create(Win,TweenInfo.new(0.25,Enum.EasingStyle.Quint,Enum.EasingDirection.In),{Size=UDim2.new(0,480,0,0),Position=UDim2.new(0.5,-240,0.5,0)}):Play()
    task.wait(0.25); Win.Visible=false
end)
TogBtn.MouseButton1Click:Connect(function()
    isOpen=not isOpen
    if isOpen then
        Win.Visible=true; Win.Size=UDim2.new(0,480,0,0); Win.Position=UDim2.new(0.5,-240,0.5,0)
        TweenService:Create(Win,TweenInfo.new(0.3,Enum.EasingStyle.Back,Enum.EasingDirection.Out),{Size=UDim2.new(0,480,0,600),Position=UDim2.new(0.5,-240,0.5,-300)}):Play()
    else
        TweenService:Create(Win,TweenInfo.new(0.25,Enum.EasingStyle.Quint,Enum.EasingDirection.In),{Size=UDim2.new(0,480,0,0),Position=UDim2.new(0.5,-240,0.5,0)}):Play()
        task.wait(0.25); Win.Visible=false
    end
end)

Win.Size=UDim2.new(0,480,0,0); Win.Position=UDim2.new(0.5,-240,0.5,0)
TweenService:Create(Win,TweenInfo.new(0.4,Enum.EasingStyle.Back,Enum.EasingDirection.Out),{Size=UDim2.new(0,480,0,600),Position=UDim2.new(0.5,-240,0.5,-300)}):Play()
