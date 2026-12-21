local cloneRef = cloneref or function(...)
  return ...
end

local deleteFolder = delfolder or deletefolder
local deleteFile = delfile or deletefile
local makeFolder = makefolder
local writeFile = writefile
local readFile = readfile

local Services = setmetatable({}, {
  __index = function(cache, serviceName)
    rawset(cache, serviceName, cloneRef(game:GetService(serviceName)))
    return rawget(cache, serviceName)
  end,
})

local MarketplaceService = Services.MarketplaceService
local UserInputService = Services.UserInputService
local TweenService = Services.TweenService
local HttpService = Services.HttpService
local RunService = Services.RunService
local Players = Services.Players

local Heartbeat = RunService.Heartbeat

local LocalPlayer = Players.LocalPlayer
local Mouse = LocalPlayer:GetMouse()

local GuiParent = (gethui or function()
  return Services.CoreGui
end)()

local Themes = {
  Darker = {
    Colors = {
      Background = ColorSequence.new({
        ColorSequenceKeypoint.new(0.00, Color3.fromRGB(25, 25, 25)),
        ColorSequenceKeypoint.new(0.50, Color3.fromRGB(32.5, 32.5, 32.5)),
        ColorSequenceKeypoint.new(1.00, Color3.fromRGB(25, 25, 25)),
      }),
      Primary = Color3.fromRGB(88, 101, 242),
      OnPrimary = Color3.fromRGB(61, 67, 135),
      ScrollBar = Color3.fromRGB(1, 76, 105),
      Stroke = Color3.fromRGB(45, 45, 45),

      Error = Color3.fromRGB(255, 102, 102),
      Icons = Color3.fromRGB(232, 233, 235),

      JoinButton = Color3.fromRGB(37, 128, 69),
      Link = Color3.fromRGB(40, 150, 255),

      Dialog = {
        Background = Color3.fromRGB(28, 28, 28),
      },
      Buttons = {
        Holding = Color3.fromRGB(34, 34, 34),
        Default = Color3.fromRGB(28, 28, 30),
      },
      Border = {
        Holding = Color3.fromRGB(60, 60, 60),
        Default = Color3.fromRGB(38, 38, 38),
      },
      Text = {
        Default = Color3.fromRGB(255, 255, 255),
        Dark = Color3.fromRGB(200, 200, 200),
        Darker = Color3.fromRGB(175, 175, 175),
      },
      Slider = {
        SliderBar = Color3.fromRGB(1, 76, 105),
        SliderNumber = Color3.fromRGB(232, 233, 235),
      },
      Dropdown = {
        Holder = Color3.fromRGB(30, 30, 30),
      },
    },
    Icons = {
      Error = "rbxassetid://10709752996",
      Button = "rbxassetid://10709791437",
      Close = "rbxassetid://10747384394",
      TextBox = "rbxassetid://15637081879",
      Search = "rbxassetid://10734943674",
      Keybind = "rbxassetid://10734982144",
      Dropdown = {
        Open = "rbxassetid://10709791523",
        Close = "rbxassetid://10709790948",
      },
    },
    Font = {
      Normal = Enum.Font.BuilderSans,
      Medium = Enum.Font.BuilderSansMedium,
      Bold = Enum.Font.BuilderSansBold,
      ExtraBold = Enum.Font.BuilderSansExtraBold,
      SliderValue = Enum.Font.FredokaOne,
    },
    BackgroundTransparency = 0.03,
  },
}

for themeName, theme in Themes do
  theme.Name = themeName
  table.freeze(theme)
end

local Library = {
  Information = {
    Version = "v2.0.1",
    GitHubOwner = "tlredz",
  },
  Default = {
    Theme = "Darker",
    UISize = UDim2.fromOffset(550, 380),
    TabSize = 160,
  },

  Themes = Themes,

  Connections = {},
  Options = {},
  Tabs = {},
}

Library.Info = Library.Information
Library.Save = Library.Default

local ViewportSize = workspace.CurrentCamera.ViewportSize
local connect = function(signal, callback, connectMethod)
  table.insert(Library.Connections, signal[connectMethod or "Connect"](signal, callback))
end

local ThemeTracker = {}
ThemeTracker.__index = ThemeTracker
local resolvePath = function(root, path)
  for key in path:gmatch("[^%.]+") do
    root = root[key]
  end

  return root
end
local setThemedProperty = function(object, property, themePath, theme)
  if not theme then
    theme = Library.CurrentTheme
  end

  object[property] =
    resolvePath(theme, if type(themePath) == "function" then themePath() else themePath)
end
local applyTheme = function(theme, object, properties)
  for property, themePath in properties do
    setThemedProperty(object, property, themePath, theme)
  end
