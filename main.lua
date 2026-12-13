local buttons = {{400, 200, 300, 60, "Number Guessing Game", "NumberGuesserScreen"}, {400, 275, 300, 60, "Rock Paper Scissors", "RockPaperScreen"}, {400, 350, 300, 60, "Aim Trainer", "AimScreen"}}
local RockpaperscissorsButtons = {{80, 320, 180, 70, "Rock"}, {310, 320, 180, 70, "Paper"}, {540, 320, 180, 70, "Scissors"}}
local RockpaperscissorsMoves = {"Rock", "Paper", "Scissors"}

local function pointer(PointX, PointY, BoxX, BoxY, BoxWidth, BoxHeight)
    if PointX > BoxX and PointX < BoxX + BoxWidth and PointY > BoxY and PointY < BoxY + BoxHeight then
        return true
        else return false
    end
end

function love.load()
    regularSize = love.graphics.newFont(22)
    titleSize = love.graphics.newFont(48)
    tinySize = love.graphics.newFont(10)
    love.graphics.setFont(regularSize)
    screenState = "StartMenu"
    secretNumber = love.math.random(1, 20)
    guessText = ""
    GuessMessage = "Guess a number from 1-20 and press enter."
    RockPaperScissorsResult = "Pick Rock, Paper, or Scissors!"
    ScoreRockPaperScissors = 0
    aimX = love.math.random(100, 700)
    aimY = love.math.random(100, 500)
    aimSize = 60
    aimScore = 0
    aimTime = 20    
    love.graphics.setBackgroundColor(0.12, 0.12, 0.14)
end

function love.draw()
    if screenState == "StartMenu" then
            love.graphics.setFont(titleSize)
            love.graphics.setColor(0.902, 0.345, 0.627) -- LÖVE pink!
            love.graphics.print("LÖVEly", 55, 185)
            love.graphics.setColor(1, 1, 1)
            love.graphics.print("Minigames", 55, 245)
            love.graphics.setFont(tinySize)
            love.graphics.print("By ShowStarter Ouuuuu", 55, 305)   
            love.graphics.setFont(regularSize)
        for i, btn in ipairs(buttons) do
            love.graphics.rectangle("line", btn[1], btn[2], btn[3], btn[4])
            love.graphics.print (btn[5], btn[1] + 10, btn[2] + 12)  
        end
    elseif screenState == "NumberGuesserScreen" then
        love.graphics.print(GuessMessage, 50, 50)
        love.graphics.print(guessText, 50, 90)
    elseif screenState == "RockPaperScreen" then
        love.graphics.print(RockPaperScissorsResult, 80, 120)
        love.graphics.print(ScoreRockPaperScissors, 80, 180)
        for i, btn in ipairs(RockpaperscissorsButtons) do
            love.graphics.rectangle("line", btn[1], btn[2], btn[3], btn[4])
            love.graphics.print(btn[5], btn[1] + 50, btn[2] + 22)
        end
    elseif screenState == "AimScreen" then
        love.graphics.print("Aim score: " .. aimScore, 50, 30)
        love.graphics.print("Time: " .. math.ceil(aimTime), 50, 60)
        if aimTime > 0 then
            love.graphics.setColor(1, 0.2, 0.2)
            love.graphics.rectangle("fill", aimX, aimY, aimSize, aimSize)
            love.graphics.setColor(1, 1, 1)
        else 
            love.graphics.print("Time's Up! Final Score: " .. aimScore, 200, 200)
        end
    else love.graphics.print(screenState, 50, 50)
    end
    if screenState ~= "StartMenu" then
            love.graphics.setFont(tinySize)
            love.graphics.setColor(1, 1, 1)
            love.graphics.print("Press ESC to return to menu", 50, 550)
            love.graphics.setFont(regularSize)
            love.graphics.setColor(0.902, 0.345, 0.627) -- your LÖVE pink!
            love.graphics.setLineWidth(3)
            love.graphics.rectangle("line", 20, 20, 760, 560)
            love.graphics.setLineWidth(1)
            love.graphics.setColor(1, 1, 1)
    end
end

function love.mousepressed(x, y, button)
    if button == 1 and screenState == "StartMenu" then
        for i, btn in ipairs(buttons) do
            if pointer(x, y, btn[1], btn[2], btn[3], btn[4]) then
                screenState = btn[6]
            if screenState == "AimScreen" then
                aimScore = 0
                aimTime = 20
            elseif screenState == "NumberGuesserScreen" then
                secretNumber = love.math.random(1, 20)
                guessText = ""
                GuessMessage = "Guess a number from 1-20 and press enter."
    end
end
        end
        elseif button == 1 and screenState == "RockPaperScreen" then
            for i, btn in ipairs(RockpaperscissorsButtons) do
                if pointer(x, y, btn[1], btn[2], btn[3], btn[4]) then
                    local player = btn[5]
                    local bot = RockpaperscissorsMoves[love.math.random(1, 3)]
                        if player == bot then
                            RockPaperScissorsResult = "Tie!, both picked " .. player
                        elseif (player == "Rock" and bot == "Scissors") or (player == "Paper" and bot == "Rock") or (player == "Scissors" and bot == "Paper") then
                            RockPaperScissorsResult = "You Win! " .. player .. " beat " .. bot
                            ScoreRockPaperScissors = ScoreRockPaperScissors + 1
                        else
                            RockPaperScissorsResult = "You Lose! " .. bot .. " beat " .. player
                        end 
                      
                end
            end
            elseif button == 1 and screenState == "AimScreen" and aimTime > 0 then
                if pointer(x, y, aimX, aimY, aimSize, aimSize) then
                    aimScore = aimScore + 1
                    aimX = love.math.random(100, 700)
                    aimY = love.math.random(100, 500)
        end
    end
end

function love.keypressed(key)
    if key == "escape" then
        screenState = "StartMenu"
    elseif screenState == "NumberGuesserScreen" then
        if tonumber(key) ~= nil then            
            guessText = guessText .. key
        elseif key == "backspace" then
            guessText = ""
        elseif key == "return" and guessText ~= "" then
            local num = tonumber(guessText)
            if num > secretNumber then
                GuessMessage = "too high!"
            elseif num < secretNumber then
                GuessMessage = "Too low!"
            elseif num == secretNumber then
                GuessMessage = "You win!"
            end
            guessText = ""
        end
    end
end

function love.update(dt)
    if screenState == "AimScreen" and aimTime > 0 then
        aimTime = aimTime - dt
        if aimTime < 0 then
            aimTime = 0
        end
    end
end

