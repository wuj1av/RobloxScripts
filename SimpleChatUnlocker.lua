local cg = game["CoreGui"]
local chat = cg.ExperienceChat
local hasUnlocked = chat.appLayout.chatInputRow.fillArea.chatInputBar.Visible
chat.appLayout.chatInputRow.fillArea.chatInputBar.Visible = true
for i, e in chat.appLayout.chatWindow.contentFrame.scrollingView.bottomLockedScrollView.scrollView:GetChildren() do
	if e:IsA("Frame") and not hasUnlocked and e:FindFirstChild("TextMessage") and e.TextMessage.BodyText.Text:find("You can only view system messages here. Chat is not available in your region.") then
		local msg = e:Clone()
		msg.TextMessage.BodyText.Text = e.TextMessage.BodyText.Text:gsub("You can only view system messages here. Chat is not available in your region.", "Chat is successfully unblocked!")
		msg.TextMessage.BodyText:GetPropertyChangedSignal("Text"):Connect(function() msg.TextMessage.BodyText.Text = e.TextMessage.BodyText.Text:gsub("You can only view system messages here. Chat is not available in your region.", "Chat is successfully unblocked!") end)
		msg.Parent = e.Parent
	end
end