end
local saveFile = function(path, content)
  if makeFolder then
    local pathParts = path:split("/")
    pathParts[#pathParts] = nil

    local folderPath = table.concat(pathParts, "/")

    if folderPath ~= "" and (isfolder == nil or not isfolder(folderPath)) then
      makeFolder(folderPath)
    end
  end

  writeFile(path, content)
end

local isDragging = false

local Constants = {
  MAX_SCALE = 1.6,
  MIN_SCALE = 0.6,

  TEXTBOX = {
    PLACEHOLDER_TEXT = "Input",
  },
}

function ThemeTracker:add(object, properties)
  self.Descendants[properties] = object

  if self.IS_RENDERING then
    applyTheme(Library.CurrentTheme, object, properties)
  end
end

function ThemeTracker:update()
  if self.IS_RENDERING and not self.UPDATED_OBJECTS then
    local theme = Library.CurrentTheme
    self.UPDATED_OBJECTS = true

    for properties, object in self.Descendants do
      local valueType = typeof(object)
      if valueType == "table" then
        object:update()
        continue
      end

      applyTheme(theme, object, properties)
    end
  end
end

function ThemeTracker:destroy()
  local index = self.Parent and table.find(self.Parent.Descendants)

  if index then
    table.remove(self.Parent.Descendants, index)
  end

  table.clear(self.Descendants)
  setmetatable(self, nil)
end

function ThemeTracker:changeRendering(isRendering)
  if self.IS_RENDERING ~= isRendering then
    self.IS_RENDERING = isRendering
    self.UPDATED_OBJECTS = false
  end
end

function ThemeTracker:new()
  local child = setmetatable({
    IS_RENDERING = true,
    UPDATED_OBJECTS = false,
    Descendants = {},
    Parent = self.Descendants ~= nil and self or nil,
  }, ThemeTracker)

  if self.Descendants then
    table.insert(self.Descendants, child)
  end

  return child
end

local rootTracker = ThemeTracker:new()

local Utils, createInstance = {}
do
  local Templates = {}

  local ElementFactory = {}
  do
    ElementFactory.ElementsTable = {
      Corner = function(radius)
        return createInstance("UICorner", {
          CornerRadius = radius or UDim.new(0, 8),
        })
      end,
      Stroke = function(color, thickness)
        return createInstance("UIStroke", {
          Color = color or Color3.fromRGB(60, 60, 60),
          Thickness = thickness or 1,
        })
      end,
      Image = function(image)
        return createInstance("ImageLabel", {
          Image = image or "",
          BackgroundTransparency = 1,
          Size = UDim2.fromScale(1, 1),
        })
      end,
      Button = function()
        return createInstance("TextButton", {
          Text = "",
          Size = UDim2.fromScale(1, 1),
          AutoButtonColor = false,
        })
      end,
      Padding = function(left, right, top, bottom)
        return createInstance("UIPadding", {
          PaddingLeft = left or UDim.new(0, 10),
          PaddingRight = right or UDim.new(0, 10),
          PaddingTop = top or UDim.new(0, 10),
          PaddingBottom = bottom or UDim.new(0, 10),
        })
      end,
      ListLayout = function(padding)
        return createInstance("UIListLayout", {
          Padding = padding or UDim.new(0, 5),
        })
      end,
      Text = function(text)
        return createInstance("TextLabel", {
          BackgroundTransparency = 1,
          Text = text or "",
        })
      end,
      Gradient = function(colorSequence)
        return createInstance("UIGradient", {
          Color = colorSequence,
        })
      end,
    }

    function ElementFactory:Create(parent, elementName, ...)
      local factory = self.ElementsTable[elementName]

      if factory then
        local element = factory(...)
        element.Parent = parent
        return element
      end
    end
  end

  local PropertyHandlers = {}

  function PropertyHandlers:Childs(children)
    for index = 1, #children do
      children[index].Parent = self
    end
  end

  function PropertyHandlers:Elements(elements)
    for elementName, value in pairs(elements) do
      if type(value) == "table" then
        Utils.SetProperties(ElementFactory:Create(self, elementName), value)
      else
        ElementFactory:Create(self, elementName, value)
      end
    end
  end

  function PropertyHandlers:ThemeTag(themeData)
    local objects = themeData.OBJECTS
    themeData.OBJECTS = nil
    return (objects or rootTracker):add(self, themeData)
  end

  function Utils:SetProperties(properties)
    for key, value in pairs(properties) do
      if PropertyHandlers[key] then
        PropertyHandlers[key](self, value)
      else
        self[key] = value
      end
    end
  end

  function Utils:SetValues(...)
    local target = self

    for index, value in { ... } do
      local valueType = typeof(value)

      if valueType == "table" then
        Utils.SetProperties(target, value)
      else
        target[if valueType == "string" then "Name" else "Parent"] = value
      end
    end

    return target
  end

  local draggedObject

  function Utils:Draggable(uiScale, smoothness, positionTransform)
    local _unused1, dragStart, startPosition, _unused2
    local lerpAlpha = smoothness or 0.28
    local lastInputTime = 0
    local stopDragging
    local updateDrag = function(input)
      local delta = input.Position - dragStart
      local newPosition
      lastInputTime = tick()

      if positionTransform then
        newPosition = positionTransform(
          startPosition.X.Scale,
          startPosition.X.Offset + delta.X / uiScale.Scale,
          startPosition.Y.Scale,
          startPosition.Y.Offset + delta.Y / uiScale.Scale
        )
      else
        newPosition = UDim2.new(
          startPosition.X.Scale,
          startPosition.X.Offset + delta.X / uiScale.Scale,
          startPosition.Y.Scale,
          startPosition.Y.Offset + delta.Y / uiScale.Scale
        )
      end
      self.Position = self.Position:Lerp(newPosition, lerpAlpha)
    end
    local watchDragTimeout = function()
      while draggedObject == self do
        if (tick() - lastInputTime) >= 1 then
          stopDragging()
          break
        end
        task.wait()
      end
    end

    local pressInputTypes = {
      [Enum.UserInputType.MouseButton1] = true,
      [Enum.UserInputType.Touch] = true,
    }

    local moveInputTypes = {
      [Enum.UserInputType.MouseMovement] = true,
      [Enum.UserInputType.Touch] = true,
    }

    connect(self.InputBegan, function(input)
      if isDragging == false and draggedObject == nil and pressInputTypes[input.UserInputType] then
        dragStart = input.Position
        startPosition = self.Position
        draggedObject = self
        lastInputTime = tick()
        isDragging = true

        local changedConnection

        function stopDragging()
          isDragging = false
          draggedObject = nil
          changedConnection:Disconnect()
        end

        task.spawn(watchDragTimeout)

        changedConnection = input.Changed:Connect(function()
          if input.UserInputState == Enum.UserInputState.End then
            stopDragging()
          end
        end)
      end
    end)

    connect(UserInputService.InputChanged, function(input)
      if draggedObject == self and moveInputTypes[input.UserInputType] then
        updateDrag(input)
      end
    end)
  end

  function Utils:CreateNewTemplate(properties)
    return Utils.CloneObject(Templates[self], properties)
  end

  function Utils.new(className, ...)
    return Utils.SetValues(Instance.new(className), ...)
  end

  createInstance = Utils.new
end
local normalizeCallback = function(callback)
  if callback == nil then
    return {}
  end

  if type(callback) ~= "function" and type(callback) ~= "table" then
    error(`Failed to get Callback: 'function', or 'table' expected, got {typeof(callback)}`, 2)
  end

  if type(callback) ~= "function" then
    local targetTable = callback[1]
    local key = callback[2]

    callback = function(value)
      targetTable[key] = value
    end
  end

  return table.pack(callback)
end
local fireCallbacks = function(callbacks, ...)
  for index = 1, #callbacks do
    task.spawn(callbacks[index], ...)
  end
end

local GuiName = "redz-library-v5"
local ScreenGui = GuiParent:FindFirstChild(GuiName)

if not ScreenGui then
  ScreenGui = createInstance("ScreenGui", GuiName, GuiParent, {
    IgnoreGuiInset = true,
  })
end
local createTween = function(object, property, goal, duration, ...)
  local tweenInfo = TweenInfo.new(duration, EasingStyle or Enum.EasingStyle.Quint, ...)

  return TweenService:Create(object, tweenInfo, {
    [property] = goal,
  })
end
local toSet = function(list)
  local set = {}
  for index = 1, #list do
    rawset(set, list[index], true)
  end
  return set
end

local IgnoredCharacters = toSet(string.split("\n\t,_:;()[]#&=!. \"'*^<>$"))
local normalizeSearchText = function(text)
  return string.gsub(text:lower(), ".", function(character)
    return IgnoredCharacters[character] and "" or character
  end)
end
local formatNumberWithCommas = function(number)
  local digits, result, count = tostring(number), "", 0

  for index = #digits, 1, -1 do
    result = digits:sub(index, index) .. result
    count += 1

    if index > 1 and count % 3 == 0 then
      result = "," .. result
    end
  end

  return result
end
local isAssetId = function(value)
  local prefix = "rbxassetid://"
  return value:sub(1, #prefix) == prefix
end
local scaleByViewport = function(value)
  return (ViewportSize.Y / 450) * value
end
local formatTime = function(seconds)
  local minutes = math.floor(seconds / 60)
  local hours = math.floor(seconds / 60 / 60)
  seconds = math.floor((seconds - (minutes * 60)) * 10) / 10
  minutes = minutes - (hours * 60)

  if hours > 0 then
    return `{hours}h {minutes}m {math.floor(seconds)}s`
  elseif minutes > 0 then
    return `{minutes}m {math.floor(seconds)}s`
  else
    return tostring(seconds)
  end
end

local Classes = {}
do
  local tabs = {}
  local tabElements = {}
  local tabControllers = {}
  local tabThemes = {}

  local notificationHolder
  local dropdownPopup
  local dropdownsContainer
  local activeDialog
  local hoveredButton
  local dialogOverlay
  local windowFrame
  local selectedTab
  local uiScaleObject
  local flags

  local defaultNotifyIcon = ""

  local Window = { SelectedTab = 1, Minimized = false }
  Window.__index = Window

  local Tab = {}
  Tab.__index = Tab

  local BaseElement = {}
  BaseElement.__index = BaseElement

  local Minimizer = {}
  Minimizer.__index = Minimizer

  local ElementClasses = {}
  do
    local createElementClass = function()
      local class = {}
      class.__index = function(_, key)
        return class[key] or rawget(BaseElement, key)
      end

      return class
    end

    local TextBoxClass = createElementClass()
    ElementClasses.TextBox = TextBoxClass

    local ToggleClass = createElementClass()
    ElementClasses.Toggle = ToggleClass

    local SliderClass = createElementClass()
    ElementClasses.Slider = SliderClass

    local DropdownClass = createElementClass()
    ElementClasses.Dropdown = DropdownClass

    local KeybindClass = createElementClass()
    ElementClasses.Keybind = KeybindClass

    local DialogClass = createElementClass()
    ElementClasses.Dialog = DialogClass
    local finishClosingDialog = function()
      activeDialog.Closed = true
      activeDialog.Closing = false
      setmetatable(activeDialog, nil)

      activeDialog = nil
      dialogOverlay.Parent = nil
    end
    local closeActiveDialog = function()
      if activeDialog ~= nil then
        activeDialog:Close()
      end
    end

    function DialogClass:NewOption(optionData)
      local title = optionData[1] or optionData.Name or optionData.Title
      local callbacks = normalizeCallback(optionData[2] or optionData.Callback)

      table.insert(callbacks, closeActiveDialog)

      assert(
        type(title) == "string",
        `"Dialog.NewOption.Name". 'string' expected, got {typeof(title)}`
      )

      local button = createInstance("TextButton", {
        AutoButtonColor = false,
        Size = UDim2.fromScale(0.2, 1),
        BackgroundTransparency = 1,
        TextSize = 10,
        Text = title,
        Elements = {
          Corner = UDim.new(1, 0),
        },
        ThemeTag = {
          BackgroundColor3 = "Colors.Buttons.Default",
          TextColor3 = "Colors.Text.Dark",
          Font = "Font.Normal",
        },
      })

      local hoverTween = createTween(button, "BackgroundTransparency", 0, 0.3)
      local leaveTween = createTween(button, "BackgroundTransparency", 1, 0.3)

      connect(button.MouseLeave, function()
        leaveTween:Play()
      end)
      connect(button.MouseEnter, function()
        hoverTween:Play()
      end)
      connect(button.Activated, function()
        fireCallbacks(callbacks)
      end)

      button.Parent = dialogOverlay.Template.Options
    end

    function DialogClass:Close(waitForClose)
      if self.Closed or self.Closing or activeDialog ~= self then
        return nil
      end

      self.Closing = true

      local sizeTween = createTween(self.TEMPLATE, "Size", self.NEW_SIZE, 0.1)
      sizeTween:Play()

      if waitForClose then
        sizeTween.Completed:Wait()
        finishClosingDialog()
      else
        connect(sizeTween.Completed, finishClosingDialog)
      end
    end

    function DialogClass.new(contentLabel, titleLabel)
      return setmetatable({
        TITLE_LABEL = contentLabel,
        DESCRIPTION_LABEL = contentLabel,
        Content = contentLabel.Text,
        Title = titleLabel.Text,

        Closed = false,
        Closing = false,
        Kind = "Dialog",
      }, DialogClass)
    end

    function DropdownClass:SetEnabled(options)
      assert(
        type(options) == "table",
        `"Dropdown.SetEnabled[param 1]". 'table' expected, got {typeof(options)}`
      )

      self.SET_ENABLED_OPTIONS(options)
    end

    function DropdownClass:Clear()
      self.CLEAR_DROPDOWN()
    end

    function DropdownClass:NewOptions(...)
      self:Clear()
      self:Add(...)
    end

    function DropdownClass:GetOptionsCount()
      return #self.DROPDOWN_OPTIONS
    end

    function DropdownClass:Remove(...)
      local options = { ... }
      assert(#options > 0, "'Dropdown.Remove' requires one or more options.")

      for index, option in options do
        self.REMOVE_DROPDOWN_OPTION(option)
      end
    end

    function DropdownClass:Add(...)
      local options = { ... }
      assert(#options > 0, "'Dropdown.Add' requires one or more options.")

      for index, option in options do
        self.ADD_DROPDOWN_OPTION(option)
      end
    end

    function DropdownClass.new(parent, element, titleLabel, descriptionLabel, callbacks)
      return setmetatable({
        CALLBACKS = callbacks,

        DESTROY_ELEMENT = element,
        VISIBLE_ELEMENT = element,

        TITLE_LABEL = titleLabel,
        DESCRIPTION_LABEL = descriptionLabel,
        Description = descriptionLabel.Text,
        Title = titleLabel.Text,

        Parent = parent,
        Kind = "Dropdown",
      }, DropdownClass)
    end

    function SliderClass:SetValue(value)
      assert(type(value) == "number", `"Slider.SetValue". 'number' expected, got {typeof(value)}`)

      if self.Value ~= value then
        self.WHEN_VALUE_CHANGED(value)
      end
    end

    function SliderClass.new(parent, element, titleLabel, descriptionLabel, callbacks)
      return setmetatable({
        CALLBACKS = callbacks,

        DESTROY_ELEMENT = element,
        VISIBLE_ELEMENT = element,

        TITLE_LABEL = titleLabel,
        DESCRIPTION_LABEL = descriptionLabel,
        Description = descriptionLabel.Text,
        Title = titleLabel.Text,

        Parent = parent,
        Kind = "Slider",
      }, SliderClass)
    end

    function ToggleClass:SetValue(value)
      assert(type(value) == "boolean", `"Toggle.SetValue". 'boolean' expected, got {typeof(value)}`)

      if self.Value ~= value then
        self.Value = value
        self.WHEN_VALUE_CHANGED(value)
      end
    end

    function ToggleClass.new(
      parent,
      element,
      titleLabel,
      descriptionLabel,
      onValueChanged,
      callbacks
    )
      return setmetatable({
        CALLBACKS = callbacks,
        WHEN_VALUE_CHANGED = onValueChanged,

        DESTROY_ELEMENT = element,
        VISIBLE_ELEMENT = element,

        TITLE_LABEL = titleLabel,
        DESCRIPTION_LABEL = descriptionLabel,
        Description = descriptionLabel.Text,
        Title = titleLabel.Text,

        Parent = parent,
        Kind = "Toggle",
      }, ToggleClass)
    end

    function TextBoxClass:SetText(text)
      assert(type(text) == "string", `"TextBox.SetText". 'string' expected, got {typeof(text)}`)

      self.TEXTBOX.Text = text
      return self
    end

    function TextBoxClass:SetPlaceholder(placeholder)
      assert(
        type(placeholder) == "string",
        `"TextBox.SetPlaceholder". 'string' expected, got {typeof(placeholder)}`
      )

      self.TEXTBOX.PlaceholderText = placeholder
      return self
    end

    function TextBoxClass:CaptureFocus()
      self.TEXTBOX:CaptureFocus()
      return self
    end

    function TextBoxClass:Clear()
      self.TEXTBOX.Text = ""
      return self
    end

    function TextBoxClass:SetTextFilter(textFilter)
      if textFilter ~= nil then
        assert(
          type(textFilter) == "function",
          `"TextBox.SetTextFilter[param 1]". 'function', or 'nil' expected, got {typeof(textFilter)}`
        )
      end

      self.TEXTBOX_TEXT_FILTER = textFilter
      return self
    end

    function TextBoxClass.new(parent, titleLabel, descriptionLabel, element, textBox, callbacks)
      return setmetatable({
        Title = titleLabel.Text,
        Description = descriptionLabel.Text,
        DESCRIPTION_LABEL = descriptionLabel,
        TITLE_LABEL = titleLabel,

        CALLBACKS = callbacks,
        DESTROY_ELEMENT = element,
        VISIBLE_ELEMENT = element,

        TEXTBOX = textBox,
        BUTTON = element,

        Parent = parent,
        Kind = "TextBox",
      }, TextBoxClass)
    end

    TextBoxClass.Set = TextBoxClass.SetText
    ToggleClass.Set = ToggleClass.SetValue
    SliderClass.Set = SliderClass.SetValue
  end
  local createTabButton = function(unusedArg, tabData, parent)
    local button = createInstance("TextButton", "Button", parent, {
      Size = UDim2.new(1, 0, 0, 24),
      AutoButtonColor = false,
      Text = "",
      Elements = {
        Corner = UDim.new(0, 6),
      },
      ThemeTag = {
        BackgroundColor3 = "Colors.Buttons.Default",
      },
      Childs = {
        createInstance("TextLabel", "Title", {
          BackgroundTransparency = 1,
          Font = Enum.Font.GothamMedium,
          Text = tabData.Title,
          TextSize = 10,
          TextXAlignment = Enum.TextXAlignment.Left,
          TextTransparency = (FirstTab and 0.3) or 0,
          TextTruncate = Enum.TextTruncate.AtEnd,
          ThemeTag = {
            TextColor3 = "Colors.Text.Default",
          },
        }),
      },
    })

    local indicator = createInstance("Frame", button, {
      Position = UDim2.new(0, 1, 0.5, 0),
      AnchorPoint = Vector2.new(0, 0.5),
      Size = UDim2.fromOffset(4, 4),
      BackgroundTransparency = 1,
      ThemeTag = {
        BackgroundColor3 = "Colors.Primary",
      },
      Elements = {
        Corner = UDim.new(0.5, 0),
      },
    })

    local container = createInstance("ScrollingFrame", "Container", {
      Size = UDim2.new(1, 0, 1, 0),
      Position = UDim2.new(0, 0, 1),
      AnchorPoint = Vector2.new(0, 1),
      ScrollBarThickness = 1.5,
      BackgroundTransparency = 1,
      ScrollBarImageTransparency = 0.2,
      AutomaticCanvasSize = Enum.AutomaticSize.Y,
      ScrollingDirection = Enum.ScrollingDirection.Y,
      BorderSizePixel = 0,
      CanvasSize = UDim2.new(),
      ThemeTag = {
        ScrollBarImageColor3 = "Colors.ScrollBar",
      },
      Elements = {
        Padding = {
          PaddingLeft = UDim.new(0, 10),
          PaddingRight = UDim.new(0, 10),
          PaddingTop = UDim.new(0, 10),
          PaddingBottom = UDim.new(0, 10),
        },
        ListLayout = {
          Padding = UDim.new(0, 5),
        },
      },
    })

    local icon = createInstance("ImageLabel", button, {
      Position = UDim2.new(0, 8, 0.5),
      Size = UDim2.new(0, 13, 0, 13),
      AnchorPoint = Vector2.new(0, 0.5),
      BackgroundTransparency = 1,
      ImageTransparency = 0.3,
      Image = tabData.Icon or "",
    })
    local updateIconVisibility = function()
      local hasIcon = string.sub(icon.Image, 1, 13) == "rbxassetid://"
      local title = button.Title
      icon.Visible = hasIcon
      title.Size = UDim2.new(1, hasIcon and -25 or -15, 1)
      title.Position = UDim2.fromOffset(hasIcon and 25 or 15)
    end

    connect(icon:GetPropertyChangedSignal("Image"), updateIconVisibility)
    updateIconVisibility()

    return button, container, indicator, icon
  end
  local createElementButton = function(tab, titleText, descriptionText, holderSize)
    local titleLabel = createInstance("TextLabel", {
      TextXAlignment = Enum.TextXAlignment.Left,
      TextTruncate = Enum.TextTruncate.AtEnd,
      AutomaticSize = Enum.AutomaticSize.Y,
      Size = UDim2.new(1, -20),
      Position = UDim2.fromScale(0, 0.5),
      AnchorPoint = Vector2.new(0, 0.5),
      BackgroundTransparency = 1,
      TextSize = 11,
      ThemeTag = {
        OBJECTS = rootTracker,
        TextColor3 = "Colors.Text.Default",
        Font = "Font.Medium",
      },
    })

    local tabThemeObjects = tabThemes[tab]
    local tabContainer = tabElements[tab].Container

    local descriptionLabel = createInstance("TextLabel", {
      TextXAlignment = Enum.TextXAlignment.Left,
      AutomaticSize = Enum.AutomaticSize.Y,
      Size = UDim2.new(1, -20),
      Position = UDim2.new(0, 12, 0, 15),
      BackgroundTransparency = 1,
      TextWrapped = true,
      TextSize = 8,
      RichText = true,
      ThemeTag = {
        OBJECTS = tabThemeObjects,
        TextColor3 = "Colors.Text.Dark",
        Font = "Font.Normal",
      },
    })

    local buttonTheme = {
      OBJECTS = tabThemeObjects,
      BackgroundColor3 = "Colors.Buttons.Default",
    }

    local elementButton = createInstance("TextButton", "Option", {
      AutomaticSize = Enum.AutomaticSize.Y,
      Size = UDim2.new(1, 0, 0, 25),
      AutoButtonColor = false,
      Text = "",
      ThemeTag = buttonTheme,
      Elements = {
        Corner = UDim.new(0, 6),
      },
      Childs = {
        createInstance("Frame", "Holder", {
          AutomaticSize = Enum.AutomaticSize.Y,
          BackgroundTransparency = 1,
          Size = holderSize,
          Elements = {
            ListLayout = {
              SortOrder = Enum.SortOrder.LayoutOrder,
              VerticalAlignment = Enum.VerticalAlignment.Center,
              Padding = UDim.new(0, 2),
            },
            Padding = {
              PaddingBottom = UDim.new(0, 5),
              PaddingTop = UDim.new(0, 5),
            },
          },
          Childs = { titleLabel, descriptionLabel },
        }),
      },
    })

    local holder = elementButton.Holder
    local setButtonColor = function(colorPath, isHovering)
      if isHovering then
        if hoveredButton then
          local defaultColor = resolvePath(Library.CurrentTheme, "Colors.Buttons.Default")
          hoveredButton.Theme.BackgroundColor3 = "Colors.Buttons.Default"
          createTween(hoveredButton.Button, "BackgroundColor3", defaultColor, 0.2):Play()
        end

        hoveredButton = {
          Button = elementButton,
          Theme = buttonTheme,
        }
      end

      buttonTheme.BackgroundColor3 = colorPath
      createTween(
        elementButton,
        "BackgroundColor3",
        resolvePath(Library.CurrentTheme, colorPath),
        0.2
      ):Play()
    end

    connect(elementButton.MouseLeave, function()
      setButtonColor("Colors.Buttons.Default", false)
    end)
    connect(elementButton.MouseEnter, function()
      setButtonColor("Colors.Buttons.Holding", true)
    end)

    connect(descriptionLabel:GetPropertyChangedSignal("Text"), function()
      local hasText = #descriptionLabel.Text > 0

      if descriptionLabel.Visible ~= hasText then
        local anchorY = hasText and 0 or 0.5
        descriptionLabel.Visible = hasText
        holder.Position = UDim2.fromScale(0, anchorY)
        holder.AnchorPoint = Vector2.new(0, anchorY)
      end
    end)

    titleLabel.Text = titleText
    descriptionLabel.Text = descriptionText or ""

    elementButton.Parent = tabContainer

    return elementButton, titleLabel, descriptionLabel
  end
  local parseTitleAndDescription = function(elementName, config)
    if type(config) ~= "table" then
      error(`"Tab.Add{elementName}[Configs]". 'table' expected, got {typeof(config)}`, 2)
    end

    local title = config[1] or config.Name or config.Title
    local description = config.Desc or config.Description

    assert(
      type(title) == "string",
      `"Tab.Add{elementName}.Title". 'string' expected, got {typeof(title)}`
    )

    if description ~= nil and type(description) ~= "string" then
      error(
        `"Tab.Add{elementName}.Description". 'string', or 'nil' expected, got {typeof(description)}`,
        2
      )
    end

    return title, description or ""
  end
  local parseFlag = function(elementName, flag)
    if flag ~= nil and type(flag) ~= "string" then
      error(`"Tab.Add{elementName}.Flag". 'nil', or 'string' expected, got {typeof(flag)}`)
    end

    return flag
  end
  local createDropdownPopup = function()
    local menuWidth = 160

    local menuStyle = {
      Corner = UDim.new(0, 6),
      Stroke = {
        ThemeTag = {
          Color = "Colors.Stroke",
        },
      },
      Gradient = {
        Rotation = 45,
        ThemeTag = {
          Color = "Colors.Background",
        },
      },
    }

    local overlayButton = createInstance("TextButton", OutBox, {
      Size = UDim2.fromScale(1, 1),
      BackgroundTransparency = 1,
      Active = true,
      Text = "",
    })

    local menuFrame = createInstance("Frame", "Dropdown", overlayButton, {
      Size = UDim2.fromOffset(menuWidth, 100),
      Position = UDim2.fromOffset(50, 50),
      Elements = menuStyle,
      Active = true,
      ThemeTag = {
        BackgroundTransparency = "BackgroundTransparency",
      },
    })

    local searchButton = createInstance("TextButton", "Search", menuFrame, {
      Position = UDim2.new(1, 5, 0, 5),
      Size = UDim2.new(0, 25, 0, 25),
      AutomaticSize = Enum.AutomaticSize.X,
      Active = true,
      Elements = menuStyle,
      Text = "",
      ThemeTag = {
        BackgroundTransparency = "BackgroundTransparency",
      },
      Childs = {
        createInstance("UIPadding", {
          PaddingLeft = UDim.new(0, 5),
          PaddingRight = UDim.new(0, 5),
          PaddingBottom = UDim.new(0, 5),
          PaddingTop = UDim.new(0, 5),
        }),
        createInstance("UIListLayout", {
          Padding = UDim.new(0, 5),
          FillDirection = Enum.FillDirection.Horizontal,
        }),
        createInstance("TextBox", "SearchBox", {
          Size = UDim2.fromScale(0, 1),
          Position = UDim2.fromScale(0.5, 0.5),
          AnchorPoint = Vector2.new(0.5, 0.5),
          Visible = false,
          PlaceholderText = "Search...",
          ClearTextOnFocus = false,
          Text = "",
          Elements = {
            Corner = UDim.new(0, 6),
          },
          ThemeTag = {
            BackgroundColor3 = "Colors.Stroke",
            TextColor3 = "Colors.Text.Default",
            Font = "Font.ExtraBold",
          },
        }),
        createInstance("ImageLabel", "SearchIcon", {
          Size = UDim2.fromScale(1, 1),
          SizeConstraint = Enum.SizeConstraint.RelativeYY,
          Position = UDim2.fromScale(0.5, 0.5),
          AnchorPoint = Vector2.new(0.5, 0.5),
          BackgroundTransparency = 1,
          ThemeTag = {
            BackgroundColor3 = "Colors.Stroke",
            ImageColor3 = "Colors.Icons",
            Image = "Icons.Search",
          },
        }),
      },
    })

    local optionsList = createInstance("ScrollingFrame", menuFrame, {
      Size = UDim2.new(1, -6, 1, -6),
      Position = UDim2.fromScale(0.5, 0.5),
      AnchorPoint = Vector2.new(0.5, 0.5),
      ScrollBarThickness = 3,
      BackgroundTransparency = 1,
      BorderSizePixel = 0,
      CanvasSize = UDim2.new(),
      ScrollingDirection = Enum.ScrollingDirection.Y,
      AutomaticCanvasSize = Enum.AutomaticSize.Y,
      Active = true,
      ThemeTag = {
        OBJECTS = rootTracker,
        ScrollBarImageColor3 = "Colors.ScrollBar",
      },
      Elements = {
        Padding = {
          PaddingLeft = UDim.new(0, 8),
          PaddingRight = UDim.new(0, 8),
          PaddingTop = UDim.new(0, 5),
          PaddingBottom = UDim.new(0, 5),
        },
        ListLayout = {
          Padding = UDim.new(0, 4),
        },
      },
    })

    local searchIcon = searchButton.SearchIcon
    local searchBox = searchButton.SearchBox

    local searchBoxWidth = 130

    local collapseTween = createTween(menuFrame, "Size", UDim2.fromOffset(menuWidth, 0), 0.2)
    local searchExpandTween =
      createTween(searchBox, "Size", UDim2.new(0, searchBoxWidth - 30, 1, 0), 0.3)
    local searchCollapseTween = createTween(searchBox, "Size", UDim2.new(0, 0, 1, 0), 0.2)

    local optionButtons = {}
    local isClosing = false
    local isSearchOpen = false
    local onClosed
    local onOptionClicked
    local currentOptions
    local isMultiSelect
    local holderElement

    local lastSearchFocusTime = 0

    local optionHeight = 25
    local maxMenuHeight = (optionHeight * 12) + 10
    local screenMargin = 5
    local calculateMenuHeight = function(optionCount)
      local screenHeight = ScreenGui.AbsoluteSize.Y / uiScaleObject.Scale
      return math.min(
        (optionHeight * math.max(optionCount, 0.5)) + 10,
        maxMenuHeight,
        screenHeight / 1.75
      )
    end
    local isMouseOverMenu = function()
      local menuPosition = menuFrame.AbsolutePosition
      local menuSize = menuFrame.AbsoluteSize

      local mousePosition = Vector2.new(Mouse.X, Mouse.Y)

      local insideX = mousePosition.X >= menuPosition.X
        and mousePosition.X <= (menuPosition.X + menuSize.X)
      local insideY = mousePosition.Y >= menuPosition.Y
        and mousePosition.Y <= (menuPosition.Y + menuSize.Y)

      return insideX and insideY
    end
    local calculateMenuPosition = function(optionCount, unusedArg)
      local anchorPosition = holderElement.AbsolutePosition
      local anchorSize = holderElement.AbsoluteSize
      local screenSize = ScreenGui.AbsoluteSize
      local uiScale = uiScaleObject.Scale
      local menuHeight = calculateMenuHeight(optionCount)

      local screenWidth = screenSize.X / uiScale
      local screenHeightScaled = screenSize.Y / uiScale
      local anchorX = anchorPosition.X / uiScale
      local anchorY = anchorPosition.Y / uiScale
      local anchorWidth = anchorSize.X / uiScale
      local anchorHeight = anchorSize.Y / uiScale

      local anchorCenterY = anchorY + (anchorHeight / 2)
      local menuTop = anchorCenterY - (menuHeight / 2)

      local minTop = screenMargin
      local maxTop = screenHeightScaled - menuHeight - screenMargin

      local clampedTop = math.clamp(menuTop, minTop, maxTop)

      local anchorPoint = Vector2.new(0, 0)

      if clampedTop > (screenHeightScaled * 0.7) then
        anchorPoint = Vector2.new(0, 1)
        clampedTop = math.min(anchorCenterY + (menuHeight / 2), screenHeightScaled - screenMargin)
      end

      local menuLeft = math.clamp(
        anchorX,
        screenMargin,
        screenWidth
          - menuFrame.Size.X.Offset
          - (screenMargin * 2)
          - (searchButton.AbsoluteSize.X / uiScale)
      )

      return Vector2.new(menuLeft, clampedTop), anchorPoint
    end
    local updateMenuPosition = function(...)
      local position, anchorPoint = calculateMenuPosition(...)

      menuFrame.AnchorPoint = anchorPoint
      menuFrame.Position = UDim2.fromOffset(position.X, position.Y)
    end
    local closeSearch = function()
      if not isSearchOpen then
        return
      end

      isSearchOpen = false

      searchBox.Text = ""
      searchCollapseTween:Play()
      searchCollapseTween.Completed:Wait()
      searchBox.Visible = false
    end
    local openSearch = function()
      if isSearchOpen then
        return
      end

      isSearchOpen = true

      searchBox.Visible = true
      searchExpandTween:Play()

      searchBox:CaptureFocus()

      local menuSize = menuFrame.AbsoluteSize
      local screenSize = ScreenGui.AbsoluteSize
      local uiScale = uiScaleObject.Scale
      local menuAnchor = menuFrame.AnchorPoint

      local searchWidth = searchBoxWidth * uiScale

      local menuX = menuFrame.AbsolutePosition.X

      local searchRightEdge = menuX + menuSize.X + 5 + searchWidth

      if searchRightEdge > screenSize.X - (screenMargin * uiScale) then
        local newX = (screenSize.X - menuSize.X - searchWidth - 5 - (screenMargin * uiScale))
          / uiScale

        newX = math.max(newX, screenMargin)

        createTween(menuFrame, "Position", UDim2.fromOffset(newX, menuFrame.Position.Y.Offset), 0.3):Play()
      end
    end
    local openDropdown = function(onClosedCallback)
      if not isClosing then
        onClosed = onClosedCallback
        overlayButton.Parent = dropdownsContainer
        return true
      end
    end
    local closeDropdown = function()
      if isClosing then
        return
      end

      if onClosed then
        onClosed()
        onClosed = nil
      end

      task.spawn(closeSearch)
      isClosing = true
      collapseTween:Play()
      collapseTween.Completed:Wait()
      overlayButton.Parent = nil
      isClosing = false
    end
    local closeIfClickedOutside = function()
      if searchBox:IsFocused() then
        lastSearchFocusTime = tick()
        return nil
      end

      if (tick() - lastSearchFocusTime) >= 0.3 and not isMouseOverMenu() then
        closeDropdown()
      end
    end
    local clearOptions = function()
      for optionButton, isTracked in optionButtons do
        optionButton.Parent = nil
        optionButtons[optionButton] = nil
      end
    end
    local setOptionSelected = function(option, selected)
      option.Selected = selected

      if option.Instance then
        local instance = option.Instance
        local label = instance.TextLabel
        local indicator = instance.Frame

        local indicatorTransparency = selected and 0 or (isMultiSelect and 0.8 or 1)
        local textTransparency = selected and 0 or 0.4
        local indicatorSize = UDim2.fromOffset(4, selected and 14 or 4)

        if instance.Parent then
          createTween(indicator, "BackgroundTransparency", indicatorTransparency, 0.35):Play()
          createTween(label, "TextTransparency", textTransparency, 0.35):Play()
          createTween(indicator, "Size", indicatorSize, 0.35):Play()
        else
          label.TextTransparency = textTransparency
          indicator.BackgroundTransparency = indicatorTransparency
          indicator.Size = indicatorSize
        end
      end
    end
    local filterOptionAfterAdd = function(option)
      if searchBox.Visible == false or not option then
        local optionCount = currentOptions and #currentOptions or 0
        menuFrame.Size = UDim2.fromOffset(menuWidth, calculateMenuHeight(optionCount))
        return nil
      end

      if option then
        local instance = option.Instance
        local searchText = normalizeSearchText(searchBox.Text)
        instance.Visible = #searchText == 0 or option.SearchText:find(searchText) ~= nil

        if instance.Visible ~= false then
          SEARCH_RESULT_COUNT += 1
          menuFrame.Size = UDim2.fromOffset(menuWidth, calculateMenuHeight(SEARCH_RESULT_COUNT))
        end
      end
    end
    local matchesSearchFilter = function(option, prefix, query, optionSearchText)
      local matches = true

      if prefix == "+" or prefix == "-" then
        matches = option.Selected == (prefix == "+")
        query = query:sub(2, -1)
      end

      return matches and optionSearchText:find(query, 1, true) ~= nil
    end
    local createOptionButton = function(option, applyFilter)
      local button = createInstance("TextButton", {
        Size = UDim2.new(1, 0, 0, 21),
        AutoButtonColor = false,
        Text = "",
        Elements = {
          Corner = UDim.new(0, 4),
        },
        ThemeTag = {
          BackgroundColor3 = "Colors.Buttons.Default",
        },
        Childs = {
          createInstance("Frame", {
            Position = UDim2.new(0, 1, 0.5),
            Size = UDim2.new(0, 4, 0, 4),
            BackgroundTransparency = 1,
            AnchorPoint = Vector2.new(0, 0.5),
            Elements = {
              Corner = UDim.new(0.5, 0),
            },
            ThemeTag = {
              BackgroundColor3 = "Colors.Primary",
            },
          }),
          createInstance("TextLabel", {
            Size = UDim2.fromScale(1, 1),
            Position = UDim2.fromOffset(10, 0),
            TextXAlignment = Enum.TextXAlignment.Left,
            BackgroundTransparency = 1,
            TextTransparency = 0.4,
            Text = option.DisplayName,
            TextSize = 9,
            ThemeTag = {
              Font = "Font.Bold",
              TextColor3 = "Colors.Text.Default",
            },
          }),
        },
      })

      local lastClickTime = 0

      connect(button.Activated, function()
        if (tick() - lastClickTime) < 0 then
          return
        end

        if overlayButton.Parent and not isClosing then
          lastClickTime = tick() + 0.2
          onOptionClicked(option)
        end
      end)

      option.SearchText = normalizeSearchText(option.DisplayName)
      option.Instance = button

      if applyFilter then
        local currentSearch = searchBox.Text

        if #currentSearch > 0 then
          local firstChar = string.sub(currentSearch, 1, 1)
          local normalizedSearch = normalizeSearchText(searchBox.Text)
          button.Visible =
            matchesSearchFilter(option, firstChar, normalizedSearch, option.SearchText)
        end

        button.Parent = optionsList
        filterOptionAfterAdd(option)
      end

      setOptionSelected(option, option.Selected)
    end
    local setOptions = function(options)
      clearOptions()
      currentOptions = options

      for index = 1, #options do
        local option = options[index]
        local instance = option.Instance

        if instance == nil then
          createOptionButton(option)
          instance = option.Instance
        end

        instance.Parent = optionsList
        optionButtons[instance] = true
      end

      updateMenuPosition(#options)
      createTween(
        menuFrame,
        "Size",
        UDim2.fromOffset(menuWidth, calculateMenuHeight(#options)),
        0.3
      ):Play()
    end
    local applySearchFilter = function()
      local searchText = searchBox.Text
      local firstChar = string.sub(searchText, 1, 1)
      local normalizedSearch = normalizeSearchText(searchText)
      local isEmptySearch = #normalizedSearch == 0
      local visibleCount = 0

      for index = 1, #currentOptions do
        local option = currentOptions[index]
        local isVisible = isEmptySearch
          or matchesSearchFilter(option, firstChar, normalizedSearch, option.SearchText)
        option.Instance.Visible = isVisible

        if isVisible then
          visibleCount += 1
        end
      end

      SEARCH_RESULT_COUNT = visibleCount
      menuFrame.Size = UDim2.fromOffset(menuWidth, calculateMenuHeight(visibleCount))
    end

    connect(windowFrame:GetPropertyChangedSignal("Visible"), closeIfClickedOutside)
    connect(windowFrame:GetPropertyChangedSignal("Size"), closeIfClickedOutside)
    connect(overlayButton.MouseButton1Down, closeIfClickedOutside)
    connect(overlayButton.Activated, closeIfClickedOutside)

    connect(searchButton.Activated, openSearch)
    connect(searchBox:GetPropertyChangedSignal("Text"), applySearchFilter)

    return table.freeze({
      CreateOptionTemplate = createOptionButton,
      SetOptionValue = setOptionSelected,
      CloseDropdown = closeDropdown,
      OpenDropdown = openDropdown,
      SetOptions = setOptions,
      Clear = clearOptions,
      SetOnClicked = function(...)
        onOptionClicked = ...
      end,
      SetMultiSelect = function(...)
        isMultiSelect = ...
      end,
      SetHolder = function(...)
        holderElement = ...
      end,
    })
  end

  local validKeyCodes

  local blockedKeys = { "W", "A", "S", "D", "Tab", "Slash", "Backspace", "Escape", "Unknown" }
  local mouseButtons = { "MouseButton1", "MouseButton2", "MouseButton3" }

  local flagValueTypes = toSet({ "number", "string", "nil", "boolean", "table" }, true)
  local isValidKeyCode = function(value)
    if validKeyCodes == nil then
      validKeyCodes = toSet(Enum.KeyCode:GetEnumItems())
    end

    return typeof(value) == "EnumItem" and validKeyCodes[value]
  end

  function Tab:GetNoSelfCall(methodName)
    assert(
      type(methodName) == "string",
      `"Tab.GetNoSelfCall". 'string' expected, got {typeof(methodName)}`
    )
    local method = self[methodName]
    assert(
      type(method) == "function",
      `"Tab.GetNoSelfCall". '{method}' is not a 'function'-{methodName}`
    )

    return function(...)
      return method(self, ...)
    end
  end

  function Tab:AddSection(title)
    assert(
      title == nil or type(title) == "string",
      `"Tab.AddSection[param 1]". 'string', or 'nil' expected, got {typeof(title)}`
    )
    title = title or ""

    local themeObjects = tabThemes[self]

    local holder = createInstance("Frame", "Option", tabElements[self].Container, {
      Size = UDim2.new(1, 0, 0, 20),
      BackgroundTransparency = 1,
    })

    local titleLabel = createInstance("TextLabel", holder, {
      TextXAlignment = Enum.TextXAlignment.Left,
      TextTruncate = Enum.TextTruncate.AtEnd,
      Size = UDim2.new(1, -25, 1, 0),
      Position = UDim2.new(0, 5),
      BackgroundTransparency = 1,
      TextSize = 17,
      Text = title,
      ThemeTag = {
        OBJECTS = themeObjects,
        TextColor3 = "Colors.Text.Default",
        Font = "Font.Bold",
      },
    })

    return setmetatable({
      Title = title,

      DESTROY_ELEMENT = holder,
      VISIBLE_ELEMENT = holder,
      TITLE_LABEL = titleLabel,

      Kind = "Section",
      Parent = self,
    }, BaseElement)
  end

  function Tab:AddToggle(config)
    local title, description = parseTitleAndDescription("Toggle", config)
    local flag = parseFlag("Toggle", config[4] or config.Flag)

    local default = config[2] or config.Default or false
    local callbacks = normalizeCallback(config[3] or config.Callback)

    if type(default) ~= "boolean" then
      error(`"Tab.AddToggle.Default". 'boolean' expected, got {typeof(default)}`, 2)
    end

    if flag ~= nil and type(flags[flag]) == "number" then
      default = flags[flag] == 0
    end

    local themeObjects = tabThemes[self]
    local button, titleLabel, descriptionLabel =
      createElementButton(self, title, description, UDim2.new(1, -38, 0, 0))

    local switchTrack = createInstance("Frame", button, {
      Size = UDim2.new(0, 35, 0, 18),
      Position = UDim2.new(1, -10, 0.5),
      AnchorPoint = Vector2.new(1, 0.5),
      Elements = {
        Corner = UDim.new(0.5, 0),
      },
      ThemeTag = {
        OBJECTS = themeObjects,
        BackgroundColor3 = "Colors.Stroke",
      },
    })

    local switchHolder = createInstance("Frame", switchTrack, {
      BackgroundTransparency = 1,
      Size = UDim2.new(0.8, 0, 0.8, 0),
      Position = UDim2.new(0.5, 0, 0.5, 0),
      AnchorPoint = Vector2.new(0.5, 0.5),
    })

    local knobTheme = {
      OBJECTS = themeObjects,
      BackgroundColor3 = "Colors.OnPrimary",
    }

    local knob = createInstance("Frame", switchHolder, {
      Size = UDim2.new(0, 12, 0, 12),
      Position = UDim2.new(0, 0, 0.5),
      AnchorPoint = Vector2.new(0, 0.5),
      Elements = {
        Corner = UDim.new(0.5, 0),
      },
      ThemeTag = knobTheme,
    })

    local lastToggleTime = tick()
    local animationCooldown = 0.2
    local activeTweens = {}
    local playTweens = function(tweens)
      activeTweens = {}
      for index = 1, #tweens do
        tweens[index]:Play()
        activeTweens[index] = tweens[index]
      end
    end
    local cancelTweens = function()
      for index = #activeTweens, 1, -1 do
        local tween = activeTweens[index]
        if tween.PlaybackState == Enum.PlaybackState.Playing then
          tween:Cancel()
        end
        activeTweens[index] = nil
      end
    end
    local whenValueChanged = function(value)
      if flag ~= nil then
        flags[flag] = value and 0 or 1
      end
      fireCallbacks(callbacks, value)

      local knobPosition = UDim2.new(value and 1 or 0, 0, 0.5, 0)
      local knobAnchor = Vector2.new(value and 1 or 0, 0.5)
      local colorPath = value and "Colors.Primary" or "Colors.OnPrimary"
      local color = resolvePath(Library.CurrentTheme, colorPath)

      knobTheme.BackgroundColor3 = colorPath

      if self.Selected and (tick() - lastToggleTime) >= animationCooldown then
        playTweens({
          createTween(knob, "Position", knobPosition, 0.25),
          createTween(knob, "AnchorPoint", knobAnchor, 0.25),
          createTween(knob, "BackgroundColor3", color, 0.25),
        })
      else
        cancelTweens()
        knob.Position = knobPosition
        knob.AnchorPoint = knobAnchor
        knob.BackgroundColor3 = color
      end

      lastToggleTime = tick()
    end

    local toggle = ElementClasses.Toggle.new(
      self,
      button,
      titleLabel,
      descriptionLabel,
      whenValueChanged,
      callbacks
    )
    toggle:SetValue(default)

    local lastClickTime = 0

    connect(button.Activated, function()
      if (tick() - lastClickTime) >= animationCooldown then
        lastClickTime = tick()
        toggle:SetValue(not toggle.Value)
      end
    end)

    return toggle
  end

  function Tab:AddButton(config)
    local title, description = parseTitleAndDescription("Button", config)
    local callbacks = normalizeCallback(config[2] or config.Callback)
    local debounce = config.Debounce or config.Cooldown

    local themeObjects = tabThemes[self]
    local button, titleLabel, descriptionLabel =
      createElementButton(self, title, description, UDim2.new(1, -20, 0, 0))

    local icon = createInstance("ImageLabel", button, {
      Size = UDim2.new(0, 14, 0, 14),
      Position = UDim2.new(1, -10, 0.5),
      AnchorPoint = Vector2.new(1, 0.5),
      BackgroundTransparency = 1,
      ThemeTag = {
        OBJECTS = themeObjects,
        Image = "Icons.Button",
      },
    })

    local nextAllowedTime = 0

    connect(button.Activated, function()
      if debounce ~= nil and (tick() - nextAllowedTime) < 0 then
        return
      end

      if debounce ~= nil then
        nextAllowedTime = tick() + debounce
      end

      fireCallbacks(callbacks)
    end)

    return setmetatable({
      CALLBACKS = callbacks,
      DESTROY_ELEMENT = button,
      VISIBLE_ELEMENT = button,
      TITLE_LABEL = titleLabel,
      DESCRIPTION_LABEL = descriptionLabel,

      Title = title,
      Description = description,

      Parent = self,
      Kind = "Button",
    }, BaseElement)
  end

  function Tab:AddTextBox(config)
    local title, description = parseTitleAndDescription("TextBox", config)
    local flag = parseFlag("TextBox", config[4] or config.Flag)

    local default = config[2] or config.Default
    local callbacks = normalizeCallback(config[3] or config.Callback)

    local placeholder = config.Placeholder or config.PlaceholderText
    local clearOnFocus = config.ClearOnFocus or config.ClearTextOnFocus

    if default ~= nil and type(default) ~= "string" then
      error(`"Tab.AddTextBox.Default". 'string', or 'nil' expected, got {typeof(default)}`, 2)
    end

    if flag and type(flags[flag]) == "string" then
      default = flags[flag]
    end

    local themeObjects = tabThemes[self]
    local button, titleLabel, descriptionLabel =
      createElementButton(self, title, description, UDim2.new(1, -150, 0, 0))

    local inputFrame = createInstance("Frame", button, {
      Size = UDim2.new(0, 150, 0, 18),
      Position = UDim2.new(1, -10, 0.5),
      AnchorPoint = Vector2.new(1, 0.5),
      ThemeTag = {
        OBJECTS = themeObjects,
        BackgroundColor3 = "Colors.Stroke",
      },
      Elements = {
        Corner = UDim.new(0, 4),
      },
    })

    local textBox = createInstance("TextBox", inputFrame, {
      Size = UDim2.new(0.85, 0, 0.85, 0),
      AnchorPoint = Vector2.new(0.5, 0.5),
      Position = UDim2.new(0.5, 0, 0.5, 0),
      BackgroundTransparency = 1,
      TextScaled = true,
      Active = true,
      Text = "",
      PlaceholderText = Constants.TEXTBOX.PLACEHOLDER_TEXT,
      ThemeTag = {
        OBJECTS = themeObjects,
        TextColor3 = "Colors.Text.Default",
        Font = "Font.Bold",
      },
    })

    local iconTheme = {
      OBJECTS = themeObjects,
      Image = "Icons.TextBox",
      ImageColor3 = "Colors.Icons",
    }

    local icon = createInstance("ImageLabel", inputFrame, {
      Size = UDim2.new(0, 12, 0, 12),
      Position = UDim2.new(0, -5, 0.5),
      AnchorPoint = Vector2.new(1, 0.5),
      BackgroundTransparency = 1,
      ThemeTag = iconTheme,
    })

    if default ~= nil then
      textBox.Text = default
    end

    if clearOnFocus ~= nil then
      textBox.ClearTextOnFocus = clearOnFocus
    end

    if placeholder ~= nil then
      textBox.PlaceholderText = placeholder
    end

    local textBoxElement =
      ElementClasses.TextBox.new(self, titleLabel, descriptionLabel, button, textBox, callbacks)
    local setIconColor = function(colorPath)
      iconTheme.ImageColor3 = colorPath
      createTween(icon, "ImageColor3", resolvePath(Library.CurrentTheme, colorPath), 0.5):Play()
    end

    if flag ~= nil then
      connect(textBox:GetPropertyChangedSignal("Text"), function()
        flags[flag] = textBox.Text
      end)
    end

    connect(textBox.Focused, function()
      setIconColor("Colors.Primary")
    end)

    connect(textBox.FocusLost, function()
      setIconColor("Colors.Icons")
      local filter = textBoxElement.TEXTBOX_TEXT_FILTER

      if filter then
        local filteredText = filter(textBox.Text)
        if type(filteredText) == "string" then
          textBox.Text = filteredText
        end
      end

      fireCallbacks(callbacks, textBox.Text)
    end)

    connect(button.Activated, function()
      textBox:CaptureFocus()
    end)

    return textBoxElement
  end

  function Tab:AddSlider(config)
    local title, description = parseTitleAndDescription("Slider", config)
    local flag = parseFlag("Slider", config[7] or config.Flag)

    local min = config[2] or config.Min
    local max = config[3] or config.Max
    local increment = config[4] or config.Increment
    local default = config[5] or config.Default
    local callbacks = normalizeCallback(config[6] or config.Callback)

    if increment ~= nil and type(increment) ~= "number" then
      error(`"Tab.AddSlider.Increment". 'number', or 'nil' expected, got {typeof(increment)}`, 2)
    end

    if default ~= nil and type(default) ~= "number" then
      error(`"Tab.AddSlider.Default". 'number', or 'nil' expected, got {typeof(default)}`, 2)
    end

    assert(type(min) == "number", `"Tab.AddSlider.Min", 'number' expected, got {typeof(min)}`)
    assert(type(max) == "number", `"Tab.AddSlider.Max", 'number' expected, got {typeof(max)}`)

    local themeObjects = tabThemes[self]
    local tabContainer = tabElements[self].Container

    local button, titleLabel, descriptionLabel =
      createElementButton(self, title, description, UDim2.new(0.55, 0, 0, 0))

    if default == nil then
      default = min
    end

    if increment == nil then
      increment = 1
    end

    if flag ~= nil and type(flags[flag]) == "number" then
      default = flags[flag]
    end

    local sliderButton = createInstance("TextButton", button, {
      Size = UDim2.new(0.45, 0, 1, 0),
      Position = UDim2.new(1, 0, 0, 0),
      AnchorPoint = Vector2.new(1, 0),
      AutoButtonColor = false,
      BackgroundTransparency = 1,
      Text = "",
    })

    local track = createInstance("Frame", sliderButton, {
      Size = UDim2.new(1, -20, 0, 6),
      Position = UDim2.fromScale(0.5, 0.5),
      AnchorPoint = Vector2.new(0.5, 0.5),
      ThemeTag = {
        OBJECTS = themeObjects,
        BackgroundColor3 = "Colors.Stroke",
      },
      Elements = {
        Corner = UDim.new(0.5, 0),
      },
    })

    local fill = createInstance("Frame", track, {
      Size = UDim2.fromScale(0, 1),
      BorderSizePixel = 0,
      ThemeTag = {
        OBJECTS = themeObjects,
        BackgroundColor3 = "Colors.Primary",
      },
      Elements = {
        Corner = UDim.new(0.5, 0),
      },
    })

    local handle = createInstance("Frame", track, {
      Size = UDim2.new(0, 6, 0, 12),
      BackgroundColor3 = Color3.fromRGB(220, 220, 220),
      Position = UDim2.fromScale(0, 0.5),
      AnchorPoint = Vector2.new(0.5, 0.5),
      BackgroundTransparency = 0.2,
      Elements = {
        Corner = UDim.new(0, 6),
      },
    })

    local valueLabel = createInstance("TextLabel", sliderButton, {
      Size = UDim2.new(0, 50, 0, 14),
      AnchorPoint = Vector2.new(1, 0.5),
      Position = UDim2.new(0, -1, 0.5, 0),
      BackgroundTransparency = 1,
      TextSize = 12,
      TextXAlignment = Enum.TextXAlignment.Right,
      ThemeTag = {
        OBJECTS = themeObjects,
        TextColor3 = "Colors.Text.Default",
        Font = "Font.SliderValue",
      },
    })

    local valueScale = createInstance("UIScale", valueLabel)

    local slider = ElementClasses.Slider.new(self, button, titleLabel, descriptionLabel, callbacks)

    slider.Min = min
    slider.Max = max
    slider.Increment = increment
    local valueToAlpha = function(value)
      return (value - min) / (max - min)
    end
    local alphaToValue = function(alpha)
      return (alpha * (max - min)) + min
    end
    local roundToIncrement = function(value)
      return math.round(value / increment) * increment
    end
    local setValue = function(value, alpha)
      if value == slider.Value then
        return
      end

      if flag ~= nil then
        flags[flag] = value
      end

      task.defer(fireCallbacks, callbacks, value)
      slider.Value = value

      local handlePosition = UDim2.fromScale(alpha, 0.5)
      local fillSize = UDim2.fromScale(alpha, 1)

      valueLabel.Text = tostring(math.floor(value * 1000) / 1000)

      if self.Selected then
        createTween(handle, "Position", handlePosition, 0.3):Play()
        createTween(fill, "Size", fillSize, 0.3):Play()
      else
        handle.Position = handlePosition
        fill.Size = fillSize
      end
    end
    local whenValueChanged = function(value)
      local clampedValue = math.clamp(roundToIncrement(value), min, max)
      setValue(clampedValue, valueToAlpha(clampedValue))
    end

    slider.WHEN_VALUE_CHANGED = whenValueChanged
    local updateFromMouse = function(trackPosition, trackSize)
      local rawAlpha = (Mouse.X - trackPosition.X) / trackSize.X
      local alpha = math.clamp(rawAlpha, 0, 1)
      local value = alphaToValue(alpha)
      local roundedValue = roundToIncrement(value)
      local clampedValue = math.clamp(roundedValue, min, max)
      setValue(clampedValue, valueToAlpha(clampedValue))
    end

    local random = Random.new()
    whenValueChanged(default)

    connect(sliderButton.MouseButton1Down, function()
      if isDragging ~= false then
        return
      end

      createTween(handle, "BackgroundTransparency", 0, 0.3):Play()
      tabContainer.ScrollingEnabled = false
      isDragging = true

      local trackPosition = track.AbsolutePosition
      local trackSize = track.AbsoluteSize

      while UserInputService:IsMouseButtonPressed(Enum.UserInputType.MouseButton1) do
        updateFromMouse(trackPosition, trackSize)
        task.wait()
      end

      isDragging = false
      createTween(handle, "BackgroundTransparency", 0.2, 0.3):Play()
      tabContainer.ScrollingEnabled = true
    end)

    connect(valueLabel:GetPropertyChangedSignal("Text"), function()
      if not self.Selected then
        return
      end

      valueScale.Scale = 0.3
      createTween(valueScale, "Scale", 1.2, 0.1):Play()

      local rotationTween = createTween(valueLabel, "Rotation", random:NextNumber(-7.5, 7.5), 0.15)
      rotationTween:Play()
      rotationTween.Completed:Wait()

      createTween(valueScale, "Scale", 1, 0.2):Play()
      createTween(valueLabel, "Rotation", 0, 0.1):Play()
    end)

    return slider
  end

  function Tab:AddDiscordInvite(config)
    local title, description = parseTitleAndDescription("DiscordInvite", config)
    local icon = config.Icon or config.Image or config.Logo
    local banner = config.Banner or config.BannerColor
    local online = config.Online or config.MembersOnline
    local members = config.Members or config.TotalMembers
    local invite = config.Invite or config.Link

    assert(
      type(invite) == "string",
      `"Tab.AddDiscordInvite.Invite". 'string' expected, got {typeof(invite)}`
    )

    if banner ~= nil and typeof(banner) ~= "Color3" and type(banner) ~= "string" then
      error(
        `"Tab.AddDiscordInvite.Banner". 'nil', 'Color3', or 'string' expected, got {typeof(banner)}`,
        2
      )
    end

    if online ~= nil and type(online) ~= "number" then
      error(`"Tab.AddDiscordInvite.Online". 'number' expected, got {typeof(online)}`, 2)
    end

    if members ~= nil and type(members) ~= "number" then
      error(`"Tab.AddDiscordInvite.Members". 'nil', or 'number' expected, got {typeof(members)}`, 2)
    end

    if ScreenGui.ZIndexBehavior ~= Enum.ZIndexBehavior.Sibling then
      ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
    end

    local themeObjects = tabThemes[self]
    local tabContainer = tabElements[self].Container

    local holder = createInstance("Frame", "Option", tabContainer, {
      BackgroundTransparency = 1,
      Size = UDim2.new(1, 0, 0, 148),
    })

    local card = createInstance("CanvasGroup", holder, {
      Size = UDim2.new(0, 178, 1, -15),
      Position = UDim2.new(0, 5, 1, 0),
      AnchorPoint = Vector2.new(0, 1),
      ClipsDescendants = true,
      Elements = {
        Corner = UDim.new(0, 9),
        Stroke = {
          ThemeTag = {
            Color = "Colors.Border.Default",
          },
        },
      },
      ThemeTag = {
        OBJECTS = themeObjects,
        BackgroundColor3 = "Colors.Buttons.Default",
      },
    })

    local bannerImage = createInstance("ImageLabel", card, {
      BackgroundColor3 = Color3.new(1, 1, 1),
      Size = UDim2.fromScale(1, 0.28),
      BackgroundTransparency = 1,
    })

    local inviteLabel = createInstance("TextLabel", holder, {
      Position = UDim2.fromOffset(5, 0),
      Size = UDim2.new(1, 0, 0, 15),
      TextColor3 = Color3.fromRGB(40, 150, 255),
      TextXAlignment = Enum.TextXAlignment.Left,
      BackgroundTransparency = 1,
      TextSize = 9,
      Text = invite,
      ThemeTag = {
        OBJECTS = themeObjects,
        TextColor3 = "Colors.Link",
        Font = "Font.Medium",
      },
    })

    local iconImage = createInstance("ImageLabel", card, {
      Size = UDim2.fromOffset(33, 33),
      Position = UDim2.new(0, 10, 0.28, 0),
      AnchorPoint = Vector2.new(0, 0.5),
      Image = icon,
      ThemeTag = {
        OBJECTS = themeObjects,
        BackgroundColor3 = "Colors.Buttons.Default",
      },
      Elements = {
        Corner = UDim.new(0, 8),
        Stroke = {
          Thickness = 2.2,
          ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
          ThemeTag = {
            OBJECTS = themeObjects,
            Color = "Colors.Buttons.Default",
          },
        },
      },
    })

    local nameLabel = createInstance("TextLabel", card, {
      Size = UDim2.new(1, -10, 0, 10),
      Position = UDim2.new(0, 10, 0.44, 0),
      TextXAlignment = Enum.TextXAlignment.Left,
      BackgroundTransparency = 1,
      TextSize = 11,
      Text = title,
      ThemeTag = {
        OBJECTS = themeObjects,
        TextColor3 = "Colors.Text.Default",
        Font = "Font.Bold",
      },
    })

    local statsFrame

    if online or members then
      statsFrame = createInstance("Frame", card, {
        Size = UDim2.new(1, -10, 0, 9),
        Position = UDim2.new(0, 0, 0.52, 0),
        BackgroundTransparency = 1,
        Elements = {
          Padding = {
            PaddingLeft = UDim.new(0, 7),
            PaddingRight = UDim.new(0, 10),
          },
          ListLayout = {
            HorizontalAlignment = Enum.HorizontalAlignment.Left,
            VerticalAlignment = Enum.VerticalAlignment.Center,
            FillDirection = Enum.FillDirection.Horizontal,
            Padding = UDim.new(0, 4),
          },
        },
      })
      local createStat = function(dotColor, text)
        return createInstance("Frame", statsFrame, {
          Size = UDim2.fromScale(0, 1),
          AutomaticSize = Enum.AutomaticSize.X,
          BackgroundTransparency = 1,
          Childs = {
            createInstance("Frame", {
              Size = UDim2.fromOffset(3, 3),
              Position = UDim2.new(0, 5, 0.5, 0),
              AnchorPoint = Vector2.new(0, 0.5),
              BackgroundColor3 = dotColor,
              Elements = {
                Corner = UDim.new(1, 0),
              },
            }),
            createInstance("TextLabel", {
              Size = UDim2.new(0, 0, 1, 0),
              Position = UDim2.new(0, 12, 0.5, 0),
              AnchorPoint = Vector2.new(0, 0.5),
              AutomaticSize = Enum.AutomaticSize.X,
              BackgroundTransparency = 1,
              TextSize = 7,
              Text = text,
              ThemeTag = {
                OBJECTS = themeObjects,
                TextColor3 = "Colors.Text.Darker",
                Font = "Font.Normal",
              },
            }),
          },
        })
      end

      if online ~= nil then
        createStat(Color3.fromRGB(67, 181, 129), formatNumberWithCommas(online) .. " Online")
      end
      if members ~= nil then
        createStat(Color3.fromRGB(86, 101, 105), formatNumberWithCommas(members) .. " Members")
      end
    end

    local descriptionLabel = createInstance("TextLabel", card, {
      Size = UDim2.new(1, -50, 0, 8),
      Position = UDim2.new(0, 10, statsFrame and 0.6 or 0.56, 0),
      TextXAlignment = Enum.TextXAlignment.Left,
      AutomaticSize = Enum.AutomaticSize.Y,
      BackgroundTransparency = 1,
      TextSize = 8,
      Text = description or "",
      TextWrapped = true,
      ThemeTag = {
        OBJECTS = themeObjects,
        TextColor3 = "Colors.Text.Darker",
        Font = "Font.Medium",
      },
    })

    local footer = createInstance("Frame", card, {
      Size = UDim2.new(1, 0, 0.28, 0),
      Position = UDim2.fromScale(0, 1),
      AnchorPoint = Vector2.new(0, 1),
      BorderSizePixel = 0,
      ThemeTag = {
        OBJECTS = themeObjects,
        BackgroundColor3 = "Colors.Buttons.Default",
      },
    })

    if #descriptionLabel.Text > 0 then
      footer.Size = UDim2.new(1, 0, 0.42, 0)

      createInstance("UIGradient", footer, {
        Rotation = -90,
        Transparency = NumberSequence.new({
          NumberSequenceKeypoint.new(0.00, 0.00),
          NumberSequenceKeypoint.new(0.60, 0.00),
          NumberSequenceKeypoint.new(1.00, 1.00),
        }),
      })
    end

    local joinButton = createInstance("TextButton", footer, {
      Position = UDim2.new(0.5, 0, 1, -9),
      Size = UDim2.new(1, -18, 0, 18),
      AnchorPoint = Vector2.new(0.5, 1),
      Text = "Go to Server",
      Elements = {
        Corner = UDim.new(0.5, 0),
      },
      ThemeTag = {
        OBJECTS = themeObjects,
        BackgroundColor3 = "Colors.JoinButton",
        TextColor3 = "Colors.Text.Default",
        Font = "Font.Bold",
      },
    })

    local nextCopyTime = 0

    connect(joinButton.Activated, function()
      if (tick() - nextCopyTime) < 0 then
        return
      end

      nextCopyTime = tick() + 5
      local originalText = joinButton.Text
      joinButton.Text = "Copied to Clipboard!"
      setclipboard(invite)
      task.wait(4)
      joinButton.Text = originalText
    end)

    if type(banner) == "string" then
      bannerImage.ScaleType = Enum.ScaleType.Crop
      bannerImage.Image = banner
    elseif typeof(banner) == "Color3" then
      bannerImage.BackgroundTransparency = 0
      createInstance("UIGradient", bannerImage, {
        Rotation = -15,
        Color = ColorSequence.new({
          ColorSequenceKeypoint.new(0, banner),
          ColorSequenceKeypoint.new(1, banner:Lerp(Color3.new(1, 1, 1), 0.2)),
        }),
      })
    end

    return setmetatable({
      DESTROY_ELEMENT = holder,
      VISIBLE_ELEMENT = holder,

      Title = title,
      Description = description,
      DESCRIPTION_LABEL = descriptionLabel,
      TITLE_LABEL = nameLabel,

      Kind = "DiscordInvite",
      Parent = self,
    }, BaseElement)
  end

  function Tab:AddParagraph(title, content)
    assert(
      type(title) == "string",
      `"Tab.AddParagraph[param 1]". 'string' expected, got {typeof(title)}`
    )

    if content ~= nil and type(content) ~= "string" then
      error(`"Tab.AddParagraph[param 2]". 'string', or 'nil' expected, got {typeof(content)}`, 2)
    end

    local themeObjects = tabThemes[self]
    local holder, titleLabel, contentLabel =
      createElementButton(self, title, content, UDim2.new(1, 0, 0, 0))

    return setmetatable({
      DESTROY_ELEMENT = holder,
      VISIBLE_ELEMENT = holder,
      TITLE_LABEL = titleLabel,
      DESCRIPTION_LABEL = contentLabel,

      Title = title,
      Description = content,

      Parent = self,
      Kind = "Paragraph",
    }, BaseElement)
  end

  function Tab:AddDropdown(config)
    local title, description = parseTitleAndDescription("Dropdown", config)
    local flag = parseFlag("Dropdown", config[5] or config.Flag)

    local options = config[2] or config.Options
    local default = config[3] or config.Default
    local callbacks = normalizeCallback(config[4] or config.Callback)
    local multiSelect = config.MultiSelect

    if default ~= nil and type(default) ~= "table" and type(default) ~= "string" then
      error(
        `"Tab.AddDropdown.Default". 'string', 'table', or 'nil' expected, got {typeof(default)}`,
        2
      )
    end

    if options ~= nil and type(options) ~= "table" then
      error(`"Tab.AddDropdown.Options". 'table', or 'nil' expected, got {typeof(options)}`, 2)
    end

    if multiSelect ~= nil and type(multiSelect) ~= "boolean" then
      error(
        `"Tab.AddDropdown.MultiSelect". 'boolean', or 'nil' expected, got {typeof(multiSelect)}`,
        2
      )
    end

    if flag and type(flags[flag]) == (multiSelect and "table" or "string") then
      default = flags[flag]
    end

    local themeObjects = tabThemes[self]
    local button, titleLabel, descriptionLabel =
      createElementButton(self, title, description, UDim2.new(1, -150, 0, 0))

    local selectorFrame = createInstance("Frame", button, {
      Size = UDim2.new(0, 150, 0, 18),
      Position = UDim2.new(1, -10, 0.5),
      AnchorPoint = Vector2.new(1, 0.5),
      Elements = {
        Corner = UDim.new(0, 4),
      },
      ThemeTag = {
        OBJECTS = themeObjects,
        BackgroundColor3 = "Colors.Stroke",
      },
    })

    local valueLabel = createInstance("TextLabel", selectorFrame, {
      Size = UDim2.new(0.85, 0, 0.85, 0),
      AnchorPoint = Vector2.new(0.5, 0.5),
      Position = UDim2.new(0.5, 0, 0.5, 0),
      BackgroundTransparency = 1,
      TextScaled = true,
      Text = "...",
      ThemeTag = {
        OBJECTS = themeObjects,
        TextColor3 = "Colors.Text.Default",
        Font = "Font.Bold",
      },
    })

    local arrowTheme = {
      OBJECTS = themeObjects,
      Image = "Icons.Dropdown.Open",
      ImageColor3 = "Colors.Icons",
    }

    local arrowIcon = createInstance("ImageLabel", selectorFrame, {
      Size = UDim2.new(0, 15, 0, 15),
      Position = UDim2.new(0, -5, 0.5),
      AnchorPoint = Vector2.new(1, 0.5),
      BackgroundTransparency = 1,
      ThemeTag = arrowTheme,
    })

    local dropdown =
      ElementClasses.Dropdown.new(self, button, titleLabel, descriptionLabel, callbacks)

    local selectedOption
    local isUpdatePending = false
    local isOpen = false

    local pendingSelected = {}
    local selectedValues = {}
    local optionList = {}
    local optionsByName = {}

    dropdown.DROPDOWN_OPTIONS = optionList
    dropdown.Opened = isOpen
    local setArrow = function(color, icon)
      arrowTheme.ImageColor3 = color
      arrowTheme.Image = icon

      createTween(arrowIcon, "ImageColor3", resolvePath(Library.CurrentTheme, color), 0.35):Play()
      arrowIcon.Image = resolvePath(Library.CurrentTheme, icon)
    end
    local setOpenState = function(open)
      isOpen = open
      dropdown.Opened = open

      local arrowColorPath = open and "Colors.Primary" or "Colors.Icons"
      local arrowIconPath = open and "Icons.Dropdown.Close" or "Icons.Dropdown.Open"
      setArrow(arrowColorPath, arrowIconPath)
    end
    local onPopupClosed = function()
      setOpenState(false)
    end
    local getSelectedNames = function()
      local names = {}
      for name, isSelected in selectedValues do
        if not isSelected then
          continue
        end
        names[#names + 1] = name
      end
      return names
    end
    local updateDisplayText = function(value)
      local text = type(value) == "table" and table.concat(value, ", ") or (value or "")

      if #text >= 100 then
        text = text:sub(1, 97) .. "..."
      end

      valueLabel.Text = #text ~= 0 and text or "..."
    end
    local commitSelection = function()
      isUpdatePending = false

      local selection = multiSelect and getSelectedNames() or selectedOption and selectedOption.Name
      fireCallbacks(callbacks, multiSelect and selectedValues or selection)
      updateDisplayText(selection)

      if flag ~= nil then
        flags[flag] = selection
      end
    end
    local scheduleCommit = function()
      if not isUpdatePending then
        isUpdatePending = true
        task.delay(0.1, commitSelection)
      end
    end
    local onOptionClicked = function(option)
      if multiSelect then
        local newSelected = not option.Selected
        dropdownPopup.SetOptionValue(option, newSelected)
        selectedValues[option.Name] = newSelected
      else
        if selectedOption == option then
          return nil
        elseif selectedOption ~= nil then
          dropdownPopup.SetOptionValue(selectedOption, false)
        end

        selectedOption = option
        dropdownPopup.SetOptionValue(option, true)
      end

      scheduleCommit()
    end
    local createOption = function(name)
      name = tostring(name)
      if optionsByName[name] then
        return
      end

      local option = {
        Name = name,
        DisplayName = name,
        Selected = false,
      }

      if multiSelect and selectedValues[name] == nil then
        selectedValues[name] = false
      end

      optionsByName[name] = option
      optionList[#optionList + 1] = option
      return option
    end
    local setOpen = function(open)
      if isOpen == open then
        return
      end

      if not dropdownPopup then
        dropdownPopup = createDropdownPopup()
      end

      if open then
        if not dropdownPopup.OpenDropdown(onPopupClosed) then
          return
        end

        dropdownPopup.SetHolder(selectorFrame)
        dropdownPopup.SetMultiSelect(multiSelect)
        dropdownPopup.SetOnClicked(onOptionClicked)
        dropdownPopup.SetOptions(optionList)
      else
        dropdownPopup.CloseDropdown()
      end

      setOpenState(open)
    end
    local findOption = function(key, index)
      if index and type(key) == "boolean" then
        return key == true and optionList[index]
      end

      return if type(key) == "number" then optionList[key] else optionsByName[tostring(key)]
    end
    local selectOption = function(option)
      option.Selected = true

      if multiSelect then
        selectedValues[option.Name] = true
      else
        selectedOption = option
      end
    end
    local applyDefault = function(...)
      local option = findOption(...)

      if option then
        selectOption(option)
      elseif multiSelect and type(...) == "string" then
        pendingSelected[select(1, ...)] = true
      end
    end
    local applyDefaults = function()
      if not default then
        return
      end

      for index = 1, (multiSelect and #default or 1) do
        applyDefault(default[index], index)
      end
    end
    local removeOption = function(option)
      local index = table.find(optionList, option)

      if index then
        table.remove(optionList, index)
      end

      if option.Instance then
        option.Instance:Destroy()
      end

      optionsByName[option.Name] = nil
    end
    local isOptionSelected = function(option)
      if multiSelect then
        local name = option.Name
        return (selectedValues[name] or pendingSelected[name]) == true
      else
        return selectedOption and selectedOption.Name == option.Name
      end
    end

    dropdown.ADD_DROPDOWN_OPTION = function(option)
      if type(option) == "table" then
        for index = 1, #option do
          dropdown:Add(option[index])
        end

        return nil
      end

      local newOption = createOption(option)

      if newOption then
        if dropdown.Opened then
          dropdownPopup.CreateOptionTemplate(newOption, true)
        end

        if isOptionSelected(newOption) then
          selectOption(newOption)

          if newOption.Instance then
            dropdownPopup.SetOptionValue(newOption, newOption.Selected)
          end
        end

        scheduleCommit()
      end
    end

    dropdown.REMOVE_DROPDOWN_OPTION = function(name)
      local option = optionsByName[tostring(name)]
      if option then
        removeOption(option)
      end
    end

    dropdown.CLEAR_DROPDOWN = function()
      for index = #optionList, 1, -1 do
        local option = optionList[index]
        if option.Instance then
          option.Instance:Destroy()
        end

        optionsByName[option.Name] = nil
        optionList[index] = nil
      end

      if dropdown.Opened then
        dropdownPopup.Clear()
      end
    end

    do
      if options then
        for index = 1, #options do
          createOption(options[index])
        end
      end

      if type(default) == "table" then
        applyDefaults()
      elseif type(default) == "string" or type(default) == "number" then
        local defaultOption = findOption(default)

        if defaultOption then
          selectOption(defaultOption)
        end
      end

      if multiSelect then
        local names = getSelectedNames()
        task.defer(fireCallbacks, callbacks, selectedValues)
        updateDisplayText(names)
      else
        local selected = selectedOption
        local selectedName = selected and selected.Name or ""
        task.defer(fireCallbacks, callbacks, selectedName)
        updateDisplayText(selectedName)
      end
    end

    connect(button.Activated, function()
      setOpen(not isOpen)
    end)

    return dropdown
  end

  function Tab:Destroy()
    assert(type(self) == "table" and self.IS_A_TAB, `"Tab.Destroy". {tostring(self)} is not a tab`)
    if self.IS_DESTROYED then
      return
    end
    local index = table.find(tabs, self)
    assert(index, `"Tab.Destroy". failed to destroy '{self.Title}'`)

    table.remove(tabs, index)

    for key, element in tabElements[self] do
      element:Destroy()
    end

    tabThemes[self]:destroy()

    tabElements[self] = nil
    tabThemes[self] = nil

    setmetatable(self, nil)
  end

  function Tab:SetVisible(visible)
    assert(
      type(visible) == "boolean",
      `"Tab.SetVisible[param 1]". 'boolean' extected, got {typeof(visible)}`
    )

    for key, element in tabElements[self] do
      element.Visible = visible
    end
  end

  function Tab:Select()
    if selectedTab == self then
      return nil
    end

    if selectedTab then
      tabControllers[selectedTab].Unselect()
    end

    selectedTab = self
    tabControllers[selectedTab].Select()
  end

  function BaseElement:SetTitle(title)
    assert(type(title) == "string", `"Option.SetTitle". 'string' expected, got {typeof(title)}`)
    assert(
      self.TITLE_LABEL,
      `"Option.SetTitle". cannot change this option name {self.KIND}:{self.Title}`
    )

    self.TITLE_LABEL.Text = title
    self.Title = title
    return self
  end

  function BaseElement:SetDescription(description)
    assert(
      description == nil or type(description) == "string",
      `"Option.SetDescription". 'string', or 'nil' expected, got {typeof(description)}`
    )
    assert(
      self.DESCRIPTION_LABEL,
      `"Option.SetDescription". cannot change this option description {self.KIND}:{self.Title}`
    )

    self.DESCRIPTION_LABEL.Text = description
    self.Description = description
    return self
  end

  function BaseElement:SetVisible(visible)
    assert(
      typeof(self.VISIBLE_ELEMENT) == "Instance",
      `"Option.SetVisible". cannot change this option visibility {self.KIND}:{self.Title}`
    )
    assert(
      type(visible) == "boolean",
      `"Option.SetVisible". 'boolean' expected, got {typeof(visible)}`
    )

    self.VISIBLE_ELEMENT.Visible = visible
  end

  function BaseElement:Destroy()
    assert(
      typeof(self.DESTROY_ELEMENT) == "Instance",
      `"Option.Destroy". cannot destroy this option {self.KIND}:{self.Title}`
    )

    self.DESTROY_ELEMENT:Destroy()
    setmetatable(self, nil)

    self.Destroyed = true
  end

  function BaseElement:AddCallback(callback)
    assert(self.CALLBACKS, '"Option.AddCallback". cannot add callback to this option.')
    assert(
      type(callback) == "function",
      `"Option.AddCallback[param 1]". 'function' expected, got {typeof(callback)}`
    )

    table.insert(self.CALLBACKS, callback)
    return self
  end

  BaseElement.NewCallback = BaseElement.AddCallback
  BaseElement.SetContent = BaseElement.SetDescription
  BaseElement.SetDesc = BaseElement.SetDescription

  function Minimizer:CreateMobileMinimizer(properties)
    local minimizeButton = createInstance("ImageButton", ScreenGui, {
      Size = UDim2.fromOffset(35, 35),
      Position = UDim2.fromScale(0.17, 0.28),
      AnchorPoint = Vector2.new(0.5, 0.5),
      AutoButtonColor = false,
      ThemeTag = {
        BackgroundColor3 = "Colors.Buttons.Default",
      },
    })

    connect(minimizeButton.Activated, function()
      Window:Minimize()
    end)

    properties.Elements = {}

    if properties.Corner then
      properties.Elements.Corner = properties.Corner
      properties.Corner = nil
    end

    if properties.Stroke then
      properties.Elements.Stroke = properties.Stroke
      properties.Stroke = nil
    end

    Utils.Draggable(minimizeButton, uiScaleObject, 0.5)
    Utils.SetProperties(minimizeButton, properties)

    return minimizeButton
  end

  function Minimizer:SetKeyCode(keyCode)
    assert(
      isValidKeyCode(keyCode),
      `"Minimizer.SetKeyCode[param 1]". 'KeyCode' expected, got {typeof(keyCode)}`
    )

    self.KeyCode = keyCode
  end

  function Window:SelectTab(tabOrIndex)
    local tab = type(tabOrIndex) == "number" and tabs[tabOrIndex]

    if type(tabOrIndex) == "table" and tabOrIndex.IS_A_TAB then
      tab = tabOrIndex
    end

    if tab then
      tab:Select()
    elseif not tab then
      assert(
        type(tabOrIndex) == "number",
        `"Window.SelectTab" number or tab expected, got {typeof(tabOrIndex)}`
      )
      assert(
        tabOrIndex > 0,
        `"Window.SelectTab" the number must be greater than 0, value: {tabOrIndex}`
      )
      assert(
        tabOrIndex == math.floor(tabOrIndex),
        `"Winow.SelectTab" floor number expected, got {tabOrIndex}`
      )

      self.SelectedTab = tabOrIndex
    end
  end

  function Window:Minimize()
    windowFrame.Visible = not windowFrame.Visible
  end

  function Window:MakeTab(config)
    local title = config[1] or config.Name or config.Title
    local icon = config[2] or config.Icon or config.Image

    assert(type(title) == "string", `"Tab.Title" 'string' expected, got {typeof(title)}`)
    assert(
      icon == nil or type(icon) == "string",
      `"Tab.Icon" 'string' expected, got {typeof(icon)}`
    )

    local tab = setmetatable({
      Selected = self.SelectedTab == #tabs + 1,
      Icon = Library:GetIconByName(icon),
      Title = title,

      Parent = self,
      IS_A_TAB = true,
    }, Tab)

    local elements = self:GetElements()
    local tabsContainer = elements.TabsContainer
    local containerHolder = elements.ContainerHolder

    local tabButton, container, indicator = createTabButton(self, tab, tabsContainer)

    local showTween = createTween(container, "Size", UDim2.new(1, 0, 1, 0), 0.3)
    local hiddenSize = UDim2.new(1, 0, 1, 150)

    local fadeDuration = 0.45

    local selectTweens = {
      createTween(indicator, "BackgroundTransparency", 0, fadeDuration),
      createTween(indicator, "Size", UDim2.fromOffset(4, 13), fadeDuration),
    }

    local unselectTweens = {
      createTween(indicator, "BackgroundTransparency", 1, fadeDuration),
      createTween(indicator, "Size", UDim2.fromOffset(4, 4), fadeDuration),
    }

    local themeTracker = rootTracker:new()
    tabThemes[tab] = themeTracker
    local playAll = function(tweens)
      for index = 1, #tweens do
        tweens[index]:Play()
      end
    end
    local selectTabUi = function()
      playAll(selectTweens)
      tab.Selected = true
      themeTracker:changeRendering(true)
      themeTracker:update()
      container.Parent = containerHolder
      container.Size = hiddenSize
      showTween:Play()
    end
    local unselectTabUi = function()
      playAll(unselectTweens)
      tab.Selected = false
      container.Parent = nil
      themeTracker:changeRendering(false)
    end

    tabControllers[tab] = table.freeze({
      Unselect = unselectTabUi,
      Select = selectTabUi,
    })

    tabElements[tab] = table.freeze({
      SelectTabButton = tabButton,
      Container = container,
    })

    table.insert(tabs, tab)

    connect(tabButton.Activated, function()
      tab:Select()
    end)

    if tab.Selected then
      tab:Select()
    end

    return tab
  end

  function Window:StartWindow(refs)
    local minimizeButton = refs.MinimizeButton
    local mainFrame = refs.MainFrame
    local resizers = refs.Resizers
    local topBar = refs.TopBar

    local subTitleLabel = refs.SubTitle
    local titleLabel = refs.Title

    dropdownsContainer = refs.Dropdowns
    windowFrame = refs.MainFrame
    uiScaleObject = refs.UIScale
    flags = refs.Flags

    local normalSize = mainFrame.Size
    local nextMinimizeTime = 0

    function Window:MinimizeButton()
      if (tick() - nextMinimizeTime) < 0 then
        return false
      end

      if self.Minimized then
        minimizeButton.Image = "rbxassetid://10734896206"
        createTween(mainFrame, "Size", normalSize, 0.25):Play()
      else
        normalSize = mainFrame.Size
        minimizeButton.Image = "rbxassetid://10734924532"
        createTween(
          mainFrame,
          "Size",
          UDim2.fromOffset(mainFrame.Size.X.Offset, topBar.Size.Y.Offset),
          0.25
        ):Play()
      end

      for key, resizer in resizers do
        resizer.Visible = self.Minimized
      end

      self.Minimized = not self.Minimized
      nextMinimizeTime = tick() + 0.5

      return true
    end

    function Window:GetTitle()
      return titleLabel.Text
    end

    function Window:GetSubTitle()
      return subTitleLabel.Text
    end

    function Window:SetTitle(title)
      assert(type(title) == "string", `"Window.SetTitle". 'string' expected, got {typeof(title)}`)
      assert(#title > 0, "\"Window.SetTitle\". the new 'Title' is too short.")

      titleLabel.Text = title
    end

    function Window:SetSubTitle(subTitle)
      assert(
        type(subTitle) == "string",
        `"Window.SetSubTitle". 'string' expected, got {typeof(subTitle)}`
      )
      assert(#subTitle > 0, "\"Window.SetSubTitle\". the new 'SubTitle' is too short.")

      subTitleLabel.Text = subTitle
    end

    notificationHolder = createInstance("Frame", ScreenGui, {
      Size = UDim2.new(0, 280, 1, 0),
      Position = UDim2.fromScale(1, 0),
      AnchorPoint = Vector2.new(1, 0),
      BackgroundTransparency = 1,
      Elements = {
        Padding = {
          PaddingBottom = UDim.new(0, 20),
        },
        ListLayout = {
          HorizontalAlignment = Enum.HorizontalAlignment.Center,
          VerticalAlignment = Enum.VerticalAlignment.Bottom,
          SortOrder = Enum.SortOrder.LayoutOrder,
          Padding = UDim.new(0, 20),
        },
      },
    })

    dialogOverlay = createInstance("TextButton", "OutBox", {
      Size = UDim2.fromScale(1, 1),
      BackgroundTransparency = 0.3,
      AutoButtonColor = false,
      Text = "",
      ThemeTag = {
        BackgroundColor3 = "Colors.Buttons.Default",
      },
      Childs = {
        mainFrame:FindFirstChildOfClass("UICorner"):Clone(),
        createInstance("Frame", "Template", {
          Size = UDim2.new(0.35, 60, 0.20, 80),
          Position = UDim2.fromScale(0.5, 0.5),
          AnchorPoint = Vector2.new(0.5, 0.5),
          Active = true,
          Elements = {
            Corner = UDim.new(0, 6),
            Gradient = {
              Rotation = 45,
              ThemeTag = {
                Color = "Colors.Background",
              },
            },
          },
          Childs = {
            createInstance("TextLabel", "Title", {
              Size = UDim2.new(1, -20, 0, 20),
              TextTruncate = Enum.TextTruncate.AtEnd,
              TextSize = 15,
              Position = UDim2.new(0.5, 0, 0, 28),
              AnchorPoint = Vector2.new(0.5, 0),
              BackgroundTransparency = 1,
              ThemeTag = {
                Font = "Font.ExtraBold",
                TextColor3 = "Colors.Text.Default",
              },
            }),
            createInstance("TextLabel", "Description", {
              Position = UDim2.new(0.5, 0, 0, 46),
              Size = UDim2.new(1, -20, 0, 0),
              AnchorPoint = Vector2.new(0.5, 0),
              TextWrapped = true,
              TextSize = 11,
              AutomaticSize = Enum.AutomaticSize.Y,
              BackgroundTransparency = 1,
              ThemeTag = {
                TextColor3 = "Colors.Text.Darker",
                Font = "Font.Medium",
              },
            }),
            createInstance("Frame", "Options", {
              Size = UDim2.new(1, -20, 0.15, 18),
              Position = UDim2.new(0.5, 0, 1, -10),
              AnchorPoint = Vector2.new(0.5, 1),
              BackgroundTransparency = 1,
              Elements = {
                Padding = {
                  PaddingLeft = UDim.new(0, 10),
                  PaddingRight = UDim.new(0, 10),
                  PaddingBottom = UDim.new(0, 30),
                  PaddingTop = UDim.new(0, 30),
                },
                ListLayout = {
                  HorizontalAlignment = Enum.HorizontalAlignment.Right,
                  VerticalAlignment = Enum.VerticalAlignment.Center,
                  FillDirection = Enum.FillDirection.Horizontal,
                },
              },
            }),
          },
        }),
      },
    })

    dialogOverlay.Template:SetAttribute("OriginalSize", dialogOverlay.Template.Size)

    connect(dialogOverlay.Activated, function()
      if activeDialog ~= nil and not activeDialog.Closing and not activeDialog.Closed then
        activeDialog:Close()
      end
    end)

    Window.StartWindow = nil
  end

  function Window:DeleteFlags()
    return flags()
  end

  function Window:SetFlag(name, value)
    assert(
      type(name) == "string",
      `"Window.SetFlag[param 1]". 'string' expected, got {typeof(name)}`
    )

    if flagValueTypes[typeof(value)] ~= true then
      local allowedTypes = {}

      for typeName, isAllowed in flagValueTypes do
        table.insert(allowedTypes, typeName)
      end

      return error(
        `"Window.SetFlag[param 2]". '{table.concat(allowedTypes, "', '")}' expected, got {typeof(
          value
        )}`,
        2
      )
    end

    flags[name] = value
  end

  function Window:GetFlag(name)
    return flags[name]
  end

  function Window:ReadFile(path)
    assert(
      type(path) == "string",
      `"Window.ReadFile[param 1]". 'string' expected, got {typeof(path)}`
    )
    path = `{self.ScriptFolder}/{path}`

    if readFile ~= nil and (isfile == nil or not isfile(path)) then
      return readFile(path)
    end
  end

  function Window:WriteFile(path, content)
    assert(
      type(path) == "string",
      `"Window.WriteFile[param 1]". 'string' expected, got {typeof(path)}`
    )
    path = `{self.ScriptFolder}/{path}`

    if content ~= nil and type(content) ~= "string" then
      error(`"Window.WriteFile[param 2]". 'string', or 'nil' expected, got {typeof(content)}`, 2)
    end

    if content == nil then
      if deleteFile ~= nil then
        deleteFile(`{self.ScriptFolder}/{path}`)
        return true
      end
    else
      if writeFile ~= nil then
        saveFile(`{self.ScriptFolder}/{path}`)
        return true
      end
    end

    return false
  end

  function Window:NewMinimizer(config)
    local keyCode = type(config) == "table" and (config[1] or config.KeyCode) or config

    if not isValidKeyCode(keyCode) then
      error(`"Window.NewMinimizer.KeyCode". 'KeyCode' expected, got {typeof(keyCode)}`, 2)
    end

    local minimizer = setmetatable({
      KeyCode = keyCode,
    }, Minimizer)

    connect(UserInputService.InputBegan, function(input)
      if input.KeyCode == minimizer.KeyCode then
        Window:Minimize()
      end
    end)

    return minimizer
  end

  function Window:Dialog(config)
    if self.Minimized then
      while not self:MinimizeButton() do
        task.wait()
      end
    end

    if activeDialog then
      activeDialog:Close(true)
    end

    local title = config.Title or config.Name
    local content = config.Content or config.Description
    local options = config.Options

    assert(type(title) == "string", `"Window.Dialog.Title". 'string' expected, got {typeof(title)}`)
    assert(
      type(content) == "string",
      `"Window.Dialog.Content". 'string' expected, got {typeof(content)}`
    )
    assert(
      type(options) == "table",
      `"Window.Dialog.Options". 'table' expected, got {typeof(options)}`
    )
    assert(#options > 0, '"Window.Dialog.Options". requires one or more options.')
    local openDialog = function()
      local template = dialogOverlay.Template
      local descriptionLabel = template.Description
      local titleLabel = template.Title

      local originalSize = template:GetAttribute("OriginalSize")
      local startSize = UDim2.new(
        originalSize.X.Scale * 1.2,
        originalSize.X.Offset,
        originalSize.Y.Scale * 1.2,
        originalSize.Y.Offset
      )

      template.Size = startSize
      dialogOverlay.Parent = windowFrame
      descriptionLabel.Text = content
      titleLabel.Text = title

      createTween(template, "Size", originalSize, 0.3):Play()

      local dialog = ElementClasses.Dialog.new(descriptionLabel, titleLabel)
      dialog.NEW_SIZE = startSize
      dialog.TEMPLATE = template

      for index, child in template.Options:GetChildren() do
        if child:IsA("GuiObject") then
          child:Destroy()
        end
      end

      for index = #options, 1, -1 do
        dialog:NewOption(options[index])
      end

      return dialog
    end

    activeDialog = openDialog()
    return activeDialog
  end

  function Window:SetNotifyDefaultIcon(iconId)
    assert(
      type(iconId) == "string",
      `"Window.SetNotifyDefaultIcon[param 1]". 'string' expected, got {typeof(iconId)}`
    )

    defaultNotifyIcon = iconId
  end

  function Window:Notify(config)
    if type(config) ~= "table" then
      config = {}
    end

    local title = config[1] or config.Name or config.Title
    local content = config[2] or config.Content
    local icon = config[3] or config.Icon or config.Image
    local duration = config[4] or config.Duration or config.Countdown or config.Time

    if self.NOTIFICATION_GROUP then
      if duration == nil then
        duration = self.Duration
      end
      if content == nil then
        content = self.Content
      end
      if title == nil then
        title = self.Title
      end
      if icon == nil then
        icon = self.Icon
      end
    end

    assert(type(title) == "string", `"Window.Notify.Title". 'string' expected, got {typeof(title)}`)
    assert(
      type(content) == "string",
      `"Window.Notify.Content". 'string' expected, got {typeof(title)}`
    )
    assert(
      icon == nil or type(icon) == "string",
      `"Window.Notify.Icon". 'nil' or 'string' expected, got {typeof(icon)}`
    )

    if duration ~= nil and type(duration) ~= "number" then
      error(`"Window.Notify.Time". 'number', or 'nil' expected, got {typeof(duration)}`, 2)
    elseif duration == nil then
      duration = 5
    end

    local holder = createInstance("Frame", "Notification", notificationHolder, {
      Size = UDim2.new(0.85, 0, 0, 60),
      BackgroundTransparency = 1,
      AutomaticSize = Enum.AutomaticSize.Y,
    })

    local button = createInstance("TextButton", holder, {
      AutomaticSize = Enum.AutomaticSize.Y,
      Size = UDim2.fromScale(1, 1),
      AutoButtonColor = false,
      Text = "",
      ThemeTag = {
        BackgroundTransparency = "BackgroundTransparency",
      },
      Elements = {
        Corner = UDim.new(0, 9),
        Gradient = {
          Rotation = 45,
          ThemeTag = {
            Color = "Colors.Background",
          },
        },
      },
    })

    local notificationScale = createInstance("UIScale", holder)

    local textHolder = createInstance("Frame", "Holder", button, {
      AutomaticSize = Enum.AutomaticSize.Y,
      BackgroundTransparency = 1,
      Size = UDim2.fromScale(1, 1),
      Elements = {
        ListLayout = {
          SortOrder = Enum.SortOrder.LayoutOrder,
          VerticalAlignment = Enum.VerticalAlignment.Center,
          Padding = UDim.new(0, 4),
        },
        Padding = {
          PaddingBottom = UDim.new(0, 8),
          PaddingTop = UDim.new(0, 8),
          PaddingLeft = UDim.new(0, 40),
        },
      },
    })

    local titleLabel = createInstance("TextLabel", textHolder, {
      Size = UDim2.new(1, 0, 0, 20),
      TextTruncate = Enum.TextTruncate.AtEnd,
      TextXAlignment = Enum.TextXAlignment.Left,
      TextYAlignment = Enum.TextYAlignment.Bottom,
      BackgroundTransparency = 1,
      TextSize = 14,
      ThemeTag = {
        TextColor3 = "Colors.Text.Default",
        Font = "Font.Bold",
      },
    })

    local contentLabel = createInstance("TextLabel", textHolder, {
      Size = UDim2.new(1, 0, 0, 20),
      TextXAlignment = Enum.TextXAlignment.Left,
      TextYAlignment = Enum.TextYAlignment.Top,
      AutomaticSize = Enum.AutomaticSize.Y,
      BackgroundTransparency = 1,
      TextWrapped = true,
      TextSize = 12,
      ThemeTag = {
        TextColor3 = "Colors.Text.Dark",
        Font = "Font.Normal",
      },
    })

    local iconImage = createInstance("ImageLabel", button, {
      Size = UDim2.fromOffset(24, 24),
      Position = UDim2.new(0, 8, 0.5, 0),
      AnchorPoint = Vector2.new(0, 0.5),
      BackgroundTransparency = 1,
      ThemeTag = {
        ImageColor3 = "Colors.Icons",
      },
    })

    local timerLabel = createInstance("TextLabel", button, {
      Size = UDim2.new(0, 40, 0, 16),
      Position = UDim2.new(1, -10, 0, 8),
      AnchorPoint = Vector2.new(1, 0),
      BackgroundTransparency = 1,
      TextSize = 10,
      ThemeTag = {
        TextColor3 = "Colors.Text.Darker",
        Font = "Font.Normal",
      },
    })

    local isHovered = false

    local pressTween = createTween(notificationScale, "Scale", 1.22, 0.35)
    local releaseTween = createTween(notificationScale, "Scale", 1.00, 0.35)

    local notification = setmetatable({
      TITLE_LABEL = titleLabel,
      DESCRIPTION_LABEL = contentLabel,
      VISIBLE_ELEMENT = holder,
      DESTROY_ELEMENT = holder,
      NOTIFICATION = button,

      Kind = "Notification",
      Closed = false,
      Parent = self,
    }, BaseElement)

    function notification:Close()
      if self.Closed == true then
        return
      end

      self:Destroy()
      self.Closed = true

      local slideOutTween = createTween(button, "Position", UDim2.fromScale(3, 0), 0.8)
      slideOutTween:Play()
      slideOutTween.Completed:Wait()
      holder:Destroy()
    end
    local showNotification = function()
      icon = Library:GetIconByName(icon or defaultNotifyIcon)
      iconImage.Image = icon

      if not isAssetId(icon) then
        iconImage.Visible = false
        textHolder.UIPadding.PaddingLeft = UDim.new(0, 15)
      end

      button.Position = UDim2.fromScale(3, 0)
      createTween(button, "Position", UDim2.fromScale(0, 0), 0.35):Play()

      titleLabel.Text = title
      contentLabel.Text = content

      local mouseLeave = button.MouseLeave

      while duration > 0 do
        timerLabel.Text = formatTime(duration)
        if isHovered == true then
          mouseLeave:Wait()
        end
        duration -= task.wait()
      end

      notification:Close()
    end

    connect(button.MouseButton1Down, function()
      pressTween:Play()
      isHovered = true
    end)
    connect(button.MouseLeave, function()
      releaseTween:Play()
      isHovered = false
    end)

    task.defer(showNotification)

    return notification
  end

  function Window:NewNotifyGroup(config)
    local title = config[1] or config.Name or config.Title
    local content = config[2] or config.Content
    local icon = config[3] or config.Icon or config.Image
    local duration = config[4] or config.Duration or config.Countdown or config.Time

    if title ~= nil and type(title) ~= "string" then
      error(`"Window.NewNotifyGroup.Title". 'string', or 'nil' expected, got {typeof(title)}`, 2)
    end

    if content ~= nil and type(content) ~= "string" then
      error(
        `"Window.NewNotifyGroup.Content". 'string', or 'nil' expected, got {typeof(content)}`,
        2
      )
    end

    if icon ~= nil and type(icon) ~= "string" then
      error(`"Window.NewNotifyGroup.Icon". 'string', or 'nil' expected, got {typeof(icon)}`, 2)
    end

    if duration ~= nil and type(duration) ~= "number" then
      error(`"Window.NewNotifyGroup.Time". 'number', or 'nil' expected, got {typeof(duration)}`, 2)
    end

    return {
      NOTIFICATION_GROUP = true,
      Notify = Window.Notify,

      Duration = duration,
      Content = content,
      Title = title,
      Icon = icon,
    }
  end

  function Window:GetTabByTitle(title)
    assert(
      type(title) == "string",
      `"Window.GetTabByTitle[param 1]". 'string' expected, got {typeof(title)}`
    )

    for index = 1, #tabs do
      if tabs[index].Title == title then
        return tabs[index]
      end
    end
  end

  Window.NewNotificationGroup = Window.NewNotifyGroup
  Window.SetDefaultNotifyIcon = SetNotifyDefaultIcon
  Window.GetTabByName = Window.GetTabByTitle
  Window.Notificafion = Window.Notify

  Classes.Window = Window
end
local createTabContainers = function(window, topBar)
  local topBarHeight = topBar.Size.Y.Offset
  local tabsSize = UDim2.new(0, window.TabSize or Library.Default.TabSize, 1, -topBarHeight)
  local containersSize = UDim2.new(1, -tabsSize.X.Offset, 1, -topBarHeight)

  local tabsScroll = createInstance("ScrollingFrame", "TabsScroll", {
    AutomaticCanvasSize = Enum.AutomaticSize.Y,
    ScrollingDirection = Enum.ScrollingDirection.Y,
    Position = UDim2.new(0, 0, 1, 0),
    AnchorPoint = Vector2.new(0, 1),
    ScrollBarThickness = 2.2,
    BackgroundTransparency = 1,
    ScrollBarImageTransparency = 0.2,
    CanvasSize = UDim2.new(),
    BorderSizePixel = 0,
    Size = tabsSize,
    ThemeTag = {
      ScrollBarImageColor3 = "Colors.ScrollBar",
    },
    Elements = {
      Padding = {
        PaddingLeft = UDim.new(0, 10),
        PaddingRight = UDim.new(0, 10),
        PaddingTop = UDim.new(0, 10),
        PaddingBottom = UDim.new(0, 10),
      },
      ListLayout = {
        Padding = UDim.new(0, 5),
      },
    },
  })

  local containersFrame = createInstance("Frame", "Containers", {
    Size = containersSize,
    AnchorPoint = Vector2.new(1, 1),
    Position = UDim2.new(1, 0, 1, 0),
    BackgroundTransparency = 1,
    ClipsDescendants = true,
  })

  return tabsScroll, containersFrame
end

function Library:GetIconByName(name)
  if name == nil then
    return
  end
  assert(name, `"Library.GetIconByName". 'string' expected, got {typeof(name)}`)

  if isAssetId(name) or #name == 0 then
    return name
  end

  local normalizedName = normalizeSearchText(name)

  if self.Icons[normalizedName] then
    return "rbxassetid://" .. self.Icons[normalizedName]
  end

  for iconName, iconId in self.Icons do
    if iconName:find(normalizedName, 1, true) then
      return "rbxassetid://" .. iconId
    end
  end
end

function Library:IsValidTheme(themeName)
  assert(
    type(themeName) == "string",
    `"Library.IsValidTheme". string extected, got {typeof(themeName)}`
  )

  return self.Themes[themeName] ~= nil
end

function Library:GetThemes()
  local names = {}
  for name, theme in self.Themes do
    table.insert(names, name)
  end
  return names
end

function Library:GetTheme(themeName)
  assert(
    themeName == nil or type(themeName) == "string",
    `"Library.GetTheme". 'string' expected, got {typeof(themeName)}`
  )

  if themeName == nil then
    return self.CurrentTheme
  end

  local theme = self.Themes[themeName]
  assert(theme ~= nil, `"Library.GetTheme". theme not found: {themeName}`)
  return theme
end

function Library:SetTheme(themeName)
  assert(
    type(themeName) == "string",
    `"Library.SetTheme". string extected, got {typeof(themeName)}`
  )
  local theme = self.Themes[themeName]
  assert(theme, `"Library.SetTheme". theme not found: {themeName}`)

  self.CurrentTheme = theme
  self.WindowSettings.SelectedTheme = theme.Name

  rootTracker:update()
end

function Library:SetUIScale(scale)
  local minScale = Constants.MIN_SCALE
  local maxScale = Constants.MAX_SCALE

  assert(type(scale) == "number", `"Library.SetUIScale". 'number' expected, got {typeof(scale)}`)
  assert(
    scale >= minScale and scale <= maxScale,
    `"Library.SetUIScale". Min Scale: {minScale}, Max Scale: {maxScale}`
  )

  ScreenGui.Scale.Scale = scaleByViewport(scale)
end

function Library:GetMaxScale()
  return Constants.MAX_SCALE
end

function Library:GetMinScale()
  return Constants.MIN_SCALE
end

function Library:GetCurrentTheme()
  if not self.LOADED_UI_LIBRARY then
    return error("failed to get current theme: UI is not loaded", 2)
  end
  return self.CurrentTheme
end

function Library:Destroy()
  for index, connection in self.Connections do
    connection:Disconnect()
  end

  if ScreenGui and ScreenGui:GetAttribute("UID") == self.SCREENGUI_UID then
    pcall(ScreenGui.Destroy, ScreenGui)
  end
end

function Library:MakeWindow(config)
  if self.LOADED_UI_LIBRARY then
    return error("you can create only 1 Window", 2)
  end

  local uid = math.random()
  ScreenGui:SetAttribute("UID", uid)
  self.SCREENGUI_UID = uid
  ScreenGui:ClearAllChildren()

  local scale = createInstance("UIScale", "Scale", ScreenGui, {
    Scale = scaleByViewport(1),
  })

  local windowInfo = {
    Title = config[1] or config.Name or config.Title,
    SubTitle = config[2] or config.SubName or config.SubTitle,
    ScriptFolder = config[3] or config.ScriptFolder or config.FolderName,
  }

  assert(
    type(windowInfo.Title) == "string",
    `"Window.Title". 'string' expected, got {typeof(windowInfo.Title)}`
  )
  assert(
    type(windowInfo.SubTitle) == "string",
    `"Window.SubTitle". 'string' expected, got {typeof(windowInfo.SubTitle)}`
  )

  if windowInfo.ScriptFolder ~= nil and type(windowInfo.ScriptFolder) ~= "string" then
    return error(
      `"Window.ScriptFolder". 'string', or nil expected, got {typeof(windowInfo.ScriptFolder)}`,
      2
    )
  end

  if windowInfo.ScriptFolder ~= nil and string.find(windowInfo.ScriptFolder, "/") then
    return error('"Window.ScriptFolder" is not valid, unexpected char "/"', 2)
  end

  local settings = (function()
    local scriptFolder = windowInfo.ScriptFolder
    local isSavePending = false

    local success, data = pcall(function()
      return scriptFolder
        and HttpService:JSONDecode(readFile(`{scriptFolder}/LibrarySettings.json`))
    end)

    if type(data) ~= "table" then
      data = {}
    end
    local saveSettings = function()
      isSavePending = false

      return pcall(function()
        return saveFile(`{scriptFolder}/LibrarySettings.json`, HttpService:JSONEncode(data))
      end)
    end
    local setSetting = function(proxy, key, value)
      rawset(data, key, value)

      if scriptFolder and not isSavePending then
        isSavePending = true
        task.delay(0.5, saveSettings)
      end
    end

    return setmetatable({}, {
      __newindex = setSetting,
      __index = data,
    })
  end)()

  local flagStore = (function()
    local scriptFolder = windowInfo.ScriptFolder
    local isSavePending = false

    local success, data = pcall(function()
      return scriptFolder and HttpService:JSONDecode(readFile(`{scriptFolder}/ScriptFlags.json`))
    end)

    if type(data) ~= "table" then
      data = {}
    end
    local saveFlags = function()
      isSavePending = false

      return pcall(function()
        saveFile(`{scriptFolder}/ScriptFlags.json`, HttpService:JSONEncode(data))
      end)
    end
    local setFlagValue = function(proxy, key, value)
      rawset(data, key, value)

      if scriptFolder and not isSavePending then
        isSavePending = true
        task.delay(0.5, saveFlags)
      end
    end
    local clearFlags = function()
      table.clear(data)
      return pcall(function()
        return scriptFolder and deleteFile(`{scriptFolder}/ScriptFlags.json`)
      end)
    end

    return setmetatable({}, {
      __newindex = setFlagValue,
      __call = clearFlags,
      __index = data,
    })
  end)()

  self.ThemesObjects = rootTracker
  self.WindowSettings = settings
  self.Flags = flagStore

  self.Icons = (function()
    local scriptFolder = windowInfo.ScriptFolder

    local success, icons = pcall(function()
      return loadstring(readFile(`{scriptFolder}/Icons.lua`))()
    end)

    if success and type(icons) == "table" then
      return icons
    end

    local baseUrl = `https://raw.githubusercontent.com/{self.Information.GitHubOwner}`
    local iconsUrl = `{baseUrl}/Library/refs/heads/main/redz-V5-remake/Utils/Icons.lua`
    local downloadedSource
    local cacheIcons = function()
      return saveFile(`{scriptFolder}/Icons.lua`, downloadedSource)
    end

    local fetchSuccess, fetchedIcons = pcall(function()
      downloadedSource = game:HttpGet(iconsUrl)
      return loadstring(downloadedSource)()
    end)

    if fetchSuccess and type(fetchedIcons) == "table" then
      if type(downloadedSource) == "string" then
        pcall(cacheIcons)
      end

      return fetchedIcons
    end

    return {}
  end)()

  if type(settings.SelectedTheme) == "string" and self:IsValidTheme(settings.SelectedTheme) then
    self:SetTheme(settings.SelectedTheme)
  else
    self:SetTheme(self.Default.Theme)
  end

  self.LOADED_UI_LIBRARY = true

  local uiSize = self.Default.UISize

  if settings and type(settings.UISize) == "table" then
    local width, height = unpack(settings.UISize)

    if type(width) == "number" and type(height) == "number" then
      local screenSize = ScreenGui.AbsoluteSize
      width = math.clamp(width, 430, 1000)
      height = math.clamp(height, 200, 500)
      uiSize = UDim2.fromOffset(width, height)
    end
  end

  local mainWindow = createInstance("Frame", "Window", ScreenGui, {
    Position = UDim2.new(0.5, -uiSize.X.Offset / 2, 0.5, -uiSize.Y.Offset / 2),
    Active = true,
    Size = uiSize,
    ThemeTag = {
      BackgroundTransparency = "BackgroundTransparency",
    },
    Elements = {
      Corner = UDim.new(0, 8),
      Gradient = {
        Rotation = 45,
        ThemeTag = {
          Color = "Colors.Background",
        },
      },
    },
  })

  connect(mainWindow.Destroying, function()
    self:Destroy()
  end)

  connect(ScreenGui:GetAttributeChangedSignal("UID"), function()
    self:Destroy()
    mainWindow:Destroy()
  end)

  Utils.Draggable(mainWindow, scale, 0.5)

  local components = createInstance("Folder", "Components", mainWindow)
  local dropdowns = createInstance("Folder", "Dropdowns", ScreenGui)

  local topBar = createInstance("Frame", "TopBar", components, {
    Size = UDim2.new(1, 0, 0, 28),
    BackgroundTransparency = 1,
  })

  local titleLabel = createInstance("TextLabel", "Title", topBar, {
    TextXAlignment = Enum.TextXAlignment.Left,
    AutomaticSize = Enum.AutomaticSize.XY,
    Position = UDim2.new(0, 15, 0.5, 0),
    AnchorPoint = Vector2.new(0, 0.5),
    Text = windowInfo.Title,
    TextSize = 12,
    BackgroundTransparency = 1,
    ThemeTag = {
      TextColor3 = "Colors.Text.Default",
      Font = "Font.Bold",
    },
    Childs = {
      createInstance("TextLabel", "SubTitle", {
        Size = UDim2.fromScale(0, 1),
        AutomaticSize = "X",
        AnchorPoint = Vector2.new(0, 1),
        Position = UDim2.new(1, 5, 0.9),
        Text = windowInfo.SubTitle,
        BackgroundTransparency = 1,
        TextXAlignment = "Left",
        TextYAlignment = "Bottom",
        TextSize = 8,
        ThemeTag = {
          TextColor3 = "Colors.Text.Dark",
          Font = "Font.Normal",
        },
      }),
    },
  })

  local buttons = createInstance("Folder", "Buttons", topBar, {
    Childs = {
      createInstance("ImageButton", "Close", {
        Size = UDim2.new(0, 18, 0, 18),
        Position = UDim2.new(1, -10, 0.5),
        AnchorPoint = Vector2.new(1, 0.5),
        BackgroundTransparency = 1,
        BackgroundColor3 = Color3.fromRGB(255, 35, 35),
        AutoButtonColor = false,
        ThemeTag = {
          Image = "Icons.Close",
        },
        Elements = {
          Corner = UDim.new(0.2, 0),
        },
      }),
      createInstance("ImageButton", "Minimize", {
        Size = UDim2.new(0, 18, 0, 18),
        Position = UDim2.new(1, -35, 0.5),
        AnchorPoint = Vector2.new(1, 0.5),
        BackgroundTransparency = 1,
        BackgroundColor3 = Color3.new(1, 1, 1),
        Image = "rbxassetid://10734896206",
        AutoButtonColor = false,
        Elements = {
          Corner = UDim.new(0.2, 0),
        },
      }),
    },
  })

  local minimizeButton = buttons.Minimize
  local closeButton = buttons.Close

  local window = setmetatable(windowInfo, {
    __index = Classes.Window,
  })

  local tabsScroll, containersFrame = createTabContainers(settings, topBar)

  tabsScroll.Parent = components
  containersFrame.Parent = components

  local elements = table.freeze({
    ContainerHolder = containersFrame,
    TabsContainer = tabsScroll,
    Components = components,
    MainFrame = mainWindow,
  })

  function window:GetElements()
    return elements
  end

  local windowResizer = createInstance("Frame", "ControlWindowSize", mainWindow, {
    Size = UDim2.new(0, 35, 0, 35),
    Position = mainWindow.Size,
    AnchorPoint = Vector2.new(0.8, 0.8),
    BackgroundTransparency = 1,
    Active = true,
    Elements = {
      Corner = UDim.new(0, 6),
    },
    ThemeTag = {
      BackgroundColor3 = "Colors.OnPrimary",
    },
  })

  local tabsResizer = createInstance("Frame", "ControlTabsSize", mainWindow, {
    Size = UDim2.new(0, 16, 0.75, -30),
    Position = UDim2.new(0, tabsScroll.Size.X.Offset, 0.5, 15),
    AnchorPoint = Vector2.new(0.5, 0.5),
    BackgroundTransparency = 1,
    Active = true,
    Elements = {
      Corner = UDim.new(0, 6),
    },
    ThemeTag = {
      BackgroundColor3 = "Colors.OnPrimary",
    },
  })
  local showResizeIndicator = function(resizer)
    local lastResizeTime = resizer:GetAttribute("Resizing")
    resizer:SetAttribute("Resizing", tick())

    if lastResizeTime and (tick() - lastResizeTime) <= 0.1 then
      return nil
    end

    createTween(resizer, "BackgroundTransparency", 0.5, 0.3):Play()
    while tick() - resizer:GetAttribute("Resizing") <= 0.1 do
      task.wait()
    end
    createTween(resizer, "BackgroundTransparency", 1, 0.4):Play()
  end

  connect(windowResizer:GetPropertyChangedSignal("Position"), function()
    showResizeIndicator(windowResizer)
    local resizerPosition = windowResizer.Position
    mainWindow.Size = resizerPosition
    settings.UISize = { resizerPosition.X.Offset, resizerPosition.Y.Offset }
  end)

  connect(tabsResizer:GetPropertyChangedSignal("Position"), function()
    showResizeIndicator(tabsResizer)
    local resizerPosition = tabsResizer.Position
    tabsScroll.Size = UDim2.new(0, resizerPosition.X.Offset, 1, -topBar.Size.Y.Offset)
    containersFrame.Size = UDim2.new(1, -tabsScroll.Size.X.Offset, 1, -topBar.Size.Y.Offset)
    settings.TabSize = resizerPosition.X.Offset
  end)

  Utils.Draggable(windowResizer, scale, 0.68, function(scaleX, offsetX, scaleY, offsetY)
    return UDim2.fromOffset(math.clamp(offsetX, 430, 1000), math.clamp(offsetY, 200, 500))
  end)

  Utils.Draggable(tabsResizer, scale, 0.68, function(scaleX, offsetX)
    return UDim2.new(0, math.clamp(offsetX, 135, 210), 0.5, 15)
  end)

  local closeDialogConfig = {
    Title = "Close Window?",
    Content = "You Want Close UI?",
    Options = {
      {
        Title = "Yes",
        Callback = function()
          self:Destroy()
        end,
      },
      {
        Title = "No",
      },
    },
  }

  connect(minimizeButton.MouseEnter, function()
    minimizeButton.BackgroundTransparency = 0.65
  end)
  connect(minimizeButton.MouseLeave, function()
    minimizeButton.BackgroundTransparency = 1.00
  end)

  connect(closeButton.MouseEnter, function()
    closeButton.BackgroundTransparency = 0.65
  end)
  connect(closeButton.MouseLeave, function()
    closeButton.BackgroundTransparency = 1.00
  end)

  window.SetUIScale = self.SetUIScale
  window.SUBTITLE_LABEL = titleLabel.SubTitle
  window.TITLE_LABEL = titleLabel

  local startResult = window:StartWindow({
    Resizers = { windowResizer, tabsResizer },
    MinimizeButton = minimizeButton,
    Dropdowns = dropdowns,
    MainFrame = mainWindow,
    TopBar = topBar,

    SubTitle = titleLabel.SubTitle,
    Title = titleLabel,

    UIScale = scale,
    Flags = flagStore,
  })

  connect(minimizeButton.Activated, function()
    window:MinimizeButton()
  end)

  connect(closeButton.Activated, function()
    window:Dialog(closeDialogConfig)
  end)

  return window
end

return Library
