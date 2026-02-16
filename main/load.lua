local Luna = loadstring(game:HttpGet("https://raw.githubusercontent.com/Nebula-Softworks/Luna-Interface-Suite/refs/heads/main/source.lua", true))()

local Window = Luna:CreateWindow({
    Name = "VanGuard Hub'a Hoş Geldiniz!",
    LogoID = "137632298934846",
    LoadingEnabled = true,
    LoadingTitle = "VanGuard Hub Yükleniyor...",
    LoadingSubtitle = "by VanGuard Hub Developer Team",
    ConfigSettings = {
        RootFolder = nil,
        ConfigFolder = "Big Hub"
    },
    KeySystem = false,
    KeySettings = {
        Title = "Luna Örnek Anahtar",
        Subtitle = "Anahtar Sistemi",
        Note = "En iyi anahtar sistemi! HWID tabanlı sistemler (Pelican, Luarmor vb.) kullanın, basit string çok kolay aşılır.",
        SaveInRoot = false,
        SaveKey = true,
        Key = {"Example Key"},
        SecondAction = {
            Enabled = true,
            Type = "Link",
            Parameter = ""
        }
    }
})

-- Ana sekme
local Tab = Window:CreateTab({
    Name = "Ana Sekme",
    Icon = "view_in_ar",
    ImageSource = "Material",
    ShowTitle = true
})

Tab:CreateParagraph({
    Title = "Bilgi",
    Text = "Hoş geldin! Bu hub şu anda geliştirme ve bakım aşamasında.\nYeni özellikler yakında Discord'dan duyurulacak."
})

Tab:CreateButton({
    Name = "Test Butonu",
    Description = "Bu buton bir örnek.",
    Callback = function()
        -- Buraya istediğin kodu yazabilirsin
    end
})

Tab:CreateColorPicker({
    Name = "Renk Seçici",
    Color = Color3.fromRGB(86, 171, 128),
    Flag = "RenkSecici1",
    Callback = function(Value)
        -- Renk değiştiğinde yapılacak işlem
    end
}, "RenkSecici1")

Tab:CreateSlider({
    Name = "Kaydırıcı",
    Range = {0, 200},
    Increment = 5,
    CurrentValue = 100,
    Callback = function(Value)
        -- Kaydırıcı değiştiğinde yapılacak işlem
    end
}, "Kaydirici")

Tab:CreateDropdown({
    Name = "Açılır Liste",
    Description = "Seçeneklerden birini seç.",
    Options = {"Seçenek 1", "Seçenek 2", "Seçenek 3"},
    CurrentOption = {"Seçenek 1"},
    MultipleOptions = false,
    Callback = function(Options)
        -- Seçilen seçenek değiştiğinde yapılacak işlem
    end
}, "AcılırListe")

Tab:CreateToggle({
    Name = "Aç/Kapa Özelliği",
    Description = "Açık/Kapalı durumunu değiştir.",
    CurrentValue = false,
    Callback = function(Value)
        -- Toggle değiştiğinde yapılacak işlem
    end
}, "ToggleOzellik")

Tab:CreateBind({
    Name = "Kısayol Atama",
    Description = "Bir tuş ata.",
    CurrentBind = "Q",
    HoldToInteract = false,
    Callback = function(BindState)
        -- Kısayol basıldığında yapılacak işlem
    end,
    OnChangedCallback = function(Bind)
        -- Kısayol değiştiğinde yapılacak işlem
    end,
}, "Kısayol")

Tab:CreateLabel({
    Text = "MASSAKA7777 Ve Vanguardim Ana Menüyü Yaparken Burayada Bunu Ekleyelim Dedi..",
    Style = 2  -- kırmızı uyarı stili
})

-- Aimbot Sekmesi (Bakımda)
local AimbotTab = Window:CreateTab({
    Name = "Aimbot",
    Icon = "center_focus_strong",
    ImageSource = "Material",
    ShowTitle = true
})

AimbotTab:CreateParagraph({
    Title = "Bu Bölüm Bakım Aşamasındadır",
    Text = "Aimbot özelliği şu anda bakım aşamasındadır.\n\nAçılacağı tarih ve tüm güncellemeler Discord sunucumuzdan duyurulacaktır.\n\nKatılmayı unutma, en hızlı bilgiyi ve yeni özellikleri buradan alırsın!"
})

AimbotTab:CreateLabel({
    Text = "Discord'a katıl ve gelişmeleri kaçırma!",
    Style = 1  -- yeşil bilgi stili
})

AimbotTab:CreateButton({
    Name = "Discord Sunucusuna Katıl",
    Description = "Tıkla → davet linki panoya kopyalanır",
    Callback = function()
        local discordLink = "https://discord.gg/xxxxxxxxxx" -- ← KENDİ DAVET LİNKİNİ BURAYA YAZ
        
        setclipboard(discordLink)
        
        game:GetService("StarterGui"):SetCore("SendNotification", {
            Title = "Başarılı!",
            Text = "Discord davet linki panoya kopyalandı.\nTarayıcına yapıştırıp katılabilirsin.",
            Duration = 8
        })
    end
})

-- Menü Aç/Kapa Desteği (Ctrl tuşu ile PC, buton ile mobil)
local UserInputService = game:GetService("UserInputService")
local StarterGui = game:GetService("StarterGui")

-- Luna'nın kendi menü aç/kapa tuşunu Ctrl yap
Window.Bind = Enum.KeyCode.LeftControl

StarterGui:SetCore("SendNotification", {
    Title = "Kontrol Bilgisi",
    Text = "Menüyü açıp kapatmak için Ctrl tuşuna basabilirsin.\n(Mobil cihazdaysan sağ üstte buton görünecek)",
    Duration = 7
})

-- Mobil cihaz için sağ üstte toggle butonu
if UserInputService.TouchEnabled then
    local MobileGui = Instance.new("ScreenGui")
    MobileGui.Name = "MobileMenuToggle"
    MobileGui.ResetOnSpawn = false
    MobileGui.Parent = game.CoreGui

    local ToggleBtn = Instance.new("TextButton")
    ToggleBtn.Size = UDim2.new(0, 150, 0, 60)
    ToggleBtn.Position = UDim2.new(1, -170, 0, 30)
    ToggleBtn.BackgroundColor3 = Color3.fromRGB(0, 170, 255)
    ToggleBtn.TextColor3 = Color3.new(1, 1, 1)
    ToggleBtn.Font = Enum.Font.SourceSansBold
    ToggleBtn.TextSize = 20
    ToggleBtn.Text = "Menü Aç/Kapa"
    ToggleBtn.BackgroundTransparency = 0.2
    ToggleBtn.BorderSizePixel = 0
    ToggleBtn.Parent = MobileGui

    local isVisible = true

    ToggleBtn.MouseButton1Click:Connect(function()
        isVisible = not isVisible
        
        -- Luna'nın UI'sini bulup Enabled ile toggle et
        for _, child in ipairs(game.CoreGui:GetChildren()) do
            if child:IsA("ScreenGui") and child.Name:lower():find("luna") then
                child.Enabled = isVisible
            end
        end
        
        ToggleBtn.Text = isVisible and "Menü Kapat" or "Menü Aç"
        
        StarterGui:SetCore("SendNotification", {
            Title = "Mobil Menü",
            Text = isVisible and "Menü açıldı" or "Menü kapatıldı",
            Duration = 3
        })
    end)
end
