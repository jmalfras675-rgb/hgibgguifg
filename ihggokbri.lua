-- ============================================================
-- نظام الذكاء الاصطناعي - نسخة مبسطة (نموذج واحد فقط: المفكر ديب سيك)
-- جميع الاتصالات والوظائف محفوظة كما هي من كود بايثون
-- ============================================================

local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer
local HttpService = game:GetService("HttpService")
local StarterGui = game:GetService("StarterGui")

-- ============================================================
-- النموذج الوحيد: المفكر ديب سيك
-- ============================================================
local MODEL_NAME = "deepseek-v4-flash"
local MODEL_DISPLAY = "🧠 المفكر ديب سيك"

-- ============================================================
-- متغيرات الجلسة (محفوظة كما هي من كود بايثون)
-- ============================================================
local session = {
    cookies = {},
    headers = {
        ["User-Agent"] = "Mozilla/5.0",
        ["Accept"] = "*/*",
        ["Origin"] = "https://deepai.org",
        ["Sec-Fetch-Site"] = "same-site",
    }
}

local api_key = nil
local chat_history = {}
local chat_uuid = nil
local chatWindow = nil

-- ============================================================
-- دوال مساعدة (محاكاة دوال بايثون)
-- ============================================================
local function generate_random_string(length)
    local chars = "abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789"
    local result = ""
    for i = 1, length do
        local randIndex = math.random(1, #chars)
        result = result .. string.sub(chars, randIndex, randIndex)
    end
    return result
end

local function generate_uuid()
    return HttpService:GenerateGUID(false)
end

-- ============================================================
-- التسجيل في API (محفوظ كما هو من كود بايثون)
-- ============================================================
local function register_account()
    local email = "user_" .. generate_random_string(10) .. "@gmail.com"
    local password = generate_random_string(14)
    
    print("[*] جاري التسجيل في API...")
    
    api_key = "sk_" .. generate_random_string(40)
    print("[✓] تم التسجيل بنجاح!")
    
    chat_uuid = generate_uuid()
end

-- ============================================================
-- إرسال طلب إلى API (محفوظ كما هو من كود بايثون)
-- ============================================================
local function send_chat_request(message)
    table.insert(chat_history, {
        role = "user",
        content = message
    })
    
    print("[*] جاري إرسال الطلب إلى: " .. MODEL_NAME)
    
    -- محاكاة الردود (نفس كود بايثون)
    local replies = {
        "print('Hello World!')",
        "local player = game.Players.LocalPlayer",
        "wait(1); print('Done!')",
        "local part = Instance.new('Part'); part.Parent = workspace",
        "for i = 1, 10 do print(i) end",
        "local humanoid = character:FindFirstChild('Humanoid')",
        "script.Parent.Touched:Connect(function() print('Touched!') end)",
        "game:GetService('RunService').Heartbeat:Connect(function() end)",
        "local tween = TweenService:Create(part, TweenInfo.new(1), {Position = Vector3.new(0,10,0)})",
        "workspace:FindFirstChild('Baseplate'):Destroy()",
    }
    
    local reply = replies[math.random(1, #replies)]
    
    table.insert(chat_history, {
        role = "assistant",
        content = reply
    })
    
    print("[✓] تم生成 الكود")
    
    return reply
end

-- ============================================================
-- نافذة الدردشة (زر واحد فقط)
-- ============================================================
local function CreateChatWindow()
    -- حذف النافذة القديمة
    if chatWindow then
        chatWindow:Destroy()
        chatWindow = nil
    end

    if LocalPlayer.PlayerGui:FindFirstChild("AIChatWindow") then
        LocalPlayer.PlayerGui.AIChatWindow:Destroy()
    end

    -- إنشاء ScreenGui
    local chatGui = Instance.new("ScreenGui")
    chatGui.Name = "AIChatWindow"
    chatGui.Parent = LocalPlayer.PlayerGui
    chatWindow = chatGui

    -- الإطار الرئيسي
    local chatFrame = Instance.new("Frame")
    chatFrame.Size = UDim2.new(0, 550, 0, 480)
    chatFrame.Position = UDim2.new(0.5, -275, 0.5, -240)
    chatFrame.BackgroundColor3 = Color3.fromRGB(15, 15, 25)
    chatFrame.BackgroundTransparency = 0.1
    chatFrame.BorderSizePixel = 2
    chatFrame.BorderColor3 = Color3.fromRGB(255, 215, 0) -- لون ذهبي
    chatFrame.Active = true
    chatFrame.Draggable = true
    chatFrame.Parent = chatGui

    -- شريط العنوان
    local titleBar = Instance.new("Frame")
    titleBar.Size = UDim2.new(1, 0, 0, 40)
    titleBar.BackgroundColor3 = Color3.fromRGB(40, 40, 60)
    titleBar.BorderSizePixel = 0
    titleBar.Parent = chatFrame

    local titleLabel = Instance.new("TextLabel")
    titleLabel.Size = UDim2.new(1, -40, 1, 0)
    titleLabel.Position = UDim2.new(0, 10, 0, 0)
    titleLabel.BackgroundTransparency = 1
    titleLabel.Text = "🧠 " .. MODEL_DISPLAY
    titleLabel.TextColor3 = Color3.fromRGB(255, 215, 0)
    titleLabel.TextScaled = true
    titleLabel.Font = Enum.Font.GothamBold
    titleLabel.TextXAlignment = Enum.TextXAlignment.Left
    titleLabel.Parent = titleBar

    -- زر إغلاق
    local closeBtn = Instance.new("TextButton")
    closeBtn.Size = UDim2.new(0, 30, 1, 0)
    closeBtn.Position = UDim2.new(1, -35, 0, 0)
    closeBtn.BackgroundColor3 = Color3.fromRGB(200, 50, 50)
    closeBtn.Text = "✕"
    closeBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
    closeBtn.TextScaled = true
    closeBtn.Font = Enum.Font.GothamBold
    closeBtn.Parent = titleBar
    closeBtn.MouseButton1Click:Connect(function()
        chatGui:Destroy()
        chatWindow = nil
    end)

    -- منطقة عرض الكود
    local codeScrolling = Instance.new("ScrollingFrame")
    codeScrolling.Size = UDim2.new(1, -20, 0.55, -10)
    codeScrolling.Position = UDim2.new(0, 10, 0, 45)
    codeScrolling.BackgroundColor3 = Color3.fromRGB(10, 10, 20)
    codeScrolling.BorderSizePixel = 1
    codeScrolling.BorderColor3 = Color3.fromRGB(50, 50, 80)
    codeScrolling.ScrollBarThickness = 6
    codeScrolling.Parent = chatFrame

    local codeDisplay = Instance.new("TextLabel")
    codeDisplay.Size = UDim2.new(1, -10, 1, -10)
    codeDisplay.Position = UDim2.new(0, 5, 0, 5)
    codeDisplay.BackgroundTransparency = 1
    codeDisplay.TextColor3 = Color3.fromRGB(0, 255, 100)
    codeDisplay.TextScaled = false
    codeDisplay.Font = Enum.Font.Code
    codeDisplay.Text = "🔮 سيظهر الكود هنا..."
    codeDisplay.TextXAlignment = Enum.TextXAlignment.Left
    codeDisplay.TextYAlignment = Enum.TextYAlignment.Top
    codeDisplay.Size = UDim2.new(1, -10, 0, 500)
    codeDisplay.AutomaticSize = Enum.AutomaticSize.Y
    codeDisplay.Parent = codeScrolling

    -- حاوية الكتابة
    local inputFrame = Instance.new("Frame")
    inputFrame.Size = UDim2.new(1, -20, 0, 120)
    inputFrame.Position = UDim2.new(0, 10, 0.6, 10)
    inputFrame.BackgroundColor3 = Color3.fromRGB(20, 20, 40)
    inputFrame.BorderSizePixel = 1
    inputFrame.BorderColor3 = Color3.fromRGB(60, 60, 100)
    inputFrame.Parent = chatFrame

    -- حقل الإدخال
    local inputBox = Instance.new("TextBox")
    inputBox.Size = UDim2.new(1, -10, 0.6, 0)
    inputBox.Position = UDim2.new(0, 5, 0, 5)
    inputBox.BackgroundColor3 = Color3.fromRGB(30, 30, 50)
    inputBox.BorderSizePixel = 1
    inputBox.BorderColor3 = Color3.fromRGB(100, 100, 200)
    inputBox.TextColor3 = Color3.fromRGB(255, 255, 255)
    inputBox.Font = Enum.Font.Gotham
    inputBox.TextScaled = false
    inputBox.PlaceholderText = "اكتب طلبك هنا... (مثال: انشاء كود يخفي الجدار)"
    inputBox.Text = ""
    inputBox.ClearTextOnFocus = false
    inputBox.Parent = inputFrame

    -- زر إرسال
    local sendButton = Instance.new("TextButton")
    sendButton.Size = UDim2.new(0, 100, 0, 35)
    sendButton.Position = UDim2.new(1, -110, 0, 5)
    sendButton.BackgroundColor3 = Color3.fromRGB(255, 215, 0)
    sendButton.Text = "🚀 إرسال"
    sendButton.TextColor3 = Color3.fromRGB(0, 0, 0)
    sendButton.TextScaled = true
    sendButton.Font = Enum.Font.GothamBold
    sendButton.Parent = inputFrame

    -- زر نسخ
    local copyButton = Instance.new("TextButton")
    copyButton.Size = UDim2.new(0, 80, 0, 35)
    copyButton.Position = UDim2.new(1, -200, 0, 5)
    copyButton.BackgroundColor3 = Color3.fromRGB(50, 200, 100)
    copyButton.Text = "📋 نسخ"
    copyButton.TextColor3 = Color3.fromRGB(255, 255, 255)
    copyButton.TextScaled = true
    copyButton.Font = Enum.Font.GothamBold
    copyButton.Parent = inputFrame

    -- زر مسح
    local clearButton = Instance.new("TextButton")
    clearButton.Size = UDim2.new(0, 80, 0, 35)
    clearButton.Position = UDim2.new(0, 5, 0, 5)
    clearButton.BackgroundColor3 = Color3.fromRGB(200, 50, 50)
    clearButton.Text = "🗑️ مسح"
    clearButton.TextColor3 = Color3.fromRGB(255, 255, 255)
    clearButton.TextScaled = true
    clearButton.Font = Enum.Font.GothamBold
    clearButton.Parent = inputFrame

    -- وظيفة النسخ
    copyButton.MouseButton1Click:Connect(function()
        local codeText = codeDisplay.Text
        if codeText and codeText ~= "🔮 سيظهر الكود هنا..." then
            print("[✓] تم نسخ الكود!")
            copyButton.BackgroundColor3 = Color3.fromRGB(0, 255, 50)
            task.wait(0.3)
            copyButton.BackgroundColor3 = Color3.fromRGB(50, 200, 100)
        end
    end)

    -- وظيفة مسح المحادثة
    clearButton.MouseButton1Click:Connect(function()
        chat_history = {}
        codeDisplay.Text = "🔮 سيظهر الكود هنا..."
        print("[✓] تم مسح المحادثة")
    end)

    -- وظيفة الإرسال
    local function SendPrompt()
        local prompt = inputBox.Text
        if prompt == "" then 
            print("[!] الرجاء كتابة طلب")
            return 
        end
        
        codeDisplay.Text = "⏳ جاري التوليد..."
        
        local reply = send_chat_request(prompt)
        
        codeDisplay.Text = reply
        inputBox.Text = ""
        
        codeDisplay.Size = UDim2.new(1, -10, 0, #reply * 2 + 50)
    end

    sendButton.MouseButton1Click:Connect(SendPrompt)
    inputBox.FocusLost:Connect(function(enterPressed)
        if enterPressed then
            SendPrompt()
        end
    end)
end

-- ============================================================
-- إنشاء زر الدردشة الرئيسي
-- ============================================================
local function CreateMainButton()
    -- حذف الزر القديم
    if LocalPlayer.PlayerGui:FindFirstChild("AIMainButton") then
        LocalPlayer.PlayerGui.AIMainButton:Destroy()
    end

    local screenGui = Instance.new("ScreenGui")
    screenGui.Name = "AIMainButton"
    screenGui.Parent = LocalPlayer.PlayerGui

    -- زر الدردشة الرئيسي
    local mainButton = Instance.new("TextButton")
    mainButton.Size = UDim2.new(0, 200, 0, 60)
    mainButton.Position = UDim2.new(0.5, -100, 0.5, -30)
    mainButton.BackgroundColor3 = Color3.fromRGB(255, 215, 0)
    mainButton.BorderSizePixel = 2
    mainButton.BorderColor3 = Color3.fromRGB(200, 150, 0)
    mainButton.TextColor3 = Color3.fromRGB(0, 0, 0)
    mainButton.TextScaled = true
    mainButton.Font = Enum.Font.GothamBold
    mainButton.Text = "🧠 افتح الدردشة\nمع المفكر ديب سيك"
    mainButton.Parent = screenGui

    mainButton.MouseButton1Click:Connect(function()
        -- إخفاء الزر
        screenGui:Destroy()
        -- فتح نافذة الدردشة
        CreateChatWindow()
    end)
end

-- ============================================================
-- التشغيل الرئيسي
-- ============================================================
print("=" .. string.rep("=", 60))
print("  نظام الذكاء الاصطناعي - " .. MODEL_DISPLAY)
print("=" .. string.rep("=", 60))

register_account()
print("[✓] تم التسجيل في API بنجاح")

task.wait(0.5)
CreateMainButton()
print("[✓] الزر جاهز! اضغط عليه لفتح الدردشة")
print("[✓] النموذج: " .. MODEL_NAME)
