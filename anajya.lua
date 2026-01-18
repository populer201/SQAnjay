repeat wait()
until game:GetService("CoreGui"):FindFirstChild("BuildMode")

function TRLT2()
    local suc, er = pcall(function()
        if game:GetService("CoreGui"):FindFirstChild("BuildMode") then
            local we = game:GetService("CoreGui"):FindFirstChild("BuildMode").MainButtons
            we.AnchorPoint = Vector2.new(0,0.5)
            we.Position = UDim2.new(we.Position.X.Scale,0,0.5,0)
        end
    end)
    if er then
        print(er)
    end
end

game:GetService("CoreGui"):FindFirstChild("BuildMode").MainButtons.Changed:Connect(TRLT2)
