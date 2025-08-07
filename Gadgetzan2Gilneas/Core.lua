-- Gadgetzan2Gilneas - Final Core Logic and UI (Manual Frame Version)

G2G = {}

function G2G:FindPath(startNodeId, endNodeId)
    if not G2G_Data.Nodes[startNodeId] or not G2G_Data.Nodes[endNodeId] then
        return nil, 0, "One or both Node IDs do not exist."
    end
    local distances, previous, toVisit = {}, {}, {}
    for id in pairs(G2G_Data.Nodes) do distances[id] = math.huge; previous[id] = nil; end
    distances[startNodeId] = 0
    table.insert(toVisit, startNodeId)
    while #toVisit > 0 do
        table.sort(toVisit, function(a, b) return distances[a] < distances[b] end)
        local currentNodeId = table.remove(toVisit, 1)
        if currentNodeId == endNodeId then break end
        if G2G_Data.Adjacency[currentNodeId] then
            for _, connection in ipairs(G2G_Data.Adjacency[currentNodeId]) do
                local neighborId, cost, newCost = connection.target, connection.cost, distances[currentNodeId] + connection.cost
                if newCost < distances[neighborId] then
                    distances[neighborId] = newCost; previous[neighborId] = currentNodeId; table.insert(toVisit, neighborId);
                end
            end
        end
    end
    local path, current = {}, endNodeId
    while current do table.insert(path, 1, current); current = previous[current]; end
    if not path[1] or path[1] ~= startNodeId then return nil, 0, "No valid path could be constructed." end
    return path, distances[endNodeId]
end

local eventFrame = CreateFrame("Frame")
eventFrame:RegisterEvent("PLAYER_LOGIN")

eventFrame:SetScript("OnEvent", function(self, event)
    
    -- Create the Main Frame using a simpler, more reliable template
    local mainFrame = CreateFrame("Frame", "G2G_MainFrame", UIParent, "BackdropTemplate")
    mainFrame:SetSize(400, 450)
    mainFrame:SetPoint("CENTER")
    mainFrame:SetBackdrop({
        bgFile = "Interface/DialogFrame/UI-DialogBox-Background-Dark",
        edgeFile = "Interface/DialogFrame/UI-DialogBox-Border",
        tile = true, tileSize = 32, edgeSize = 32,
        insets = { left = 11, right = 12, top = 12, bottom = 11 }
    })
    
    -- Manually add frame movability
    mainFrame:SetMovable(true)
    mainFrame:EnableMouse(true)
    mainFrame:RegisterForDrag("LeftButton")
    mainFrame:SetScript("OnDragStart", mainFrame.StartMoving)
    mainFrame:SetScript("OnDragStop", mainFrame.StopMovingOrSizing)
    mainFrame:Hide()

    -- Manually create a Title
    local title = mainFrame:CreateFontString(nil, "ARTWORK", "GameFontNormal")
    title:SetPoint("TOP", mainFrame, "TOP", 0, -18)
    title:SetText("Gadgetzan2Gilneas Route Finder")

    -- Manually create a Close button
    local closeButton = CreateFrame("Button", nil, mainFrame, "UIPanelCloseButton")
    closeButton:SetPoint("TOPRIGHT", mainFrame, "TOPRIGHT", 0, 0)

    -- Create Start and End input boxes
    local startLabel = mainFrame:CreateFontString(nil, "ARTWORK", "GameFontNormal")
    startLabel:SetPoint("TOPLEFT", 30, -50)
    startLabel:SetText("Start:")
    
    local startBox = CreateFrame("EditBox", nil, mainFrame, "InputBoxTemplate")
    startBox:SetSize(120, 32)
    startBox:SetPoint("LEFT", startLabel, "RIGHT", 5, 0)

    local endLabel = mainFrame:CreateFontString(nil, "ARTWORK", "GameFontNormal")
    endLabel:SetPoint("LEFT", startBox, "RIGHT", 20, 0)
    endLabel:SetText("End:")

    local endBox = CreateFrame("EditBox", nil, mainFrame, "InputBoxTemplate")
    endBox:SetSize(120, 32)
    endBox:SetPoint("LEFT", endLabel, "RIGHT", 5, 0)

    -- Create the Results Scroll Frame
    local scrollFrame = CreateFrame("ScrollFrame", nil, mainFrame, "UIPanelScrollFrameTemplate")
    scrollFrame:SetSize(340, 280)
    scrollFrame:SetPoint("TOP", startLabel, "BOTTOM", 0, -45)
    
    local scrollChild = CreateFrame("Frame")
    scrollFrame:SetScrollChild(scrollChild)
    scrollChild:SetSize(320, 280)

    -- Create the "Find Route" Button
    local findButton = CreateFrame("Button", nil, mainFrame, "UIPanelButtonTemplate")
    findButton:SetSize(120, 25)
    findButton:SetPoint("TOP", startLabel, "BOTTOM", 0, -10)
    findButton:SetText("Find Route")
    
    findButton:SetScript("OnClick", function()
        local startId = startBox:GetText()
        local endId = endBox:GetText()
        if startId ~= "" and endId ~= "" then
            local path, totalCost, err = G2G:FindPath(startId, endId)
            if path then
                for _, child in ipairs({scrollChild:GetChildren()}) do child:Hide() end
                local yOffset = -15
                local costString = scrollChild:CreateFontString(nil, "ARTWORK", "GameFontNormal")
                costString:SetPoint("TOPLEFT", 10, yOffset)
                costString:SetText("|cff20ff20Total Cost:|r " .. totalCost)
                yOffset = yOffset - 20
                for i, nodeId in ipairs(path) do
                    local nodeInfo = G2G_Data.Nodes[nodeId]
                    local nodeName = nodeInfo and nodeInfo.name or "Unknown Node"
                    local stepString = scrollChild:CreateFontString(nil, "ARTWORK", "GameFontNormal")
                    stepString:SetPoint("TOPLEFT", 15, yOffset)
                    stepString:SetText(string.format("%d. %s (%s)", i, nodeName, nodeId))
                    yOffset = yOffset - 15
                end
                local newHeight = math.abs(yOffset); if newHeight > 280 then scrollChild:SetHeight(newHeight) end
            else
                print("|cffff2020G2G Error:|r " .. (err or "No path found."))
            end
        end
    end)
    
    SLASH_G2G1 = "/g2g"
    SlashCmdList["G2G"] = function() mainFrame:SetShown(not mainFrame:IsShown()) end
    
    print("|cff20ff20G2G:|r Addon loaded successfully. Type |cffffd100/g2g|r to toggle the window.")
    self:UnregisterEvent("PLAYER_LOGIN")
end)