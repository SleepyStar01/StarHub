--[[
    ◆ StarHubUI — Roblox UI Framework
    SleepyUI 3.0

    A complete, self-contained UI library with its own visual identity
    ("Indigo Pulse": near-black base + violet -> magenta gradient accent).

    ELEMENTS
      Window : Tab, Status, Notify, SetWatermark, SetLayout, SetMinimized, SaveConfig, LoadConfig, Destroy
      Tab    : Section, Divider, Label/Paragraph, Button, Toggle, ToggleGroup,
               Slider, Dropdown, MultiDropdown, TextBox, Input (numeric),
               Keybind, ColorPicker, ProgressBar, Image

    QUICK START (see SleepyUI-v3.md for examples and migration)
        local StarHubUI = loadstring(game:HttpGet("...StarHubUI.lua"))()
        local Window = StarHubUI:CreateWindow({ Title = "My Hub", ConfigId = "my-hub" })
        local Tab = Window:Tab({ Title = "Main", Icon = "◈" })
        Tab:Button({ Title = "Say Hi", Callback = function() print("hi") end })

    NOTES
      - Stateful controls accept an optional `Flag = "uniqueName"` — its value is
        auto-tracked and restored by Window:SaveConfig() / Window:LoadConfig().
      - Every element accepts an optional `Tooltip = "text"` shown on hover.
      - Every element accepts an optional `Section = sectionHandle` to nest it
        inside a collapsible section returned by Tab:Section(...).
      - `Window:Status({ Title = "Auto Farm", Active = true })` creates a status.
        Use the handle's `:Set("Collecting")`, `:SetActive(false)` or `:Destroy()`.
      - Pass `Status = true` to a Toggle to track it automatically and update its
        detail with `toggle.Status:Set("Collecting")`. An existing handle also works.
]]

local StarHubUI = { Version = "3.0.0" }
StarHubUI.__index = StarHubUI

--============================================================
-- Services
--============================================================
local TweenService      = game:GetService("TweenService")
local UserInputService  = game:GetService("UserInputService")
local RunService        = game:GetService("RunService")
local CoreGui           = game:GetService("CoreGui")
local Players           = game:GetService("Players")
local HttpService       = game:GetService("HttpService")
local TextService       = game:GetService("TextService")

--============================================================
-- Built-in palettes. Overrides use the same semantic tokens.
--============================================================
local palettes = {
    Midnight = {
        Background = {19, 22, 32}, Sidebar = {14, 17, 25}, Panel = {23, 27, 39},
        Element = {30, 35, 50}, ElementAlt = {21, 25, 37}, Border = {52, 60, 80},
        Hover = {43, 49, 70}, Text = {240, 244, 252}, TextDim = {170, 181, 204},
        AccentA = {181, 165, 255}, AccentB = {121, 100, 224}, AccentText = {23, 17, 52},
        Success = {114, 225, 174}, Error = {255, 151, 162}, Warn = {249, 203, 127},
    },
    Slate = {
        Background = {20, 27, 28}, Sidebar = {14, 21, 22}, Panel = {23, 34, 36},
        Element = {31, 44, 47}, ElementAlt = {22, 33, 35}, Border = {53, 75, 79},
        Hover = {42, 62, 67}, Text = {231, 247, 247}, TextDim = {169, 196, 198},
        AccentA = {134, 224, 215}, AccentB = {46, 144, 137}, AccentText = {10, 40, 38},
        Success = {139, 230, 171}, Error = {255, 153, 156}, Warn = {255, 210, 127},
    },
    Daylight = {
        Background = {247, 248, 253}, Sidebar = {232, 236, 247}, Panel = {255, 255, 255},
        Element = {255, 255, 255}, ElementAlt = {241, 243, 251}, Border = {204, 213, 231},
        Hover = {223, 227, 247}, Text = {27, 33, 58}, TextDim = {70, 82, 113},
        AccentA = {81, 55, 164}, AccentB = {107, 78, 189}, AccentText = {255, 255, 255},
        Success = {14, 108, 64}, Error = {172, 40, 63}, Warn = {128, 73, 10},
    },
}
local function createTheme(name, overrides)
    local palette = {}
    for key, rgb in pairs(palettes[name] or palettes.Midnight) do
        palette[key] = Color3.fromRGB(table.unpack(rgb))
    end
    if type(overrides) == "table" then
        for key, value in pairs(overrides) do
            if palette[key] and typeof(value) == "Color3" then palette[key] = value end
        end
    end
    return palette
end

--============================================================
-- Lucide Icons
--============================================================
-- Dataset ordered by atlas cell, left to right and then top to bottom.
local iconAtlases = {
    { image = "rbxassetid://131526378523863", names =
        "|a-arrow-down|a-arrow-up|a-large-small|accessibility|activity|air-vent|airplay|alarm-clock-check|alarm-clock-minus|alarm-clock-off" ..
        "|alarm-clock-plus|alarm-clock|alarm-smoke|album|align-center-horizontal|align-center-vertical|align-center|align-end-horizontal|align-end-vertical|align-horizontal-distribute-center" ..
        "|align-horizontal-distribute-end|align-horizontal-distribute-start|align-horizontal-justify-center|align-horizontal-justify-end|align-horizontal-justify-start|align-horizontal-space-around|align-horizontal-space-between|align-justify|align-left|align-right" ..
        "|align-start-horizontal|align-start-vertical|align-vertical-distribute-center|align-vertical-distribute-end|align-vertical-distribute-start|align-vertical-justify-center|align-vertical-justify-end|align-vertical-justify-start|align-vertical-space-around|align-vertical-space-between" ..
        "|ambulance|ampersand|ampersands|amphora|anchor|angry|annoyed|antenna|anvil|aperture" ..
        "|app-window-mac|app-window|apple|archive-restore|archive-x|archive|armchair|arrow-big-down-dash|arrow-big-down|arrow-big-left-dash" ..
        "|arrow-big-left|arrow-big-right-dash|arrow-big-right|arrow-big-up-dash|arrow-big-up|arrow-down-0-1|arrow-down-1-0|arrow-down-a-z|arrow-down-from-line|arrow-down-left" ..
        "|arrow-down-narrow-wide|arrow-down-right|arrow-down-to-dot|arrow-down-to-line|arrow-down-up|arrow-down-wide-narrow|arrow-down-z-a|arrow-down|arrow-left-from-line|arrow-left-right" ..
        "|arrow-left-to-line|arrow-left|arrow-right-from-line|arrow-right-left|arrow-right-to-line|arrow-right|arrow-up-0-1|arrow-up-1-0|arrow-up-a-z|arrow-up-down" ..
        "|arrow-up-from-dot|arrow-up-from-line|arrow-up-left|arrow-up-narrow-wide|arrow-up-right|arrow-up-to-line|arrow-up-wide-narrow|arrow-up-z-a|arrow-up|arrows-up-from-line|" },
    { image = "rbxassetid://125136326597802", names =
        "|asterisk|at-sign|atom|audio-lines|audio-waveform|award|axe|axis-3d|baby|backpack" ..
        "|badge-alert|badge-cent|badge-check|badge-dollar-sign|badge-euro|badge-help|badge-indian-rupee|badge-info|badge-japanese-yen|badge-minus" ..
        "|badge-percent|badge-plus|badge-pound-sterling|badge-russian-ruble|badge-swiss-franc|badge-x|badge|baggage-claim|ban|banana" ..
        "|bandage|banknote|barcode|baseline|bath|battery-charging|battery-full|battery-low|battery-medium|battery-plus" ..
        "|battery-warning|battery|beaker|bean-off|bean|bed-double|bed-single|bed|beef|beer-off" ..
        "|beer|bell-dot|bell-electric|bell-minus|bell-off|bell-plus|bell-ring|bell|between-horizontal-end|between-horizontal-start" ..
        "|between-vertical-end|between-vertical-start|biceps-flexed|bike|binary|binoculars|biohazard|bird|bitcoin|blend" ..
        "|blinds|blocks|bluetooth-connected|bluetooth-off|bluetooth-searching|bluetooth|bold|bolt|bomb|bone" ..
        "|book-a|book-audio|book-check|book-copy|book-dashed|book-down|book-headphones|book-heart|book-image|book-key" ..
        "|book-lock|book-marked|book-minus|book-open-check|book-open-text|book-open|book-plus|book-text|book-type|book-up-2|" },
    { image = "rbxassetid://132619645919851", names =
        "|book-up|book-user|book-x|book|bookmark-check|bookmark-minus|bookmark-plus|bookmark-x|bookmark|boom-box" ..
        "|bot-message-square|bot-off|bot|box|boxes|braces|brackets|brain-circuit|brain-cog|brain" ..
        "|brick-wall|briefcase-business|briefcase-conveyor-belt|briefcase-medical|briefcase|bring-to-front|brush|bug-off|bug-play|bug" ..
        "|building-2|building|bus-front|bus|cable-car|cable|cake-slice|cake|calculator|calendar-1" ..
        "|calendar-arrow-down|calendar-arrow-up|calendar-check-2|calendar-check|calendar-clock|calendar-cog|calendar-days|calendar-fold|calendar-heart|calendar-minus-2" ..
        "|calendar-minus|calendar-off|calendar-plus-2|calendar-plus|calendar-range|calendar-search|calendar-sync|calendar-x-2|calendar-x|calendar" ..
        "|camera-off|camera|candy-cane|candy-off|candy|cannabis|captions-off|captions|car-front|car-taxi-front" ..
        "|car|caravan|carrot|case-lower|case-sensitive|case-upper|cassette-tape|cast|castle|cat" ..
        "|cctv|chart-area|chart-bar-big|chart-bar-decreasing|chart-bar-increasing|chart-bar-stacked|chart-bar|chart-candlestick|chart-column-big|chart-column-decreasing" ..
        "|chart-column-increasing|chart-column-stacked|chart-column|chart-gantt|chart-line|chart-network|chart-no-axes-column-decreasing|chart-no-axes-column-increasing|chart-no-axes-column|chart-no-axes-combined|" },
    { image = "rbxassetid://124546836680911", names =
        "|chart-no-axes-gantt|chart-pie|chart-scatter|chart-spline|check-check|check|chef-hat|cherry|chevron-down|chevron-first" ..
        "|chevron-last|chevron-left|chevron-right|chevron-up|chevrons-down-up|chevrons-down|chevrons-left-right-ellipsis|chevrons-left-right|chevrons-left|chevrons-right-left" ..
        "|chevrons-right|chevrons-up-down|chevrons-up|chrome|church|cigarette-off|cigarette|circle-alert|circle-arrow-down|circle-arrow-left" ..
        "|circle-arrow-out-down-left|circle-arrow-out-down-right|circle-arrow-out-up-left|circle-arrow-out-up-right|circle-arrow-right|circle-arrow-up|circle-check-big|circle-check|circle-chevron-down|circle-chevron-left" ..
        "|circle-chevron-right|circle-chevron-up|circle-dashed|circle-divide|circle-dollar-sign|circle-dot-dashed|circle-dot|circle-ellipsis|circle-equal|circle-fading-arrow-up" ..
        "|circle-fading-plus|circle-gauge|circle-help|circle-minus|circle-off|circle-parking-off|circle-parking|circle-pause|circle-percent|circle-play" ..
        "|circle-plus|circle-power|circle-slash-2|circle-slash|circle-stop|circle-user-round|circle-user|circle-x|circle|circuit-board" ..
        "|citrus|clapperboard|clipboard-check|clipboard-copy|clipboard-list|clipboard-minus|clipboard-paste|clipboard-pen-line|clipboard-pen|clipboard-plus" ..
        "|clipboard-type|clipboard-x|clipboard|clock-1|clock-10|clock-11|clock-12|clock-2|clock-3|clock-4" ..
        "|clock-5|clock-6|clock-7|clock-8|clock-9|clock-alert|clock-arrow-down|clock-arrow-up|clock|cloud-alert|" },
    { image = "rbxassetid://138714413596023", names =
        "|cloud-cog|cloud-download|cloud-drizzle|cloud-fog|cloud-hail|cloud-lightning|cloud-moon-rain|cloud-moon|cloud-off|cloud-rain-wind" ..
        "|cloud-rain|cloud-snow|cloud-sun-rain|cloud-sun|cloud-upload|cloud|cloudy|clover|club|code-xml" ..
        "|code|codepen|codesandbox|coffee|cog|coins|columns-2|columns-3|columns-4|combine" ..
        "|command|compass|component|computer|concierge-bell|cone|construction|contact-round|contact|container" ..
        "|contrast|cookie|cooking-pot|copy-check|copy-minus|copy-plus|copy-slash|copy-x|copy|copyleft" ..
        "|copyright|corner-down-left|corner-down-right|corner-left-down|corner-left-up|corner-right-down|corner-right-up|corner-up-left|corner-up-right|cpu" ..
        "|creative-commons|credit-card|croissant|crop|cross|crosshair|crown|cuboid|cup-soda|currency" ..
        "|cylinder|dam|database-backup|database-zap|database|delete|dessert|diameter|diamond-minus|diamond-percent" ..
        "|diamond-plus|diamond|dice-1|dice-2|dice-3|dice-4|dice-5|dice-6|dices|diff" ..
        "|disc-2|disc-3|disc-album|disc|divide|dna-off|dna|dock|dog|dollar-sign|" },
    { image = "rbxassetid://95318701976229", names =
        "|donut|door-closed|door-open|dot|download|drafting-compass|drama|dribbble|drill|droplet-off" ..
        "|droplet|droplets|drum|drumstick|dumbbell|ear-off|ear|earth-lock|earth|eclipse" ..
        "|egg-fried|egg-off|egg|ellipsis-vertical|ellipsis|equal-approximately|equal-not|equal|eraser|ethernet-port" ..
        "|euro|expand|external-link|eye-closed|eye-off|eye|facebook|factory|fan|fast-forward" ..
        "|feather|fence|ferris-wheel|figma|file-archive|file-audio-2|file-audio|file-axis-3d|file-badge-2|file-badge" ..
        "|file-box|file-chart-column-increasing|file-chart-column|file-chart-line|file-chart-pie|file-check-2|file-check|file-clock|file-code-2|file-code" ..
        "|file-cog|file-diff|file-digit|file-down|file-heart|file-image|file-input|file-json-2|file-json|file-key-2" ..
        "|file-key|file-lock-2|file-lock|file-minus-2|file-minus|file-music|file-output|file-pen-line|file-pen|file-plus-2" ..
        "|file-plus|file-question|file-scan|file-search-2|file-search|file-sliders|file-spreadsheet|file-stack|file-symlink|file-terminal" ..
        "|file-text|file-type-2|file-type|file-up|file-user|file-video-2|file-video|file-volume-2|file-volume|file-warning|" },
    { image = "rbxassetid://87465848394141", names =
        "|file-x-2|file-x|file|files|film|filter-x|filter|fingerprint|fire-extinguisher|fish-off" ..
        "|fish-symbol|fish|flag-off|flag-triangle-left|flag-triangle-right|flag|flame-kindling|flame|flashlight-off|flashlight" ..
        "|flask-conical-off|flask-conical|flask-round|flip-horizontal-2|flip-horizontal|flip-vertical-2|flip-vertical|flower-2|flower|focus" ..
        "|fold-horizontal|fold-vertical|folder-archive|folder-check|folder-clock|folder-closed|folder-code|folder-cog|folder-dot|folder-down" ..
        "|folder-git-2|folder-git|folder-heart|folder-input|folder-kanban|folder-key|folder-lock|folder-minus|folder-open-dot|folder-open" ..
        "|folder-output|folder-pen|folder-plus|folder-root|folder-search-2|folder-search|folder-symlink|folder-sync|folder-tree|folder-up" ..
        "|folder-x|folder|folders|footprints|forklift|forward|frame|framer|frown|fuel" ..
        "|fullscreen|gallery-horizontal-end|gallery-horizontal|gallery-thumbnails|gallery-vertical-end|gallery-vertical|gamepad-2|gamepad|gauge|gavel" ..
        "|gem|ghost|gift|git-branch-plus|git-branch|git-commit-horizontal|git-commit-vertical|git-compare-arrows|git-compare|git-fork" ..
        "|git-graph|git-merge|git-pull-request-arrow|git-pull-request-closed|git-pull-request-create-arrow|git-pull-request-create|git-pull-request-draft|git-pull-request|github|gitlab|" },
    { image = "rbxassetid://77771201330939", names =
        "|glass-water|glasses|globe-lock|globe|goal|grab|graduation-cap|grape|grid-2x2-check|grid-2x2-plus" ..
        "|grid-2x2-x|grid-2x2|grid-3x3|grip-horizontal|grip-vertical|grip|group|guitar|ham|hammer" ..
        "|hand-coins|hand-heart|hand-helping|hand-metal|hand-platter|hand|handshake|hard-drive-download|hard-drive-upload|hard-drive" ..
        "|hard-hat|hash|haze|hdmi-port|heading-1|heading-2|heading-3|heading-4|heading-5|heading-6" ..
        "|heading|headphone-off|headphones|headset|heart-crack|heart-handshake|heart-off|heart-pulse|heart|heater" ..
        "|hexagon|highlighter|history|hop-off|hop|hospital|hotel|hourglass|house-plug|house-plus" ..
        "|house-wifi|house|ice-cream-bowl|ice-cream-cone|id-card|image-down|image-minus|image-off|image-play|image-plus" ..
        "|image-up|image-upscale|image|images|import|inbox|indent-decrease|indent-increase|indian-rupee|infinity" ..
        "|info|inspection-panel|instagram|italic|iteration-ccw|iteration-cw|japanese-yen|joystick|kanban|key-round" ..
        "|key-square|key|keyboard-music|keyboard-off|keyboard|lamp-ceiling|lamp-desk|lamp-floor|lamp-wall-down|lamp-wall-up|" },
    { image = "rbxassetid://126006375824005", names =
        "|lamp|land-plot|landmark|languages|laptop-minimal-check|laptop-minimal|laptop|lasso-select|lasso|laugh" ..
        "|layers-2|layers|layout-dashboard|layout-grid|layout-list|layout-panel-left|layout-panel-top|layout-template|leaf|leafy-green" ..
        "|lectern|letter-text|library-big|library|life-buoy|ligature|lightbulb-off|lightbulb|link-2-off|link-2" ..
        "|link|linkedin|list-check|list-checks|list-collapse|list-end|list-filter-plus|list-filter|list-minus|list-music" ..
        "|list-ordered|list-plus|list-restart|list-start|list-todo|list-tree|list-video|list-x|list|loader-circle" ..
        "|loader-pinwheel|loader|locate-fixed|locate-off|locate|lock-keyhole-open|lock-keyhole|lock-open|lock|log-in" ..
        "|log-out|logs|lollipop|luggage|magnet|mail-check|mail-minus|mail-open|mail-plus|mail-question" ..
        "|mail-search|mail-warning|mail-x|mail|mailbox|mails|map-pin-check-inside|map-pin-check|map-pin-house|map-pin-minus-inside" ..
        "|map-pin-minus|map-pin-off|map-pin-plus-inside|map-pin-plus|map-pin-x-inside|map-pin-x|map-pin|map-pinned|map-plus|map" ..
        "|martini|maximize-2|maximize|medal|megaphone-off|megaphone|meh|memory-stick|menu|merge|" },
    { image = "rbxassetid://98656588890340", names =
        "|message-circle-code|message-circle-dashed|message-circle-heart|message-circle-more|message-circle-off|message-circle-plus|message-circle-question|message-circle-reply|message-circle-warning|message-circle-x" ..
        "|message-circle|message-square-code|message-square-dashed|message-square-diff|message-square-dot|message-square-heart|message-square-lock|message-square-more|message-square-off|message-square-plus" ..
        "|message-square-quote|message-square-reply|message-square-share|message-square-text|message-square-warning|message-square-x|message-square|messages-square|mic-off|mic-vocal" ..
        "|mic|microchip|microscope|microwave|milestone|milk-off|milk|minimize-2|minimize|minus" ..
        "|monitor-check|monitor-cog|monitor-dot|monitor-down|monitor-off|monitor-pause|monitor-play|monitor-smartphone|monitor-speaker|monitor-stop" ..
        "|monitor-up|monitor-x|monitor|moon-star|moon|mountain-snow|mountain|mouse-off|mouse-pointer-2|mouse-pointer-ban" ..
        "|mouse-pointer-click|mouse-pointer|mouse|move-3d|move-diagonal-2|move-diagonal|move-down-left|move-down-right|move-down|move-horizontal" ..
        "|move-left|move-right|move-up-left|move-up-right|move-up|move-vertical|move|music-2|music-3|music-4" ..
        "|music|navigation-2-off|navigation-2|navigation-off|navigation|network|newspaper|nfc|notebook-pen|notebook-tabs" ..
        "|notebook-text|notebook|notepad-text-dashed|notepad-text|nut-off|nut|octagon-alert|octagon-minus|octagon-pause|octagon-x|" },
    { image = "rbxassetid://122516128999742", names =
        "|octagon|omega|option|orbit|origami|package-2|package-check|package-minus|package-open|package-plus" ..
        "|package-search|package-x|package|paint-bucket|paint-roller|paintbrush-vertical|paintbrush|palette|panel-bottom-close|panel-bottom-dashed" ..
        "|panel-bottom-open|panel-bottom|panel-left-close|panel-left-dashed|panel-left-open|panel-left|panel-right-close|panel-right-dashed|panel-right-open|panel-right" ..
        "|panel-top-close|panel-top-dashed|panel-top-open|panel-top|panels-left-bottom|panels-right-bottom|panels-top-left|paperclip|parentheses|parking-meter" ..
        "|party-popper|pause|paw-print|pc-case|pen-line|pen-off|pen-tool|pen|pencil-line|pencil-off" ..
        "|pencil-ruler|pencil|pentagon|percent|person-standing|philippine-peso|phone-call|phone-forwarded|phone-incoming|phone-missed" ..
        "|phone-off|phone-outgoing|phone|pi|piano|pickaxe|picture-in-picture-2|picture-in-picture|piggy-bank|pilcrow-left" ..
        "|pilcrow-right|pilcrow|pill-bottle|pill|pin-off|pin|pipette|pizza|plane-landing|plane-takeoff" ..
        "|plane|play|plug-2|plug-zap|plug|plus|pocket-knife|pocket|podcast|pointer-off" ..
        "|pointer|popcorn|popsicle|pound-sterling|power-off|power|presentation|printer-check|printer|projector|" },
    { image = "rbxassetid://136045238860745", names =
        "|proportions|puzzle|pyramid|qr-code|quote|rabbit|radar|radiation|radical|radio-receiver" ..
        "|radio-tower|radio|radius|rail-symbol|rainbow|rat|ratio|receipt-cent|receipt-euro|receipt-indian-rupee" ..
        "|receipt-japanese-yen|receipt-pound-sterling|receipt-russian-ruble|receipt-swiss-franc|receipt-text|receipt|rectangle-ellipsis|rectangle-horizontal|rectangle-vertical|recycle" ..
        "|redo-2|redo-dot|redo|refresh-ccw-dot|refresh-ccw|refresh-cw-off|refresh-cw|refrigerator|regex|remove-formatting" ..
        "|repeat-1|repeat-2|repeat|replace-all|replace|reply-all|reply|rewind|ribbon|rocket" ..
        "|rocking-chair|roller-coaster|rotate-3d|rotate-ccw-square|rotate-ccw|rotate-cw-square|rotate-cw|route-off|route|router" ..
        "|rows-2|rows-3|rows-4|rss|ruler|russian-ruble|sailboat|salad|sandwich|satellite-dish" ..
        "|satellite|save-all|save-off|save|scale-3d|scale|scaling|scan-barcode|scan-eye|scan-face" ..
        "|scan-heart|scan-line|scan-qr-code|scan-search|scan-text|scan|school|scissors-line-dashed|scissors|screen-share-off" ..
        "|screen-share|scroll-text|scroll|search-check|search-code|search-slash|search-x|search|section|send-horizontal|" },
    { image = "rbxassetid://138056954680929", names =
        "|send-to-back|send|separator-horizontal|separator-vertical|server-cog|server-crash|server-off|server|settings-2|settings" ..
        "|shapes|share-2|share|sheet|shell|shield-alert|shield-ban|shield-check|shield-ellipsis|shield-half" ..
        "|shield-minus|shield-off|shield-plus|shield-question|shield-x|shield|ship-wheel|ship|shirt|shopping-bag" ..
        "|shopping-basket|shopping-cart|shovel|shower-head|shrink|shrub|shuffle|sigma|signal-high|signal-low" ..
        "|signal-medium|signal-zero|signal|signature|signpost-big|signpost|siren|skip-back|skip-forward|skull" ..
        "|slack|slash|slice|sliders-horizontal|sliders-vertical|smartphone-charging|smartphone-nfc|smartphone|smile-plus|smile" ..
        "|snail|snowflake|sofa|soup|space|spade|sparkle|sparkles|speaker|speech" ..
        "|spell-check-2|spell-check|spline|split|spray-can|sprout|square-activity|square-arrow-down-left|square-arrow-down-right|square-arrow-down" ..
        "|square-arrow-left|square-arrow-out-down-left|square-arrow-out-down-right|square-arrow-out-up-left|square-arrow-out-up-right|square-arrow-right|square-arrow-up-left|square-arrow-up-right|square-arrow-up|square-asterisk" ..
        "|square-bottom-dashed-scissors|square-chart-gantt|square-check-big|square-check|square-chevron-down|square-chevron-left|square-chevron-right|square-chevron-up|square-code|square-dashed-bottom-code|" },
    { image = "rbxassetid://139241675471365", names =
        "|square-dashed-bottom|square-dashed-kanban|square-dashed-mouse-pointer|square-dashed|square-divide|square-dot|square-equal|square-function|square-kanban|square-library" ..
        "|square-m|square-menu|square-minus|square-mouse-pointer|square-parking-off|square-parking|square-pen|square-percent|square-pi|square-pilcrow" ..
        "|square-play|square-plus|square-power|square-radical|square-scissors|square-sigma|square-slash|square-split-horizontal|square-split-vertical|square-square" ..
        "|square-stack|square-terminal|square-user-round|square-user|square-x|square|squircle|squirrel|stamp|star-half" ..
        "|star-off|star|step-back|step-forward|stethoscope|sticker|sticky-note|store|stretch-horizontal|stretch-vertical" ..
        "|strikethrough|subscript|sun-dim|sun-medium|sun-moon|sun-snow|sun|sunrise|sunset|superscript" ..
        "|swatch-book|swiss-franc|switch-camera|sword|swords|syringe|table-2|table-cells-merge|table-cells-split|table-columns-split" ..
        "|table-of-contents|table-properties|table-rows-split|table|tablet-smartphone|tablet|tablets|tag|tags|tally-1" ..
        "|tally-2|tally-3|tally-4|tally-5|tangent|target|telescope|tent-tree|tent|terminal" ..
        "|test-tube-diagonal|test-tube|test-tubes|text-cursor-input|text-cursor|text-quote|text-search|text-select|text|theater|" },
    { image = "rbxassetid://120281540002144", names =
        "|thermometer-snowflake|thermometer-sun|thermometer|thumbs-down|thumbs-up|ticket-check|ticket-minus|ticket-percent|ticket-plus|ticket-slash" ..
        "|ticket-x|ticket|tickets-plane|tickets|timer-off|timer-reset|timer|toggle-left|toggle-right|toilet" ..
        "|tornado|torus|touchpad-off|touchpad|tower-control|toy-brick|tractor|traffic-cone|train-front-tunnel|train-front" ..
        "|train-track|tram-front|trash-2|trash|tree-deciduous|tree-palm|tree-pine|trees|trello|trending-down" ..
        "|trending-up-down|trending-up|triangle-alert|triangle-dashed|triangle-right|triangle|trophy|truck|turtle|tv-minimal-play" ..
        "|tv-minimal|tv|twitch|twitter|type-outline|type|umbrella-off|umbrella|underline|undo-2" ..
        "|undo-dot|undo|unfold-horizontal|unfold-vertical|ungroup|university|unlink-2|unlink|unplug|upload" ..
        "|usb|user-check|user-cog|user-minus|user-pen|user-plus|user-round-check|user-round-cog|user-round-minus|user-round-pen" ..
        "|user-round-plus|user-round-search|user-round-x|user-round|user-search|user-x|user|users-round|users|utensils-crossed" ..
        "|utensils|utility-pole|variable|vault|vegan|venetian-mask|vibrate-off|vibrate|video-off|video|" },
    { image = "rbxassetid://122481504913348", names =
        "|videotape|view|voicemail|volleyball|volume-1|volume-2|volume-off|volume-x|volume|vote" ..
        "|wallet-cards|wallet-minimal|wallet|wallpaper|wand-sparkles|wand|warehouse|washing-machine|watch|waves-ladder" ..
        "|waves|waypoints|webcam|webhook-off|webhook|weight|wheat-off|wheat|whole-word|wifi-high" ..
        "|wifi-low|wifi-off|wifi-zero|wifi|wind-arrow-down|wind|wine-off|wine|workflow|worm" ..
        "|wrap-text|wrench|x|youtube|zap-off|zap|zoom-in|zoom-out|" },
}

local iconSize = Vector2.new(96, 96)
local iconCache = {}
local function applyIcon(label, name)
    local entry = iconCache[name]
    if entry == nil then
        local needle = "|" .. name .. "|"
        for _, atlas in ipairs(iconAtlases) do
            local start = atlas.names:find(needle, 1, true)
            if start then
                local _, cell = atlas.names:sub(1, start - 1):gsub("|", "")
                entry = { image = atlas.image, offset = Vector2.new((cell % 10) * 96, math.floor(cell / 10) * 96) }
                break
            end
        end
        iconCache[name] = entry or false
    end
    if entry then
        label.Image = entry.image
        label.ImageRectOffset = entry.offset
        label.ImageRectSize = iconSize
    else
        label.Image = "rbxassetid://10727915598"
    end
end

--============================================================
-- Small helpers
--============================================================
local function new(class, props, parent)
    local inst = Instance.new(class)
    if inst:IsA("GuiObject") then inst.BorderSizePixel = 0 end
    for k, v in pairs(props or {}) do inst[k] = v end
    if parent then inst.Parent = parent end
    return inst
end

local function corner(inst, radius)
    return new("UICorner", { CornerRadius = radius or UDim.new(0, 6) }, inst)
end

local function stroke(inst, color, thickness)
    return new("UIStroke", {
        Color = color, Thickness = thickness or 1, ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
    }, inst)
end

local function padding(inst, l, r, t, b)
    return new("UIPadding", {
        PaddingLeft = UDim.new(0, l or 0), PaddingRight = UDim.new(0, r or l or 0),
        PaddingTop = UDim.new(0, t or 0), PaddingBottom = UDim.new(0, b or t or 0),
    }, inst)
end

--============================================================
-- Core Framework (Replaces everything from line 6318 onwards)
--============================================================

-- Global debug flag
StarHubUI.Debug = false

local function safeCall(fn, ...)
    if type(fn) ~= "function" then return end
    local ok, err = pcall(fn, ...)
    if not ok and StarHubUI.Debug then
        warn("[StarHubUI] Callback error: " .. tostring(err))
    end
end

-- Storage paths are stable across game renames and isolated per script.
local windowRegistry = { windows = {}, order = 0 }

local function fileStore()
    if not (isfolder and makefolder and readfile and writefile) then return nil end
    return {
        Read = function(path) return readfile(path) end,
        Write = function(path, content)
            local directory, parent = path:match("^(.*)/[^/]+$"), ""
            for name in directory:gmatch("[^/]+") do
                parent = parent == "" and name or (parent .. "/" .. name)
                if not isfolder(parent) then makefolder(parent) end
            end
            writefile(path, content)
        end,
        List = function(directory)
            if listfiles and isfolder(directory) then return listfiles(directory) end
            return {}
        end,
        Delete = function(path)
            if not delfile then error("File deletion is unavailable", 0) end
            delfile(path)
        end,
    }
end

local function profileName(value)
    if type(value) ~= "string" then return nil end
    local name = value:match("^%s*(.-)%s*$")
    if #name > 64 or not name:match("^[%w_%-][%w_%- ]*$") then return nil end
    return name
end

local function finite(value)
    return type(value) == "number" and value > -math.huge and value < math.huge
end

--============================================================
-- CreateWindow
--============================================================
function StarHubUI:CreateWindow(config)
    config = config or {}
    local Theme = createTheme(config.Preset, config.Theme)
    local compact = config.Density == "compact"
    local rowUnit = compact and 36 or 42
    local spacing = compact and 6 or 9
    local baseStroke = stroke
    local function stroke(instance, color, thickness)
        return baseStroke(instance, color or Theme.Border, thickness)
    end
    local tweens = setmetatable({}, { __mode = "k" })
    local function tw(instance, info, props)
        local current = tweens[instance]
        if current then current:Cancel() end
        if config.Motion == false then
            for key, value in pairs(props) do instance[key] = value end
            return
        end
        local tween = TweenService:Create(instance, info, props)
        tweens[instance] = tween
        tween.Completed:Once(function()
            if tweens[instance] == tween then tweens[instance] = nil end
        end)
        tween:Play()
    end
    local function toneColor(kind)
        if kind == "success" then return Theme.Success end
        if kind == "error" or kind == "danger" then return Theme.Error end
        if kind == "warning" or kind == "warn" then return Theme.Warn end
        return Theme.AccentA
    end
    local Window = {}
    local fallbackId = tostring(config.Title or "SleepyUI"):lower():gsub("[^%w_%-]+", "-"):sub(1, 64)
    local configId = config.ConfigId or (fallbackId ~= "" and fallbackId or "sleepyui")
    assert(type(configId) == "string" and #configId <= 64 and configId:match("^[%w_%-]+$"),
        "ConfigId must contain letters, numbers, hyphens or underscores")
    configId = configId:lower()
    Window.ConfigId = configId
    local registry = windowRegistry
    if getgenv then
        local env = getgenv()
        env.SleepyUIWindows = env.SleepyUIWindows or registry
        registry = env.SleepyUIWindows
    end
    local previous = registry.windows[configId]
    if previous then previous:Destroy() end
    registry.windows[configId] = Window

    local gameId = game.GameId ~= 0 and game.GameId or game.PlaceId
    local folder = ("SleepyUI/%s/%s"):format(tostring(gameId), configId)
    local profiles = folder .. "/profiles"
    local storage = config.Storage or fileStore()
    local function readData(path)
        if not storage or not storage.Read then return nil end
        local ok, result = pcall(function()
            local value = storage.Read(path)
            if type(value) == "string" then return HttpService:JSONDecode(value) end
        end)
        if ok and type(result) == "table" then return result end
    end
    local function writeData(path, value)
        if not storage or not storage.Write then return false, "Storage is unavailable" end
        return pcall(function() storage.Write(path, HttpService:JSONEncode(value)) end)
    end

    local _destroyed = false
    local _connections = {}
    local FlagStore = {}
    local ComponentsRegistry = {}
    
    local function addConnection(conn)
        table.insert(_connections, conn)
        return conn
    end
    
    local function disconnectAll()
        for _, conn in ipairs(_connections) do
            pcall(function() conn:Disconnect() end)
        end
        table.clear(_connections)
    end
    
    local targetContainer = config.Parent
        or (RunService:IsStudio() and Players.LocalPlayer:WaitForChild("PlayerGui"))
        or CoreGui:FindFirstChild("RobloxGui") or CoreGui
    local ScreenGui = new("ScreenGui", {
        Name = "SleepyUI_" .. configId, ResetOnSpawn = false, ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
    }, targetContainer)

    local function bringToFront()
        if registry.active == Window then return end
        registry.order = registry.order + 1
        registry.active, Window.DisplayOrder = Window, registry.order
        ScreenGui.DisplayOrder = registry.order
    end
    bringToFront()

    local activeDragger
    local function beginControlDrag(input, callback)
        activeDragger = { input = input, update = callback }
        callback(input)
    end

    local Overlay = new("TextButton", { Size = UDim2.new(1, 0, 1, 0), BackgroundTransparency = 1, ZIndex = 100, Visible = false, Text = "", AutoButtonColor = false }, ScreenGui)
    
    -- Overlay click logic (shared)
    local _overlayClickHandler = nil
    local overlayKeyboard
    
    local function closeOverlays()
        if not Overlay.Visible and not _overlayClickHandler then return end
        Overlay.Visible = false
        Overlay.BackgroundTransparency = 1
        overlayKeyboard = nil
        local onClose = _overlayClickHandler
        _overlayClickHandler = nil
        for _, child in ipairs(Overlay:GetChildren()) do
            if child:IsA("Frame") then child.Visible = false end
        end
        if onClose then safeCall(onClose) end
    end
    
    local function openOverlay(handler, onKey)
        closeOverlays()
        bringToFront()
        _overlayClickHandler = handler
        overlayKeyboard = onKey
        Overlay.Visible = true
    end

    addConnection(Overlay.Activated:Connect(function()
        closeOverlays()
    end))
    
    local ToastHolder = new("Frame", { Size = UDim2.new(0, 300, 1, -20), Position = UDim2.new(1, -320, 0, 20), BackgroundTransparency = 1 }, ScreenGui)
    new("UIListLayout", { SortOrder = Enum.SortOrder.LayoutOrder, Padding = UDim.new(0, 10), VerticalAlignment = Enum.VerticalAlignment.Bottom }, ToastHolder)
    
    local Watermark = new("Frame", { Size = UDim2.new(0, 200, 0, 30), Position = UDim2.new(0, 20, 0, -40), BackgroundColor3 = Theme.Element, Visible = false }, ScreenGui)
    corner(Watermark, UDim.new(0, 6))
    stroke(Watermark)
    local wmText = new("TextLabel", { Size = UDim2.new(1, -16, 1, 0), Position = UDim2.fromOffset(8, 0), BackgroundTransparency = 1, TextColor3 = Theme.Text, Font = Enum.Font.BuilderSansMedium, TextSize = 13, TextTruncate = Enum.TextTruncate.AtEnd }, Watermark)
    
    local MinIcon = new("ImageButton", { Size = UDim2.new(0, 40, 0, 40), Position = UDim2.new(0.5, -20, 0, -50), BackgroundColor3 = Theme.Element, AutoButtonColor = false, Visible = false }, ScreenGui)
    corner(MinIcon, UDim.new(1, 0))
    stroke(MinIcon)
    local miImage = new("ImageLabel", { Size = UDim2.new(0, 24, 0, 24), Position = UDim2.new(0.5, -12, 0.5, -12), BackgroundTransparency = 1, Image = "rbxassetid://10709798164", ImageColor3 = Theme.AccentA }, MinIcon)
    
    local MainFrame = new("Frame", {
        Name = "MainWindow", Size = UDim2.fromOffset(720, 500), Position = UDim2.new(0.5, -360, 0.5, -250),
        BackgroundColor3 = Theme.Sidebar, ClipsDescendants = true,
    }, ScreenGui)
    corner(MainFrame, UDim.new(0, 12))
    stroke(MainFrame)
    Window.MainFrame = MainFrame
    Window.MinIcon = MinIcon
    
    local headerHeight = compact and 42 or 48
    local TopBar = new("Frame", {
        Name = "WindowHeader", Size = UDim2.new(1, 0, 0, headerHeight), BackgroundTransparency = 1,
    }, MainFrame)
    new("Frame", { Size = UDim2.new(1, -20, 0, 1), Position = UDim2.new(0, 10, 1, -1),
        BackgroundColor3 = Theme.Border }, TopBar)
    local mark = new("Frame", {
        Size = UDim2.fromOffset(4, 20), Position = UDim2.new(0, 13, 0.5, -10),
        BackgroundColor3 = Theme.AccentA, BorderSizePixel = 0,
    }, TopBar)
    corner(mark, UDim.new(1, 0))
    local subtitle = config.SubTitle or config.Subtitle
    local TitleLbl = new("TextLabel", {
        Size = UDim2.new(1, -110, 0, subtitle and 20 or headerHeight),
        Position = UDim2.fromOffset(24, subtitle and 5 or 0), BackgroundTransparency = 1,
        Text = config.Title or "SleepyUI", TextColor3 = Theme.Text, TextSize = 15, Font = Enum.Font.BuilderSansBold,
        TextXAlignment = Enum.TextXAlignment.Left, TextTruncate = Enum.TextTruncate.AtEnd,
    }, TopBar)
    if subtitle then
        new("TextLabel", {
            Size = UDim2.new(1, -110, 0, 15), Position = UDim2.fromOffset(24, 24), BackgroundTransparency = 1,
            Text = subtitle, TextColor3 = Theme.TextDim, TextSize = 11, Font = Enum.Font.BuilderSansMedium,
            TextXAlignment = Enum.TextXAlignment.Left, TextTruncate = Enum.TextTruncate.AtEnd,
        }, TopBar)
    end

    local CloseBtn = new("ImageButton", { Size = UDim2.new(0, 30, 0, 30), Position = UDim2.new(1, -35, 0.5, -15), BackgroundTransparency = 1, Image = "rbxassetid://10747384394", ImageColor3 = Theme.TextDim }, TopBar)
    local MinBtn = new("ImageButton", { Size = UDim2.new(0, 30, 0, 30), Position = UDim2.new(1, -65, 0.5, -15), BackgroundTransparency = 1, Image = "rbxassetid://10734896206", ImageColor3 = Theme.TextDim }, TopBar)
    
    local isMinimized = false
    local layoutPath = folder .. "/layout.json"
    local layout = { Width = 720, Height = 500 }
    local function mergeLayout(value)
        for _, key in ipairs({ "X", "Y", "Width", "Height", "IconX", "IconY" }) do
            if finite(value[key]) then layout[key] = value[key] end
        end
    end
    if config.RememberLayout ~= false then mergeLayout(readData(layoutPath) or {}) end

    local function viewport()
        local visible = ScreenGui.AbsoluteSize
        if visible.X > 0 and visible.Y > 0 then return visible end
        local camera = workspace.CurrentCamera
        return camera and camera.ViewportSize or Vector2.new(1280, 720)
    end

    local function fitLayout()
        local screen = viewport()
        local toastWidth = math.min(300, math.max(1, screen.X - 24))
        ToastHolder.Size = UDim2.new(0, toastWidth, 1, -32)
        ToastHolder.Position = UDim2.new(1, -toastWidth - 12, 0, 20)
        Watermark.Size = UDim2.fromOffset(math.min(200, math.max(1, screen.X - 40)), 30)
        local margin = 8
        local maxWidth = math.max(1, math.min(screen.X - margin * 2, 1000))
        local maxHeight = math.max(1, math.min(screen.Y - margin * 2, 800))
        local width = math.clamp(layout.Width, math.min(400, maxWidth), maxWidth)
        local height = math.clamp(layout.Height, math.min(250, maxHeight), maxHeight)
        local x = math.clamp(layout.X or ((screen.X - width) / 2), margin, math.max(margin, screen.X - width - margin))
        local y = math.clamp(layout.Y or ((screen.Y - height) / 2), margin, math.max(margin, screen.Y - height - margin))
        MainFrame.Position = UDim2.fromOffset(x, y)
        MainFrame.Size = UDim2.fromOffset(width, height)
        local iconX = math.clamp(layout.IconX or ((screen.X - 40) / 2), margin, math.max(margin, screen.X - 40 - margin))
        local iconY = math.clamp(layout.IconY or 20, margin, math.max(margin, screen.Y - 40 - margin))
        MinIcon.Position = UDim2.fromOffset(iconX, iconY)
    end

    local function saveLayout()
        if config.RememberLayout ~= false then writeData(layoutPath, layout) end
    end
    function Window:GetLayout() return table.clone(layout) end
    function Window:SetLayout(value)
        assert(type(value) == "table", "SetLayout expects a table")
        mergeLayout(value)
        fitLayout()
        saveLayout()
    end
    function Window:ResetLayout()
        layout = { Width = 720, Height = 500 }
        fitLayout()
        saveLayout()
    end
    function Window:SetMinimized(value)
        isMinimized = value == true
        closeOverlays()
        MainFrame.Visible = not isMinimized
        MinIcon.Visible = isMinimized
        if not isMinimized then bringToFront() end
    end
    function Window:IsMinimized() return isMinimized end

    fitLayout()
    addConnection(ScreenGui:GetPropertyChangedSignal("AbsoluteSize"):Connect(function()
        fitLayout()
        closeOverlays()
    end))
    addConnection(MinBtn.Activated:Connect(function() Window:SetMinimized(true) end))
    addConnection(CloseBtn.Activated:Connect(function() Window:Destroy() end))
    addConnection(MainFrame.InputBegan:Connect(bringToFront))

    local gesture
    local function startGesture(kind, input)
        if input.UserInputType ~= Enum.UserInputType.MouseButton1 and input.UserInputType ~= Enum.UserInputType.Touch then return end
        if gesture then return end
        bringToFront()
        closeOverlays()
        local frame = kind == "icon" and MinIcon or MainFrame
        gesture = {
            kind = kind, input = input, start = input.Position, position = frame.Position,
            size = frame.Size, moved = false,
        }
    end
    local function movesPointer(origin, input)
        if origin.UserInputType == Enum.UserInputType.Touch then return origin == input end
        return input.UserInputType == Enum.UserInputType.MouseMovement
    end

    TopBar.Active = true
    addConnection(TopBar.InputBegan:Connect(function(input) startGesture("window", input) end))
    addConnection(TitleLbl.InputBegan:Connect(function(input) startGesture("window", input) end))
    addConnection(MinIcon.InputBegan:Connect(function(input) startGesture("icon", input) end))
    local ResizeBtn = new("Frame", {
        Size = UDim2.fromOffset(24, 24), Position = UDim2.new(1, -24, 1, -24),
        BackgroundTransparency = 1, Active = true, ZIndex = 10,
    }, MainFrame)
    new("ImageLabel", {
        Size = UDim2.fromOffset(13, 13), Position = UDim2.new(1, -15, 1, -15),
        BackgroundTransparency = 1, Image = "rbxassetid://10734924532", ImageColor3 = Theme.TextDim,
    }, ResizeBtn)
    addConnection(ResizeBtn.InputBegan:Connect(function(input) startGesture("resize", input) end))

    addConnection(UserInputService.InputChanged:Connect(function(input)
        if activeDragger and movesPointer(activeDragger.input, input) then activeDragger.update(input) end
        local current = gesture
        if not current or not movesPointer(current.input, input) then return end
        local delta = input.Position - current.start
        if not current.moved and delta.Magnitude < 4 then return end
        current.moved = true
        if current.kind == "icon" then
            layout.IconX, layout.IconY = current.position.X.Offset + delta.X, current.position.Y.Offset + delta.Y
        elseif current.kind == "resize" then
            layout.X, layout.Y = current.position.X.Offset, current.position.Y.Offset
            layout.Width, layout.Height = current.size.X.Offset + delta.X, current.size.Y.Offset + delta.Y
        else
            layout.X, layout.Y = current.position.X.Offset + delta.X, current.position.Y.Offset + delta.Y
        end
        fitLayout()
    end))
    addConnection(UserInputService.InputEnded:Connect(function(input)
        if activeDragger and input == activeDragger.input then activeDragger = nil end
        local current = gesture
        if not current or input ~= current.input then return end
        gesture = nil
        if current.moved then
            layout.X, layout.Y = MainFrame.Position.X.Offset, MainFrame.Position.Y.Offset
            layout.Width, layout.Height = MainFrame.Size.X.Offset, MainFrame.Size.Y.Offset
            layout.IconX, layout.IconY = MinIcon.Position.X.Offset, MinIcon.Position.Y.Offset
            saveLayout()
        elseif current.kind == "icon" then
            Window:SetMinimized(false)
        end
    end))

    local toggleKey = config.ToggleKey or Enum.KeyCode.RightControl
    local navigateSearch, rebindKey
    local keybinds = {}

    -- Sidebar
    local Sidebar = new("Frame", { Name = "Navigation", BackgroundTransparency = 1 }, MainFrame)
    local sbLine = new("Frame", { Size = UDim2.new(0, 1, 1, 0), Position = UDim2.new(1, -1, 0, 0), BackgroundColor3 = Theme.Border, ZIndex = 2 }, Sidebar)
    
    local SearchBox = new("TextBox", { Name = "FeatureSearch", Size = UDim2.new(1, -20, 0, 32), Position = UDim2.fromOffset(10, 8), BackgroundColor3 = Theme.Element, Text = "", PlaceholderText = "Find a feature...", TextColor3 = Theme.Text, PlaceholderColor3 = Theme.TextDim, Font = Enum.Font.BuilderSansMedium, TextSize = 12, TextXAlignment = Enum.TextXAlignment.Left, ClearTextOnFocus = false }, Sidebar)
    padding(SearchBox, 28, 5, 0, 0)
    corner(SearchBox, UDim.new(0, 4))
    stroke(SearchBox)
    local sIcon = new("ImageLabel", { Size = UDim2.new(0, 14, 0, 14), Position = UDim2.new(0, 8, 0.5, -7), BackgroundTransparency = 1, Image = "rbxassetid://10727918021", ImageColor3 = Theme.TextDim }, SearchBox)
    
    local TabContainer = new("ScrollingFrame", { Name = "TabRail", BorderSizePixel = 0, Size = UDim2.new(1, -10, 1, -58), Position = UDim2.new(0, 5, 0, 48), BackgroundTransparency = 1, ScrollBarThickness = 0, CanvasSize = UDim2.new(0, 0, 0, 0) }, Sidebar)
    local TabUIList = new("UIListLayout", { SortOrder = Enum.SortOrder.LayoutOrder, Padding = UDim.new(0, 2) }, TabContainer)
    
    local compactNavigation = false
    local function measureTabs()
        local size = TabUIList.AbsoluteContentSize
        TabContainer.CanvasSize = compactNavigation and UDim2.fromOffset(size.X + 4, 0)
            or UDim2.fromOffset(0, size.Y + 4)
    end
    addConnection(TabUIList:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(measureTabs))

    local SearchResults = new("ScrollingFrame", {
        Name = "SearchResults", Size = TabContainer.Size, Position = TabContainer.Position,
        BackgroundColor3 = Theme.Sidebar, BorderSizePixel = 0, ScrollBarThickness = 2,
        ScrollBarImageColor3 = Theme.Border, ZIndex = 5,
        CanvasSize = UDim2.fromOffset(0, 0), AutomaticCanvasSize = Enum.AutomaticSize.Y, Visible = false,
    }, Sidebar)
    corner(SearchResults, UDim.new(0, 8))
    stroke(SearchResults)
    padding(SearchResults, 4, 4, 4, 4)
    new("UIListLayout", { SortOrder = Enum.SortOrder.LayoutOrder, Padding = UDim.new(0, 4) }, SearchResults)
    local NoResults = new("TextLabel", {
        Size = UDim2.new(1, -6, 0, 32), BackgroundTransparency = 1, Text = "No matching features",
        TextColor3 = Theme.TextDim, Font = Enum.Font.BuilderSansMedium, TextSize = 11, Visible = false,
    }, SearchResults)

    local ContentArea = new("Frame", {
        Name = "ContentArea", BackgroundColor3 = Theme.Background, ClipsDescendants = true,
    }, MainFrame)
    corner(ContentArea, UDim.new(0, 8))
    local PagesFolder = new("Folder", { Name = "Pages" }, ContentArea)
    local PageTitle = new("TextLabel", { Size = UDim2.new(1, -30, 0, 30), Position = UDim2.new(0, 15, 0, 10), BackgroundTransparency = 1, Text = "Tab Name", TextColor3 = Theme.Text, TextSize = 18, Font = Enum.Font.BuilderSansBold, TextXAlignment = Enum.TextXAlignment.Left }, ContentArea)
    local pageLine = new("Frame", { Size = UDim2.new(1, -30, 0, 1), Position = UDim2.new(0, 15, 0, 45), BackgroundColor3 = Theme.Border }, ContentArea)
    
    local footerHeight = 0
    local navigationInitialized = false
    local function layoutTabButton(button)
        button.Size = compactNavigation and UDim2.fromOffset(112, 30) or UDim2.new(1, -3, 0, 36)
    end
    local function layoutPage(page)
        local top = compactNavigation and 2 or 46
        page.Position = UDim2.fromOffset(8, top)
        page.Size = UDim2.new(1, -16, 1, -top - 5)
    end
    local function measureContent()
        local width, height = MainFrame.Size.X.Offset, MainFrame.Size.Y.Offset
        local wasCompact = compactNavigation
        compactNavigation = width < 500
        local railHeight = 82
        local sidebarWidth = compactNavigation and width or 178
        Sidebar.Position = UDim2.fromOffset(0, headerHeight)
        Sidebar.Size = UDim2.new(0, sidebarWidth, compactNavigation and 0 or 1,
            compactNavigation and railHeight or -headerHeight - footerHeight - 8)
        if not navigationInitialized or wasCompact ~= compactNavigation then
            navigationInitialized = true
            sbLine.Visible = not compactNavigation
            TabContainer.Position = UDim2.fromOffset(8, 46)
            TabContainer.Size = compactNavigation and UDim2.new(1, -16, 0, 32) or UDim2.new(1, -16, 1, -52)
            TabContainer.ScrollingDirection = compactNavigation and Enum.ScrollingDirection.X or Enum.ScrollingDirection.Y
            TabUIList.FillDirection = compactNavigation and Enum.FillDirection.Horizontal or Enum.FillDirection.Vertical
            TabUIList.Padding = UDim.new(0, spacing)
            TabContainer.CanvasPosition = Vector2.zero
            for _, button in ipairs(TabContainer:GetChildren()) do
                if button:IsA("TextButton") then layoutTabButton(button) end
            end
            for _, page in ipairs(PagesFolder:GetChildren()) do layoutPage(page) end
            PageTitle.Visible, pageLine.Visible = not compactNavigation, not compactNavigation
            SearchResults.Position = UDim2.fromOffset(8, 46)
            Sidebar.ZIndex = compactNavigation and 4 or 1
            measureTabs()
        end

        local contentTop = headerHeight + (compactNavigation and railHeight or 0) + 6
        local contentLeft = compactNavigation and 8 or sidebarWidth + 5
        ContentArea.Size = UDim2.new(1, -contentLeft - 8, 1, -contentTop - footerHeight - 8)
        ContentArea.Position = UDim2.fromOffset(contentLeft, contentTop)
        SearchResults.Size = compactNavigation and UDim2.new(1, -16, 0, math.clamp(height - headerHeight - 57, 45, 192))
            or UDim2.new(1, -16, 1, -54)
    end
    measureContent()
    addConnection(MainFrame:GetPropertyChangedSignal("Size"):Connect(measureContent))

    do
        local statusFooter = new("Frame", {
            Name = "StatusFooter", Size = UDim2.new(1, -42, 0, 0), Position = UDim2.new(0, 12, 1, -8),
            AnchorPoint = Vector2.new(0, 1), BackgroundTransparency = 1, Visible = false,
        }, MainFrame)
        new("Frame", {
            Name = "Separator", Size = UDim2.new(1, 0, 0, 1), BackgroundColor3 = Theme.Border,
        }, statusFooter)
        local statusPanel = new("ScrollingFrame", {
            Name = "FeatureStatuses", Size = UDim2.new(1, 0, 1, -5), Position = UDim2.fromOffset(0, 5),
            BackgroundTransparency = 1, ClipsDescendants = true, ScrollingDirection = Enum.ScrollingDirection.Y,
            ScrollBarThickness = 2, ScrollBarImageColor3 = Theme.Border,
            CanvasSize = UDim2.fromOffset(0, 0), AutomaticCanvasSize = Enum.AutomaticSize.Y,
        }, statusFooter)
        new("UIListLayout", { SortOrder = Enum.SortOrder.LayoutOrder, Padding = UDim.new(0, 2) }, statusPanel)
        padding(statusPanel, 3, 8, 0, 0)

        local summary = new("Frame", {
            Name = "MinimizedStatus", Size = UDim2.fromOffset(230, 24), Position = UDim2.new(0.5, 0, 1, 6),
            AnchorPoint = Vector2.new(0.5, 0), BackgroundColor3 = Theme.Element, Visible = false,
        }, MinIcon)
        corner(summary, UDim.new(0, 5))
        stroke(summary)
        local summaryText = new("TextLabel", {
            Size = UDim2.new(1, -16, 1, 0), Position = UDim2.fromOffset(8, 0), BackgroundTransparency = 1,
            Text = "", TextColor3 = Theme.Text, TextSize = 11, Font = Enum.Font.BuilderSansMedium,
            TextXAlignment = Enum.TextXAlignment.Left, TextTruncate = Enum.TextTruncate.AtEnd,
        }, summary)
        local summaryCount = new("TextLabel", {
            Name = "OtherStatuses", Size = UDim2.new(0, 30, 1, 0), Position = UDim2.fromScale(1, 0),
            AnchorPoint = Vector2.new(1, 0), BackgroundTransparency = 1, Text = "", TextColor3 = Theme.AccentA,
            TextSize = 11, Font = Enum.Font.BuilderSansMedium, Visible = false,
        }, summary)

        local function positionSummary()
            local screen = viewport()
            local width = math.min(230, math.max(1, screen.X - 16))
            local center = MinIcon.Position.X.Offset + 20
            local left = math.clamp(center - width / 2, 8, math.max(8, screen.X - width - 8))
            local below = MinIcon.Position.Y.Offset + 70 <= screen.Y
            summary.Size = UDim2.fromOffset(width, 24)
            summary.AnchorPoint = Vector2.new(0, 0)
            summary.Position = UDim2.fromOffset(left - MinIcon.Position.X.Offset, below and 46 or -30)
        end
        addConnection(MinIcon:GetPropertyChangedSignal("Position"):Connect(positionSummary))
        addConnection(ScreenGui:GetPropertyChangedSignal("AbsoluteSize"):Connect(positionSummary))
        positionSummary()

        local entries, nextOrder, revision = {}, 0, 0
        local previousCount, previousCapacity = 0, 0

        local function refreshStatuses()
            local count, latest = 0, nil
            for _, entry in pairs(entries) do
                if entry.active then
                    count = count + 1
                    if not latest or entry.revision > latest.revision then latest = entry end
                end
            end
            local capacity = MainFrame.Size.X.Offset < 500 and 1 or 2
            if count ~= previousCount or capacity ~= previousCapacity then
                previousCount, previousCapacity = count, capacity
                local rows = math.min(count, capacity)
                local height = rows > 0 and rows * 22 + 3 or 0
                statusFooter.Visible = count > 0
                statusFooter.Size = UDim2.new(1, -42, 0, height)
                statusPanel.ScrollingEnabled = count > capacity
                if count <= capacity then statusPanel.CanvasPosition = Vector2.zero end
                footerHeight = height > 0 and height + 4 or 0
                measureContent()
                summaryText.Size = UDim2.new(1, count > 1 and -38 or -16, 1, 0)
                summaryCount.Visible = count > 1
                summaryCount.Text = count > 1 and ("+" .. (count - 1)) or ""
            end
            summary.Visible = latest ~= nil
            summaryText.Text = latest and latest.row.Text or ""
            summaryText.TextColor3 = latest and latest.row.TextColor3 or Theme.Text
        end
        addConnection(MainFrame:GetPropertyChangedSignal("Size"):Connect(function()
            local capacity = MainFrame.Size.X.Offset < 500 and 1 or 2
            if capacity ~= previousCapacity then refreshStatuses() end
        end))

        function Window:Status(options)
            options = options or {}
            nextOrder = nextOrder + 1
            local row = new("TextLabel", {
                Size = UDim2.new(1, -4, 0, 20), LayoutOrder = nextOrder, BackgroundTransparency = 1,
                TextColor3 = Theme.Text, TextSize = 12, Font = Enum.Font.BuilderSansMedium,
                TextXAlignment = Enum.TextXAlignment.Left, TextTruncate = Enum.TextTruncate.AtEnd,
            }, statusPanel)
            local title = tostring(options.Title or "Status")
            local detail = tostring(options.Text or "")
            local tone = options.Tone
            local entry = { row = row, active = options.Active == true }
            entries[row] = entry

            local function update()
                revision = revision + 1
                entry.revision = revision
                row.Visible = entry.active
                row.Text = detail == "" and title or (title .. "  ·  " .. detail)
                row.TextColor3 = tone and toneColor(tone) or Theme.Text
                refreshStatuses()
            end
            update()

            local handle = {}
            function handle:Get() return detail, entry.active end
            function handle:Set(text)
                if _destroyed or not entries[row] then return end
                local value = tostring(text or "")
                if value == detail then return end
                detail = value
                update()
            end
            function handle:SetTone(kind)
                if _destroyed or not entries[row] or tone == kind then return end
                tone = kind
                update()
            end
            function handle:SetActive(active)
                if _destroyed or not entries[row] then return end
                local value = active == true
                if value == entry.active then return end
                entry.active = value
                update()
            end
            function handle:Destroy()
                if _destroyed or not entries[row] then return end
                entries[row] = nil
                row:Destroy()
                refreshStatuses()
            end
            return handle
        end
    end

    local activeTab
    local tabs = {}
    function Window:GetActiveTab() return activeTab end
    function Window:FocusSearch()
        if _destroyed then return end
        if isMinimized then self:SetMinimized(false) end
        closeOverlays()
        bringToFront()
        SearchBox:CaptureFocus()
    end
    local function showPage(page, titleText)
        for _, p in ipairs(PagesFolder:GetChildren()) do p.Visible = false end
        page.Visible = true
        PageTitle.Text = titleText
    end
    
    local function placePopup(anchor, popup, requestedWidth, requestedHeight)
        local size = viewport()
        local origin = Overlay.AbsolutePosition
        local position = anchor.AbsolutePosition - origin
        local width = math.min(requestedWidth, math.max(1, size.X - 12))
        local height = math.min(requestedHeight, math.max(1, size.Y - 12))
        local x = math.clamp(position.X + anchor.AbsoluteSize.X - width, 6, math.max(6, size.X - width - 6))
        local y = position.Y + anchor.AbsoluteSize.Y + 4
        if y + height > size.Y - 6 then y = position.Y - height - 4 end
        y = math.clamp(y, 6, math.max(6, size.Y - height - 6))
        popup.Size = UDim2.fromOffset(width, height)
        popup.Position = UDim2.fromOffset(x, y)
    end

    local function listCursor(scroll, idleColor)
        local items, index, lastSubmit = {}, 0, -math.huge
        local cursor = {}
        local function setHighlight(row, active)
            if row then row.button.BackgroundColor3 = active and Theme.Hover or idleColor end
        end
        function cursor:Set(rows)
            setHighlight(items[index], false)
            items, index = rows, #rows > 0 and 1 or 0
            setHighlight(items[index], true)
        end
        function cursor:Move(direction)
            if #items <= 1 then return end
            setHighlight(items[index], false)
            index = (index - 1 + direction) % #items + 1
            setHighlight(items[index], true)
            local row = items[index].button
            local top = row.AbsolutePosition.Y - scroll.AbsolutePosition.Y + scroll.CanvasPosition.Y
            local bottom = top + row.AbsoluteSize.Y
            local offset = scroll.CanvasPosition.Y
            if top < offset then offset = top
            elseif bottom > offset + scroll.AbsoluteWindowSize.Y then offset = bottom - scroll.AbsoluteWindowSize.Y end
            scroll.CanvasPosition = Vector2.new(0, math.clamp(offset, 0,
                math.max(0, scroll.AbsoluteCanvasSize.Y - scroll.AbsoluteWindowSize.Y)))
        end
        function cursor:Activate()
            local row = items[index]
            if row and os.clock() - lastSubmit > 0.08 then
                lastSubmit = os.clock()
                row.activate()
            end
        end
        function cursor:Key(key, focused)
            if key == Enum.KeyCode.Up then self:Move(-1); return true end
            if key == Enum.KeyCode.Down then self:Move(1); return true end
            if key == Enum.KeyCode.Return or key == Enum.KeyCode.KeypadEnter then
                if not focused then self:Activate() end
                return true
            end
            return false
        end
        return cursor
    end

    local searchCursor = listCursor(SearchResults, Theme.Element)
    local searchEntries, resultRows = {}, {}
    local entryCount, focusVersion = 0, 0
    local searchRefreshQueued, clearHighlight

    local function openSearchResult(entry)
        local target = entry and entry.target
        if not target or not target.Parent or not target.Visible or _destroyed then return end
        if clearHighlight then clearHighlight() end
        focusVersion = focusVersion + 1
        local version = focusVersion
        SearchBox.Text = ""
        SearchBox:ReleaseFocus()
        closeOverlays()
        entry.selectTab()
        local page = entry.page
        if not page then return end
        if entry.section and entry.section.Open then entry.section.Open() end

        task.spawn(function()
            RunService.Heartbeat:Wait()
            RunService.Heartbeat:Wait()
            if _destroyed or version ~= focusVersion or not page.Visible or not target:IsDescendantOf(page) then return end
            local offset = target.AbsolutePosition.Y - page.AbsolutePosition.Y + page.CanvasPosition.Y
            local limit = math.max(0, page.AbsoluteCanvasSize.Y - page.AbsoluteWindowSize.Y)
            page.CanvasPosition = Vector2.new(page.CanvasPosition.X, math.clamp(offset - 8, 0, limit))

            local outline = target:FindFirstChildOfClass("UIStroke")
            local originalColor, originalThickness
            if outline then
                originalColor, originalThickness = outline.Color, outline.Thickness
            else
                outline = stroke(target, Theme.AccentA, 2)
            end
            outline.Color, outline.Thickness = Theme.AccentA, 2
            local function restore()
                if clearHighlight ~= restore then return end
                clearHighlight = nil
                if not outline.Parent then return end
                if originalColor then
                    outline.Color, outline.Thickness = originalColor, originalThickness
                else
                    outline:Destroy()
                end
            end
            clearHighlight = restore
            task.delay(1.6, restore)
        end)
    end

    local function newResultRow(index)
        local button = new("TextButton", {
            Size = UDim2.new(1, -6, 0, 42), BackgroundColor3 = Theme.Element,
            Text = "", LayoutOrder = index,
        }, SearchResults)
        corner(button, UDim.new(0, 4))
        local title = new("TextLabel", {
            Size = UDim2.new(1, -16, 0, 16), Position = UDim2.fromOffset(8, 5),
            BackgroundTransparency = 1, TextColor3 = Theme.Text, TextSize = 12,
            Font = Enum.Font.BuilderSansMedium, TextXAlignment = Enum.TextXAlignment.Left,
            TextTruncate = Enum.TextTruncate.AtEnd,
        }, button)
        local context = new("TextLabel", {
            Size = UDim2.new(1, -16, 0, 14), Position = UDim2.fromOffset(8, 23),
            BackgroundTransparency = 1, TextColor3 = Theme.TextDim, TextSize = 10,
            Font = Enum.Font.BuilderSansMedium, TextXAlignment = Enum.TextXAlignment.Left,
            TextTruncate = Enum.TextTruncate.AtEnd,
        }, button)
        local row = { button = button, title = title, context = context }
        row.activate = function() openSearchResult(row.entry) end
        addConnection(button.Activated:Connect(row.activate))
        resultRows[index] = row
        return row
    end

    local function refreshSearch()
        local query = SearchBox.Text:lower():match("^%s*(.-)%s*$"):gsub("%s+", " ")
        local searching = query ~= ""
        TabContainer.Visible = not searching
        SearchResults.Visible = searching
        if not searching then
            searchCursor:Set({})
            for _, row in ipairs(resultRows) do row.entry = nil end
            return
        end

        local words, matches = {}, {}
        for word in query:gmatch("%S+") do words[#words + 1] = word end
        for target, entry in pairs(searchEntries) do
            local match = target.Parent ~= nil and target.Visible
            for _, word in ipairs(words) do
                if not entry.keywords:find(word, 1, true) then match = false; break end
            end
            if match then
                local start = entry.titleKey:find(query, 1, true)
                if entry.titleKey == query then
                    entry.rank = 0
                elseif start then
                    entry.rank = start == 1 and 1 or 2
                else
                    entry.rank = 3
                end
                matches[#matches + 1] = entry
            end
        end
        table.sort(matches, function(a, b)
            if a.rank ~= b.rank then return a.rank < b.rank end
            if a.kind ~= b.kind then return a.kind < b.kind end
            return a.order < b.order
        end)

        NoResults.Visible = #matches == 0
        local visible = {}
        for index, entry in ipairs(matches) do
            local row = resultRows[index] or newResultRow(index)
            row.entry, row.title.Text, row.context.Text = entry, entry.title, entry.context
            row.button.Visible = true
            visible[index] = row
        end
        searchCursor:Set(visible)
        for index = #matches + 1, #resultRows do
            local row = resultRows[index]
            row.entry, row.button.Visible = nil, false
        end
    end

    local function queueSearchRefresh()
        if _destroyed or searchRefreshQueued or not SearchResults.Visible then return end
        searchRefreshQueued = true
        task.defer(function()
            searchRefreshQueued = false
            if not _destroyed then refreshSearch() end
        end)
    end

    local function indexSearchEntry(entry)
        if type(entry.title) ~= "string" or entry.title == "" then return end
        local target = entry.target
        entryCount = entryCount + 1
        entry.order, entry.titleKey = entryCount, entry.title:lower()
        entry.keywords = (entry.title .. " " .. entry.context .. " " .. tostring(entry.description or "")):lower()
        searchEntries[target] = entry
        target:GetPropertyChangedSignal("Visible"):Connect(queueSearchRefresh)
        target.Destroying:Connect(function()
            searchEntries[target] = nil
            queueSearchRefresh()
        end)
        queueSearchRefresh()
    end

    addConnection(SearchBox:GetPropertyChangedSignal("Text"):Connect(function()
        SearchResults.CanvasPosition = Vector2.zero
        refreshSearch()
    end))
    addConnection(SearchBox.Focused:Connect(bringToFront))
    addConnection(SearchBox.FocusLost:Connect(function(enterPressed)
        if enterPressed and SearchResults.Visible then searchCursor:Activate() end
    end))
    navigateSearch = function(key, focused)
        if key == Enum.KeyCode.Escape and (SearchResults.Visible or focused == SearchBox) then
            SearchBox.Text = ""
            SearchBox:ReleaseFocus()
            return true
        end
        if not SearchResults.Visible then return false end
        return searchCursor:Key(key, focused == SearchBox)
    end

    local function handleKeyboard(key, processed, focused)
        if registry.active ~= Window then return end
        if rebindKey and not focused then
            if key == Enum.KeyCode.Escape then rebindKey.Cancel()
            else rebindKey.Set(key, false) end
            return
        end
        if not isMinimized then
            if Overlay.Visible then
                if key == Enum.KeyCode.Escape then closeOverlays(); return end
                if overlayKeyboard and overlayKeyboard(key, focused) then return end
            end
            if (not focused or focused == SearchBox) and navigateSearch(key, focused) then return end
        end
        if processed or focused then return end
        if key == toggleKey then Window:SetMinimized(not isMinimized); return end
        if key == Enum.KeyCode.F
            and (UserInputService:IsKeyDown(Enum.KeyCode.LeftControl) or UserInputService:IsKeyDown(Enum.KeyCode.RightControl)) then
            Window:FocusSearch()
            return
        end
        for binding in pairs(keybinds) do
            if binding.Get() == key then safeCall(binding.Fire, key) end
        end
    end
    addConnection(UserInputService.InputBegan:Connect(function(input, processed)
        if input.UserInputType == Enum.UserInputType.Keyboard then
            handleKeyboard(input.KeyCode, processed, UserInputService:GetFocusedTextBox())
        end
    end))

    local Tooltip = new("TextLabel", {
        Name = "Tooltip", BackgroundColor3 = Theme.Panel, ZIndex = 150, Visible = false,
        Text = "", TextColor3 = Theme.Text, TextSize = 12, TextWrapped = true, Font = Enum.Font.BuilderSansMedium,
        TextXAlignment = Enum.TextXAlignment.Left,
    }, ScreenGui)
    corner(Tooltip, UDim.new(0, 6))
    stroke(Tooltip)
    padding(Tooltip, 9, 9, 5, 5)

    local function attachTooltip(instance, value)
        if type(value) ~= "string" or value == "" then return end
        local function position()
            local screen = viewport()
            local pos = UserInputService:GetMouseLocation() - ScreenGui.AbsolutePosition
            local width, height = Tooltip.Size.X.Offset, Tooltip.Size.Y.Offset
            local y = pos.Y + 16
            if y + height > screen.Y - 6 then y = pos.Y - height - 8 end
            Tooltip.Position = UDim2.fromOffset(
                math.clamp(pos.X + 12, 6, math.max(6, screen.X - width - 6)),
                math.clamp(y, 6, math.max(6, screen.Y - height - 6)))
        end
        instance.MouseEnter:Connect(function()
            local screen = viewport()
            local width = math.max(1, math.min(260, screen.X - 12))
            local bounds = TextService:GetTextSize(value, 12, Tooltip.Font, Vector2.new(math.max(1, width - 18), 1000))
            Tooltip.Text = value
            Tooltip.Size = UDim2.fromOffset(math.min(width, bounds.X + 18), math.min(math.max(1, screen.Y - 12), bounds.Y + 10))
            Tooltip.Visible = true
            position()
        end)
        instance.MouseMoved:Connect(position)
        instance.MouseLeave:Connect(function() Tooltip.Visible = false end)
        instance.Destroying:Connect(function()
            if not _destroyed then Tooltip.Visible = false end
        end)
    end

    local toasts, toastById = {}, {}
    local function notify(titleText, text, duration, kind)
        if _destroyed then return end
        local options = type(titleText) == "table" and titleText or {
            Title = titleText, Text = text, Duration = duration, Tone = kind,
        }
        local id = options.Id
        if id and toastById[id] then toastById[id]:Dismiss() end
        while #toasts >= 4 do toasts[1]:Dismiss() end

        local toast = new("Frame", {
            Name = "Toast", Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y,
            BackgroundColor3 = Theme.Panel, ZIndex = 250, AnchorPoint = Vector2.new(0, 0),
        }, ToastHolder)
        corner(toast, UDim.new(0, 9))
        stroke(toast)
        local accent = new("Frame", {
            Size = UDim2.new(0, 3, 1, -14), Position = UDim2.fromOffset(5, 7),
            BackgroundColor3 = toneColor(options.Tone), BorderSizePixel = 0,
        }, toast)
        corner(accent, UDim.new(0, 2))
        local column = new("Frame", {
            Size = UDim2.new(1, -54, 0, 0), Position = UDim2.fromOffset(15, 0),
            AutomaticSize = Enum.AutomaticSize.Y, BackgroundTransparency = 1,
        }, toast)
        padding(column, 0, 0, 8, 8)
        new("UIListLayout", { SortOrder = Enum.SortOrder.LayoutOrder, Padding = UDim.new(0, 3) }, column)
        local function addText(value, color, size, font, order)
            return new("TextLabel", {
                Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, LayoutOrder = order,
                BackgroundTransparency = 1, Text = tostring(value), TextColor3 = color, TextSize = size,
                TextWrapped = true, TextXAlignment = Enum.TextXAlignment.Left, Font = font,
            }, column)
        end
        addText(options.Title or "Notification", Theme.Text, 13, Enum.Font.BuilderSansBold, 1)
        if options.Text and options.Text ~= "" then
            addText(options.Text, Theme.TextDim, 12, Enum.Font.BuilderSansMedium, 2)
        end
        local close = new("TextButton", {
            Size = UDim2.fromOffset(30, 30), Position = UDim2.new(1, -35, 0, 4),
            BackgroundTransparency = 1, Text = "×", TextSize = 18, TextColor3 = Theme.TextDim,
            Font = Enum.Font.BuilderSansMedium,
        }, toast)
        local handle = {}
        local dismissed = false
        function handle:Dismiss()
            if dismissed then return end
            dismissed = true
            local index = table.find(toasts, self)
            if index then table.remove(toasts, index) end
            if id and toastById[id] == self then toastById[id] = nil end
            toast:Destroy()
        end
        close.Activated:Connect(function() handle:Dismiss() end)
        toasts[#toasts + 1] = handle
        if id then toastById[id] = handle end
        local lifespan = finite(options.Duration) and options.Duration or 4
        if lifespan > 0 then task.delay(lifespan, function() if not _destroyed then handle:Dismiss() end end) end
        return handle
    end

    function Window:Notify(title, text, duration, kind)
        return notify(title, text, duration, kind)
    end

    function Window:Confirm(options)
        if _destroyed then return end
        options = options or {}
        bringToFront()
        local screen = viewport()
        local width = math.min(400, math.max(1, screen.X - 24))
        local message = tostring(options.Text or "")
        local textHeight = TextService:GetTextSize(message, 13, Enum.Font.BuilderSansMedium,
            Vector2.new(math.max(1, width - 42), 1000)).Y
        local messageHeight = math.clamp(textHeight + 4, 34, math.max(34, math.min(250, screen.Y - 110)))
        local dialog = new("Frame", {
            Name = "Confirmation", Size = UDim2.fromOffset(width, messageHeight + 100),
            Position = UDim2.fromScale(0.5, 0.5), AnchorPoint = Vector2.new(0.5, 0.5),
            BackgroundColor3 = Theme.Panel, Active = true, Visible = false, ZIndex = 115,
        }, Overlay)
        corner(dialog, UDim.new(0, 12))
        stroke(dialog)
        new("TextLabel", {
            Size = UDim2.new(1, -32, 0, 24), Position = UDim2.fromOffset(16, 11),
            BackgroundTransparency = 1, Text = options.Title or "Confirm", TextColor3 = Theme.Text,
            TextSize = 16, TextTruncate = Enum.TextTruncate.AtEnd,
            TextXAlignment = Enum.TextXAlignment.Left, Font = Enum.Font.BuilderSansBold,
        }, dialog)
        local body = new("ScrollingFrame", {
            Size = UDim2.new(1, -32, 0, messageHeight), Position = UDim2.fromOffset(16, 39),
            CanvasSize = UDim2.fromOffset(0, 0), AutomaticCanvasSize = Enum.AutomaticSize.Y,
            BackgroundTransparency = 1, BorderSizePixel = 0, ScrollBarThickness = 2,
        }, dialog)
        new("TextLabel", {
            Size = UDim2.new(1, -6, 0, 0), AutomaticSize = Enum.AutomaticSize.Y,
            BackgroundTransparency = 1, Text = message, TextWrapped = true, TextColor3 = Theme.TextDim,
            TextSize = 13, TextXAlignment = Enum.TextXAlignment.Left, Font = Enum.Font.BuilderSansMedium,
        }, body)

        local done = false
        local function finish(accepted)
            if done then return end
            done = true
            closeOverlays()
            dialog:Destroy()
            safeCall(options.Callback, accepted)
        end
        local function action(text, primary, activate)
            local box = new("TextButton", {
                Size = UDim2.new(0.5, -20, 0, 34), Position = UDim2.new(primary and 0.5 or 0,
                    primary and 4 or 16, 1, -46),
                Text = text, TextTruncate = Enum.TextTruncate.AtEnd, TextSize = 13, Font = Enum.Font.BuilderSansBold,
                TextColor3 = primary and not options.Danger and Theme.AccentText or (primary and Theme.Error or Theme.Text),
                BackgroundColor3 = primary and not options.Danger and Theme.AccentA or Theme.ElementAlt,
            }, dialog)
            corner(box, UDim.new(0, 6))
            stroke(box, primary and options.Danger and Theme.Error or Theme.Border)
            box.Activated:Connect(activate)
            local focus = stroke(box, Theme.AccentA, 2)
            focus.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
            focus.Enabled = not primary
            return focus
        end
        local cancelFocus = action(options.CancelText or "Cancel", false, function() finish(false) end)
        local confirmFocus = action(options.ConfirmText or "Confirm", true, function() finish(true) end)
        local confirmSelected = false
        openOverlay(function()
            if done then return end
            done = true
            dialog:Destroy()
            safeCall(options.Callback, false)
        end, function(key)
            if key == Enum.KeyCode.Left or key == Enum.KeyCode.Right or key == Enum.KeyCode.Tab then
                if key == Enum.KeyCode.Tab then confirmSelected = not confirmSelected
                else confirmSelected = key == Enum.KeyCode.Right end
                cancelFocus.Enabled, confirmFocus.Enabled = not confirmSelected, confirmSelected
                return true
            end
            if key == Enum.KeyCode.Return or key == Enum.KeyCode.KeypadEnter then
                finish(confirmSelected)
                return true
            end
        end)
        Overlay.BackgroundColor3 = Color3.new()
        Overlay.BackgroundTransparency = 0.4
        dialog.Visible = true
        return { Close = function() finish(false) end }
    end

    function Window:SetWatermark(text, visible)
        if wmText.Text ~= text then wmText.Text = text end
        if Watermark.Visible == visible then return end
        Watermark.Visible = visible
        tw(Watermark, TweenInfo.new(0.3), { Position = visible and UDim2.new(0, 20, 0, 20) or UDim2.new(0, 20, 0, -40) })
    end
    
    local function profilePath(value)
        local name = profileName(value or config.ConfigName or "default")
        if name then return profiles .. "/" .. name .. ".json", name end
    end

    local function configError(message)
        notify("Config", message, 3, "error")
        return false, message
    end

    function Window:SaveConfig(value)
        local path, name = profilePath(value)
        if not path then return configError("Invalid profile name") end
        local ok, err = writeData(path, { version = 2, values = FlagStore })
        if not ok then return configError("Could not save " .. name .. ": " .. tostring(err)) end
        notify("Config", "Saved " .. name, 2, "success")
        return true
    end

    function Window:LoadConfig(value, silent)
        local path, name = profilePath(value)
        if not path then return configError("Invalid profile name") end
        local profile = readData(path)
        if not profile or profile.version ~= 2 or type(profile.values) ~= "table" then
            return configError("Profile missing or invalid: " .. name)
        end

        local applied = {}
        for flag, setting in pairs(profile.values) do
            local record = ComponentsRegistry[flag]
            if record then
                local ok, accepted = pcall(record.Set, setting, true)
                if ok and accepted ~= false then applied[#applied + 1] = { flag = flag, record = record } end
            end
        end
        if not silent then
            table.sort(applied, function(a, b)
                if a.record.Action ~= b.record.Action then return not a.record.Action end
                return a.flag < b.flag
            end)
            for _, entry in ipairs(applied) do
                if ComponentsRegistry[entry.flag] == entry.record then safeCall(entry.record.Notify) end
            end
            notify("Config", "Loaded " .. name, 2, "success")
        end
        return true
    end

    function Window:GetAutoLoad()
        local preference = readData(folder .. "/autoload.json")
        return preference and profileName(preference.name)
    end

    function Window:SetAutoLoad(value)
        local name = value and profileName(value)
        if value ~= nil and value ~= false and not name then return configError("Invalid profile name") end
        local ok, err = writeData(folder .. "/autoload.json", { name = name })
        if not ok then return configError(tostring(err)) end
        return true
    end

    function Window:DeleteConfig(value)
        local path, name = profilePath(value)
        if not path then return configError("Invalid profile name") end
        if not storage or not storage.Delete then return configError("Profile deletion is unavailable") end
        local ok, err = pcall(storage.Delete, path)
        if not ok then return configError(tostring(err)) end
        if self:GetAutoLoad() == name then self:SetAutoLoad(nil) end
        notify("Config", "Deleted " .. name, 2, "success")
        return true
    end

    function Window:GetConfigs()
        local names, seen = {}, {}
        if not storage or not storage.List then return names end
        local ok, files = pcall(storage.List, profiles)
        if not ok or type(files) ~= "table" then return names end
        for _, file in ipairs(files) do
            if type(file) == "string" then
                local name = profileName(file:gsub("\\", "/"):match("([^/]+)%.json$"))
                if name and not seen[name] then
                    names[#names + 1], seen[name] = name, true
                end
            end
        end
        table.sort(names, function(a, b)
            if a:lower() == b:lower() then return a < b end
            return a:lower() < b:lower()
        end)
        return names
    end

    function Window:Destroy()
        if _destroyed then return end
        _destroyed = true
        closeOverlays()
        saveLayout()
        if Window.OnUnloadCallbacks then
            for _, cb in ipairs(Window.OnUnloadCallbacks) do pcall(cb) end
        end
        disconnectAll()
        table.clear(ComponentsRegistry)
        table.clear(FlagStore)
        if ScreenGui and ScreenGui.Parent then
            ScreenGui:Destroy()
        end
        registry.windows[configId] = nil
        if registry.active == Window then
            local nextWindow
            for _, candidate in pairs(registry.windows) do
                if not nextWindow or candidate.DisplayOrder > nextWindow.DisplayOrder then nextWindow = candidate end
            end
            registry.active = nextWindow
        end
    end
    
    function Window:OnUnload(cb)
        if type(cb) == "function" then
            if not Window.OnUnloadCallbacks then Window.OnUnloadCallbacks = {} end
            table.insert(Window.OnUnloadCallbacks, cb)
        end
    end
    
    local function isEnabled(root)
        return root.Parent ~= nil and root.Visible and root:GetAttribute("SleepyUIDisabled") ~= true
    end

    local function setControlEnabled(root, enabled)
        local disabled = enabled == false
        root:SetAttribute("SleepyUIDisabled", disabled)
        for _, child in ipairs(root:GetDescendants()) do
            if child:IsA("GuiButton") then child.Interactable = not disabled
            elseif child:IsA("TextBox") then
                child.TextEditable = not disabled
                if disabled then child:ReleaseFocus() end
            end
        end
        local outline = root:FindFirstChildOfClass("UIStroke")
        if outline then outline.Transparency = disabled and 0.55 or 0 end
    end

    local function attachSelection(instance)
        local outline = stroke(instance, Theme.AccentA, 2)
        outline.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
        outline.Enabled = false
        instance.SelectionGained:Connect(function() outline.Enabled = instance.Interactable end)
        instance.SelectionLost:Connect(function() outline.Enabled = false end)
        instance:GetPropertyChangedSignal("Interactable"):Connect(function()
            if not instance.Interactable then outline.Enabled = false end
        end)
    end

    local function decorateControl(root, cfg, handle, onDisable)
        function handle:SetVisible(value)
            if root.Parent then root.Visible = value ~= false end
            if value == false and onDisable then onDisable() end
        end
        function handle:SetEnabled(value)
            if root.Parent then setControlEnabled(root, value ~= false) end
            if value == false and onDisable then onDisable() end
        end
        function handle:IsEnabled() return isEnabled(root) end
        for _, child in ipairs(root:GetDescendants()) do
            if child:IsA("GuiButton") then attachSelection(child) end
        end
        if cfg.Visible == false then handle:SetVisible(false) end
        if cfg.Disabled then handle:SetEnabled(false) end
        return handle
    end

    local function valueControl(root, cfg, getValue, setValue, options)
        options = options or {}
        local handle, disposed, record = {}, false, nil
        local flag = cfg.Flag
        local function cleanup()
            if disposed then return end
            disposed = true
            if flag and ComponentsRegistry[flag] == record then
                ComponentsRegistry[flag], FlagStore[flag] = nil, nil
            end
            if options.Cleanup then options.Cleanup() end
        end

        function handle.Get() return getValue() end
        function handle.Set(first, second, third)
            if disposed or _destroyed then return false end
            local accepted
            if first == handle then accepted = setValue(second, third)
            else accepted = setValue(first, second) end
            if record and ComponentsRegistry[flag] == record and accepted ~= false then
                FlagStore[flag] = options.Save and options.Save() or getValue()
            end
            return accepted
        end
        function handle.Destroy()
            if disposed then return end
            cleanup()
            root:Destroy()
        end
        root.Destroying:Connect(cleanup)

        if type(flag) == "string" and flag ~= "" then
            record = {
                Action = options.Action == true,
                Set = options.Load or handle.Set,
                Notify = function() safeCall(options.Changed or cfg.Callback, getValue()) end,
            }
            ComponentsRegistry[flag] = record
            FlagStore[flag] = options.Save and options.Save() or getValue()
        end
        return decorateControl(root, cfg, handle, options.OnDisable)
    end

    function Window:Tab(tabConfig)
        tabConfig = tabConfig or {}
        local title = tabConfig.Title or "Tab"
        local Tab = { Title = title }
        tabs[#tabs + 1] = Tab
        
        local TabBtn = new("TextButton", { Size = UDim2.new(1, -3, 0, 36), BackgroundTransparency = 1, Text = "", AutoButtonColor = false }, TabContainer)
        TabBtn:SetAttribute("TabName", title)
        layoutTabButton(TabBtn)
        local tbBg = new("Frame", { Size = UDim2.new(1, 0, 1, 0), BackgroundColor3 = Theme.Hover, BackgroundTransparency = 1 }, TabBtn)
        corner(tbBg, UDim.new(0, 4))
        local tbInd = new("Frame", { Size = UDim2.new(0, 3, 0, 16), Position = UDim2.new(0, 6, 0.5, -8), BackgroundColor3 = Theme.AccentA, BackgroundTransparency = 1 }, TabBtn)
        corner(tbInd, UDim.new(1, 0))
        local Ico = new("ImageLabel", { Size = UDim2.new(0, 16, 0, 16), Position = UDim2.new(0, 15, 0.5, -8), BackgroundTransparency = 1, ImageColor3 = Theme.TextDim }, TabBtn)
        applyIcon(Ico, type(tabConfig.Icon) == "string" and tabConfig.Icon or "list")
        local Lbl = new("TextLabel", { Size = UDim2.new(1, -42, 1, 0), Position = UDim2.fromOffset(36, 0), BackgroundTransparency = 1, Text = title, TextColor3 = Theme.TextDim, TextSize = 12, Font = Enum.Font.BuilderSansMedium, TextXAlignment = Enum.TextXAlignment.Left, TextTruncate = Enum.TextTruncate.AtEnd }, TabBtn)
        
        local Page = new("ScrollingFrame", { Size = UDim2.new(1, -10, 1, -60), Position = UDim2.new(0, 5, 0, 55), BackgroundTransparency = 1, ScrollBarThickness = 2, ScrollBarImageColor3 = Theme.Border, CanvasSize = UDim2.new(0, 0, 0, 0), Visible = false }, PagesFolder)
        local PUIList = new("UIListLayout", { SortOrder = Enum.SortOrder.LayoutOrder, Padding = UDim.new(0, 6) }, Page)
        new("UIPadding", { PaddingTop = UDim.new(0, 5), PaddingLeft = UDim.new(0, 5), PaddingRight = UDim.new(0, 5), PaddingBottom = UDim.new(0, 10) }, Page)
        
        PUIList.Padding = UDim.new(0, spacing)
        PUIList:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function()
            Page.CanvasSize = UDim2.new(0, 0, 0, PUIList.AbsoluteContentSize.Y + 15)
        end)
        layoutPage(Page)
        
        local function setActive(active)
            tw(tbBg, TweenInfo.new(0.2), { BackgroundTransparency = active and 0 or 1 })
            tw(tbInd, TweenInfo.new(0.2), { BackgroundTransparency = active and 0 or 1 })
            tw(Ico, TweenInfo.new(0.2), { ImageColor3 = active and Theme.Text or Theme.TextDim })
            tw(Lbl, TweenInfo.new(0.2), { TextColor3 = active and Theme.Text or Theme.TextDim })
            Lbl.Font = active and Enum.Font.BuilderSansBold or Enum.Font.BuilderSansMedium
        end
        
        TabBtn.MouseEnter:Connect(function() if activeTab ~= Tab then tw(tbBg, TweenInfo.new(0.2), { BackgroundTransparency = 0.5 }) end end)
        TabBtn.MouseLeave:Connect(function() if activeTab ~= Tab then tw(tbBg, TweenInfo.new(0.2), { BackgroundTransparency = 1 }) end end)
        local function selectTab()
            bringToFront()
            if activeTab == Tab or not TabBtn.Parent then return end
            if activeTab then activeTab.Deselect() end
            activeTab = Tab
            setActive(true)
            showPage(Page, title)
            closeOverlays()
        end
        TabBtn.Activated:Connect(selectTab)
        attachSelection(TabBtn)
        Tab.Deselect = function() setActive(false) end
        Tab.Select = selectTab
        function Tab:Destroy()
            if not TabBtn.Parent then return end
            local index = table.find(tabs, self)
            if index then table.remove(tabs, index) end
            TabBtn:Destroy()
            Page:Destroy()
            if activeTab == self then
                activeTab = nil
                if tabs[1] then tabs[1]:Select()
                else PageTitle.Text = "" end
            end
        end
        indexSearchEntry({ target = TabBtn, title = title, context = "Tab", kind = 2, selectTab = selectTab })

        local function indexFeature(cfg, target)
            local section = cfg.Section
            local context = section and section.Title and (title .. " / " .. section.Title) or title
            indexSearchEntry({
                target = target, title = cfg.Title, context = context,
                description = tostring(cfg.Desc or cfg.Description or "") .. " " .. tostring(cfg.Keywords or ""),
                kind = 0, page = Page, section = section, selectTab = selectTab,
            })
        end
        
        if not activeTab then selectTab() end
        
        function Tab:Section(secConfig)
            secConfig = secConfig or {}
            local secTitle = secConfig.Title or "Section"
            local open = secConfig.Default == nil and true or secConfig.Default
            
            local SecHolder = new("Frame", { Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, BackgroundColor3 = Theme.ElementAlt, ClipsDescendants = true }, Page)
            corner(SecHolder, UDim.new(0, 6))
            stroke(SecHolder)
            
            local Top = new("TextButton", { Size = UDim2.new(1, 0, 0, 30), BackgroundTransparency = 1, Text = "", AutoButtonColor = false }, SecHolder)
            local SLbl = new("TextLabel", { Size = UDim2.new(1, -30, 1, 0), Position = UDim2.new(0, 10, 0, 0), BackgroundTransparency = 1, Text = secTitle, TextColor3 = Theme.Text, TextSize = 12, Font = Enum.Font.BuilderSansBold, TextXAlignment = Enum.TextXAlignment.Left }, Top)
            local Arr = new("ImageLabel", { Size = UDim2.new(0, 16, 0, 16), Position = UDim2.new(1, -22, 0.5, -8), BackgroundTransparency = 1, Image = "rbxassetid://10709790948", ImageColor3 = Theme.TextDim, Rotation = open and 180 or 0 }, Top)
            
            local Content = new("Frame", { Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, Position = UDim2.new(0, 0, 0, 30), BackgroundTransparency = 1, Visible = open }, SecHolder)
            local CList = new("UIListLayout", { SortOrder = Enum.SortOrder.LayoutOrder, Padding = UDim.new(0, 6) }, Content)
            new("UIPadding", { PaddingTop = UDim.new(0, 4), PaddingBottom = UDim.new(0, 8), PaddingLeft = UDim.new(0, 8), PaddingRight = UDim.new(0, 8) }, Content)
            
            local function setOpen(value)
                if open == value then return end
                open = value
                tw(Arr, TweenInfo.new(0.2), { Rotation = open and 180 or 0 })
                Content.Visible = open
            end
            Top.Activated:Connect(function() setOpen(not open) end)
            attachSelection(Top)

            local section = {
                Title = secTitle,
                ContentFrame = Content,
                Open = function() setOpen(true) end,
                Get = function() return open end,
                Set = function(_, value) setOpen(value == true) end,
                Destroy = function() SecHolder:Destroy() end,
                Clear = function()
                    for _, child in ipairs(Content:GetChildren()) do
                        if not child:IsA("UIListLayout") and not child:IsA("UIPadding") then child:Destroy() end
                    end
                end,
            }
            indexSearchEntry({
                target = SecHolder, title = secTitle, context = title, kind = 1,
                page = Page, section = section, selectTab = selectTab,
            })
            return section
        end
        
        function Tab:Divider(cfg)
            cfg = cfg or {}
            local targetParent = (type(cfg) == "table" and cfg.Section and cfg.Section.ContentFrame) or Page
            local holder = new("Frame", { Size = UDim2.new(1, 0, 0, 12), BackgroundTransparency = 1 }, targetParent)
            new("Frame", { Size = UDim2.new(1, -20, 0, 1), Position = UDim2.new(0.5, 0, 0.5, 0), AnchorPoint = Vector2.new(0.5, 0.5), BackgroundColor3 = Theme.Border }, holder)
        end
        
        function Tab:Label(cfg)
            local text = type(cfg) == "string" and cfg or (cfg.Text or "Label")
            local targetParent = (type(cfg) == "table" and cfg.Section and cfg.Section.ContentFrame) or Page
            local Holder = new("Frame", { Size = UDim2.new(1, 0, 0, 24), AutomaticSize = Enum.AutomaticSize.Y, BackgroundTransparency = 1 }, targetParent)
            padding(Holder, 10, 10, 4, 4)
            local Lbl = new("TextLabel", {
                Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y,
                BackgroundTransparency = 1, Text = text, TextColor3 = Theme.TextDim,
                TextSize = 12, Font = Enum.Font.BuilderSansMedium,
                TextXAlignment = Enum.TextXAlignment.Left, TextYAlignment = Enum.TextYAlignment.Top,
                TextWrapped = true,
            }, Holder)
            
            local options = type(cfg) == "table" and cfg or {}
            return valueControl(Holder, options, function() return Lbl.Text end, function(value)
                Lbl.Text = tostring(value or "")
            end)
        end
        Tab.Paragraph = Tab.Label
        
        local function elementFrame(cfg, controlWidth)
            local targetParent = (cfg.Section and cfg.Section.ContentFrame) or Page
            local f = new("Frame", { Size = UDim2.new(1, 0, 0, 36), BackgroundColor3 = Theme.Element }, targetParent)
            corner(f, UDim.new(0, 6))
            stroke(f)
            local control = new("Frame", { BackgroundTransparency = 1, AnchorPoint = Vector2.new(1, 0) }, f)
            local title = new("TextLabel", {
                BackgroundTransparency = 1, Text = cfg.Title or "Element", TextColor3 = Theme.Text,
                TextSize = 12, Font = Enum.Font.BuilderSansMedium,
                TextXAlignment = Enum.TextXAlignment.Left, TextTruncate = Enum.TextTruncate.AtEnd,
            }, f)
            local description = cfg.Desc or cfg.Description
            local desc
            if description and description ~= "" then
                desc = new("TextLabel", {
                    BackgroundTransparency = 1, Text = description, TextColor3 = Theme.TextDim,
                    TextSize = 11, Font = Enum.Font.BuilderSansMedium,
                    TextXAlignment = Enum.TextXAlignment.Left, TextYAlignment = Enum.TextYAlignment.Top,
                    TextWrapped = true, TextTruncate = Enum.TextTruncate.AtEnd,
                }, f)
            end

            local singleLineWidth
            if desc then
                local bounds = TextService:GetTextSize(description, desc.TextSize, desc.Font, Vector2.new(100000, 10000))
                if bounds.Y <= 14 then singleLineWidth = bounds.X end
            end
            local lastWidth
            local function layout()
                local width = f.AbsoluteSize.X
                if width <= 0 or width == lastWidth then return end
                lastWidth = width
                local innerWidth = math.max(1, width - 20)
                local controlSize = math.min(controlWidth, innerWidth)
                local inlineWidth = innerWidth - controlSize - 10
                local stacked = inlineWidth < 108
                local textWidth = stacked and innerWidth or inlineWidth
                local textHeight = 16
                if desc then
                    local descHeight = singleLineWidth and textWidth >= singleLineWidth and 14 or 28
                    desc.Size = UDim2.fromOffset(textWidth, descHeight)
                    textHeight = textHeight + 2 + descHeight
                end

                local rowHeight = stacked and textHeight + rowUnit + 12 or math.max(rowUnit, textHeight + 12)
                local top = stacked and 7 or math.floor((rowHeight - textHeight) / 2)
                title.Size = UDim2.fromOffset(textWidth, 16)
                title.Position = UDim2.fromOffset(10, top)
                if desc then desc.Position = UDim2.fromOffset(10, top + 18) end
                control.Size = UDim2.fromOffset(controlSize, rowUnit)
                control.Position = UDim2.new(1, -10, 0, stacked and textHeight + 8 or (rowHeight - rowUnit) / 2)
                f.Size = UDim2.new(1, 0, 0, rowHeight)
            end
            f:GetPropertyChangedSignal("AbsoluteSize"):Connect(layout)
            layout()
            attachTooltip(f, cfg.Tooltip)
            indexFeature(cfg, f)
            return f, control
        end
        
        function Tab:Button(cfg)
            cfg = cfg or {}
            local frame, control = elementFrame(cfg, 150)
            local primary, danger = cfg.Variant == "primary", cfg.Variant == "danger"
            local base = primary and Theme.AccentA or Theme.ElementAlt
            local foreground = primary and Theme.AccentText or danger and Theme.Error or Theme.Text
            local caption, busy = cfg.ButtonText or "Run", false
            local button = new("TextButton", {
                Size = UDim2.new(1, 0, 0, 32), Position = UDim2.fromScale(0.5, 0.5), AnchorPoint = Vector2.new(0.5, 0.5),
                BackgroundColor3 = base, Text = caption, TextColor3 = foreground,
                Font = Enum.Font.BuilderSansBold, TextSize = 12, TextTruncate = Enum.TextTruncate.AtEnd,
                AutoButtonColor = false,
            }, control)
            corner(button, UDim.new(0, 7))
            stroke(button, danger and Theme.Error or Theme.Border)
            button.MouseEnter:Connect(function()
                if isEnabled(frame) and not busy then button.BackgroundColor3 = primary and base:Lerp(Theme.Text, 0.16) or Theme.Hover end
            end)
            button.MouseLeave:Connect(function() button.BackgroundColor3 = base end)
            local function fire()
                if not isEnabled(frame) or busy then return false end
                safeCall(cfg.Callback)
                return true
            end
            button.Activated:Connect(fire)
            local handle = { Fire = fire, Destroy = function() frame:Destroy() end }
            function handle:SetBusy(active, text)
                if not frame.Parent then return end
                busy = active == true
                button.Text = busy and (text or "Working…") or caption
                button.Interactable = not busy and isEnabled(frame)
                button.TextTransparency = busy and 0.2 or 0
            end
            decorateControl(frame, cfg, handle)
            local setEnabled = handle.SetEnabled
            function handle:SetEnabled(enabled)
                setEnabled(self, enabled)
                if frame.Parent then button.Interactable = not busy and isEnabled(frame) end
            end
            return handle
        end

        function Tab:Toggle(cfg)
            cfg = cfg or {}
            local EFrame, Control = elementFrame(cfg, 40)
            local state = cfg.Default or false
            if cfg.Flag and FlagStore[cfg.Flag] ~= nil then state = FlagStore[cfg.Flag] end
            local ownsStatus = cfg.Status == true
            local status = cfg.Status
            if ownsStatus then
                status = Window:Status({ Title = cfg.Title, Active = state })
            elseif type(status) == "table" and type(status.SetActive) == "function" then
                status:SetActive(state)
            else
                status = nil
            end
            
            local ToggleBtn = new("TextButton", { Size = UDim2.new(1, 0, 1, 0), BackgroundTransparency = 1, Text = "", ZIndex = 2 }, EFrame)
            local Bg = new("Frame", { Size = UDim2.new(1, 0, 0, 20), Position = UDim2.new(0, 0, 0.5, -10), BackgroundColor3 = state and Theme.AccentA or Theme.ElementAlt }, Control)
            corner(Bg, UDim.new(1, 0))
            stroke(Bg)
            local Dot = new("Frame", { Size = UDim2.new(0, 14, 0, 14), Position = state and UDim2.new(1, -17, 0.5, -7) or UDim2.new(0, 3, 0.5, -7), BackgroundColor3 = Theme.Text }, Bg)
            corner(Dot, UDim.new(1, 0))
            
            local function setState(newState, silent)
                if type(newState) ~= "boolean" then return false end
                state = newState
                tw(Bg, TweenInfo.new(0.25, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), { BackgroundColor3 = state and Theme.AccentA or Theme.ElementAlt })
                tw(Dot, TweenInfo.new(0.25, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), { Position = state and UDim2.new(1, -17, 0.5, -7) or UDim2.new(0, 3, 0.5, -7) })
                if cfg.Flag then FlagStore[cfg.Flag] = state end
                if status then status:SetActive(state) end
                if silent ~= true and cfg.Callback then safeCall(cfg.Callback, state) end
            end
            
            ToggleBtn.Activated:Connect(function()
                if isEnabled(EFrame) then setState(not state, false) end
            end)
            local comp = valueControl(EFrame, cfg, function() return state end, setState, {
                Action = true,
                Cleanup = function()
                    if ownsStatus then status:Destroy()
                    elseif status then status:SetActive(false) end
                end,
            })
            comp.Status = status
            return comp
        end

        function Tab:ToggleGroup(cfg)
            cfg = cfg or {}
            local values = cfg.Values or {}
            local selected = cfg.Default or values[1]
            if cfg.Flag and FlagStore[cfg.Flag] ~= nil then selected = FlagStore[cfg.Flag] end
            
            local Holder = new("Frame", { Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, BackgroundTransparency = 1 }, (cfg.Section and cfg.Section.ContentFrame) or Page)
            new("UIListLayout", { SortOrder = Enum.SortOrder.LayoutOrder, Padding = UDim.new(0, 2) }, Holder)
            indexFeature(cfg, Holder)
            
            local buttons = {}
            local function refresh()
                for val, btn in pairs(buttons) do
                    local on = (val == selected)
                    btn.Dot.BackgroundColor3 = on and Theme.AccentA or Theme.ElementAlt
                    btn.Label.TextColor3 = on and Theme.Text or Theme.TextDim
                end
            end
            
            local function setGroup(val, silent)
                if not buttons[val] then return false end
                selected = val
                refresh()
                if cfg.Flag then FlagStore[cfg.Flag] = selected end
                if silent ~= true and cfg.Callback then safeCall(cfg.Callback, selected) end
            end
            
            for _, val in ipairs(values) do
                local Row = new("Frame", { Size = UDim2.new(1, 0, 0, 32), BackgroundTransparency = 1 }, Holder)
                local Btn = new("TextButton", { Size = UDim2.new(1, 0, 1, 0), BackgroundTransparency = 1, Text = "" }, Row)
                local Dot = new("Frame", { Size = UDim2.new(0, 14, 0, 14), Position = UDim2.new(0, 10, 0.5, -7), BackgroundColor3 = Theme.ElementAlt }, Row)
                corner(Dot, UDim.new(1, 0))
                stroke(Dot)
                local Lbl = new("TextLabel", { Size = UDim2.new(1, -34, 1, 0), Position = UDim2.new(0, 32, 0, 0), BackgroundTransparency = 1, Text = tostring(val), TextColor3 = Theme.TextDim, TextSize = 12, Font = Enum.Font.BuilderSansMedium, TextXAlignment = Enum.TextXAlignment.Left }, Row)
                buttons[val] = { Dot = Dot, Label = Lbl }
                
                Btn.Activated:Connect(function() if isEnabled(Holder) then setGroup(val, false) end end)
            end
            refresh()
            
            return valueControl(Holder, cfg, function() return selected end, setGroup, { Action = true })
        end
        
        function Tab:Slider(cfg)
            cfg = cfg or {}
            local min = cfg.Min or 0
            local max = cfg.Max or 100
            if min > max then min, max = max, min end
            local EFrame, Control = elementFrame(cfg, 204)
            local val = cfg.Default or min
            if cfg.Flag and FlagStore[cfg.Flag] ~= nil then val = FlagStore[cfg.Flag] end
            val = math.clamp(val, min, max)
            
            local SliderBg = new("Frame", { Size = UDim2.new(1, -54, 0, 6), Position = UDim2.new(0, 0, 0.5, -3), BackgroundColor3 = Theme.ElementAlt }, Control)
            corner(SliderBg, UDim.new(1, 0))
            stroke(SliderBg)
            
            local pct = min == max and 1 or (val - min) / (max - min)
            local Fill = new("Frame", { Size = UDim2.new(pct, 0, 1, 0), BackgroundColor3 = Theme.AccentA }, SliderBg)
            corner(Fill, UDim.new(1, 0))
            
            local ValBox = new("TextBox", { Size = UDim2.new(0, 44, 0, 20), Position = UDim2.new(1, 10, 0.5, -10), BackgroundColor3 = Theme.ElementAlt, Text = tostring(val), TextColor3 = Theme.Text, Font = Enum.Font.BuilderSansMedium, TextSize = 11, ClearTextOnFocus = false, Active = true }, SliderBg)
            corner(ValBox, UDim.new(0, 4))
            stroke(ValBox)
            
            local decimals = math.clamp(math.floor(tonumber(cfg.Decimals) or 0), 0, 10)
            local factor = 10 ^ decimals
            local function fmt(n) return string.format("%." .. decimals .. "f", n) end

            local function setValue(newVal, silent)
                if not finite(newVal) then return false end
                val = math.clamp(math.round(newVal * factor) / factor, min, max)
                local p = min == max and 1 or (val - min) / (max - min)
                tw(Fill, TweenInfo.new(0.1), { Size = UDim2.new(p, 0, 1, 0) })
                ValBox.Text = fmt(val)
                if cfg.Flag then FlagStore[cfg.Flag] = val end
                if silent ~= true and cfg.Callback then safeCall(cfg.Callback, val) end
            end
            
            setValue(val, true)
            
            local function updateDrag(input)
                if not isEnabled(EFrame) then return end
                local width = SliderBg.AbsoluteSize.X
                if width <= 0 then return end
                local perc = math.clamp((input.Position.X - SliderBg.AbsolutePosition.X) / width, 0, 1)
                setValue(min + ((max - min) * perc), false)
            end
            
            local trigger = new("TextButton", { Size = UDim2.new(1, 0, 1, 14), Position = UDim2.new(0, 0, 0.5, -7), BackgroundTransparency = 1, Text = "" }, SliderBg)
            trigger.InputBegan:Connect(function(input, gpe)
                if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
                    beginControlDrag(input, updateDrag)
                end
            end)
            
            ValBox.FocusLost:Connect(function()
                local n = tonumber(ValBox.Text)
                if n and isEnabled(EFrame) then setValue(n, false) else ValBox.Text = fmt(val) end
            end)
            
            return valueControl(EFrame, cfg, function() return val end, setValue)
        end

        function Tab:ProgressBar(cfg)
            cfg = cfg or {}
            local frame, control = elementFrame(cfg, 150)
            local bg = new("Frame", {
                Size = UDim2.new(1, 0, 0, 7), Position = UDim2.new(0, 0, 0.5, cfg.ShowValue == false and -3 or 5),
                BackgroundColor3 = Theme.Border, BorderSizePixel = 0,
            }, control)
            corner(bg, UDim.new(1, 0))
            local fill = new("Frame", {
                Size = UDim2.fromScale(0, 1), BackgroundColor3 = toneColor(cfg.Tone), BorderSizePixel = 0,
            }, bg)
            corner(fill, UDim.new(1, 0))
            local label = new("TextLabel", {
                Size = UDim2.new(1, 0, 0, 14), Position = UDim2.new(0, 0, 0.5, -12),
                BackgroundTransparency = 1, TextColor3 = Theme.Text, TextSize = 12, Font = Enum.Font.BuilderSansBold,
                TextXAlignment = Enum.TextXAlignment.Right, Visible = cfg.ShowValue ~= false,
            }, control)
            local progress = 0
            local function set(value)
                if not finite(value) then return false end
                progress = math.clamp(value, 0, 1)
                label.Text = ("%d%%"):format(math.round(progress * 100))
                tw(fill, TweenInfo.new(0.18), { Size = UDim2.fromScale(progress, 1) })
            end
            set(cfg.Default or 0)
            return valueControl(frame, cfg, function() return progress end, set)
        end

        function Tab:Image(cfg)
            cfg = cfg or {}
            local f = new("Frame", { Size = UDim2.new(1, 0, 0, cfg.Height or 100), BackgroundColor3 = Theme.Element }, (cfg.Section and cfg.Section.ContentFrame) or Page)
            corner(f, UDim.new(0, 6))
            stroke(f)
            local img = new("ImageLabel", { Size = UDim2.new(1, 0, 1, 0), BackgroundTransparency = 1, Image = cfg.Image or "", ScaleType = Enum.ScaleType.Crop }, f)
            corner(img, UDim.new(0, 6))
            indexFeature(cfg, f)
            return valueControl(f, cfg, function() return img.Image end, function(id)
                img.Image = tostring(id or "")
            end)
        end
        
        function Tab:TextBox(cfg)
            cfg = cfg or {}
            local EFrame, Control = elementFrame(cfg, 150)
            local val = cfg.Default or ""
            if cfg.Flag and FlagStore[cfg.Flag] ~= nil then val = FlagStore[cfg.Flag] end
            
            local Box = new("TextBox", { Size = UDim2.new(1, 0, 0, 26), Position = UDim2.new(0, 0, 0.5, -13), BackgroundColor3 = Theme.ElementAlt, Text = val, PlaceholderText = cfg.Placeholder or "Enter text...", TextColor3 = Theme.Text, PlaceholderColor3 = Theme.TextDim, Font = Enum.Font.BuilderSansMedium, TextSize = 12, ClearTextOnFocus = false, ClipsDescendants = true }, Control)
            corner(Box, UDim.new(0, 4))
            stroke(Box)
            
            local function setVal(t, silent)
                if type(t) ~= "string" then return false end
                val = t
                Box.Text = val
                if cfg.Flag then FlagStore[cfg.Flag] = val end
                if silent ~= true and cfg.Callback then safeCall(cfg.Callback, val) end
            end
            
            Box.FocusLost:Connect(function()
                if isEnabled(EFrame) then setVal(Box.Text, false)
                else Box.Text = tostring(val) end
            end)
            
            return valueControl(EFrame, cfg, function() return val end, setVal)
        end

        function Tab:Input(cfg)
            cfg = cfg or {}
            local min = cfg.Min or 0
            local max = cfg.Max or 100
            if min > max then min, max = max, min end
            local EFrame, Control = elementFrame(cfg, 150)
            local val = cfg.Default or min
            if cfg.Flag and FlagStore[cfg.Flag] ~= nil then val = FlagStore[cfg.Flag] end
            val = math.clamp(val, min, max)
            
            local Box = new("TextBox", { Size = UDim2.new(1, 0, 0, 26), Position = UDim2.new(0, 0, 0.5, -13), BackgroundColor3 = Theme.ElementAlt, Text = tostring(val), PlaceholderText = "Number...", TextColor3 = Theme.Text, Font = Enum.Font.BuilderSansMedium, TextSize = 12, ClipsDescendants = true }, Control)
            corner(Box, UDim.new(0, 4))
            stroke(Box)
            
            local function setVal(v, silent)
                local number = tonumber(v)
                if not finite(number) then Box.Text = tostring(val); return false end
                val = math.clamp(number, min, max)
                Box.Text = tostring(val)
                if cfg.Flag then FlagStore[cfg.Flag] = val end
                if silent ~= true and cfg.Callback then safeCall(cfg.Callback, val) end
            end
            
            Box.FocusLost:Connect(function()
                if isEnabled(EFrame) then setVal(Box.Text, false)
                else Box.Text = tostring(val) end
            end)
            
            return valueControl(EFrame, cfg, function() return val end, setVal)
        end

        function Tab:Keybind(cfg)
            cfg = cfg or {}
            local EFrame, Control = elementFrame(cfg, 150)
            local current = cfg.Default
            if typeof(current) ~= "EnumItem" or current.EnumType ~= Enum.KeyCode then current = Enum.KeyCode.E end
            local button = new("TextButton", {
                Size = UDim2.new(1, 0, 0, 26), Position = UDim2.new(0, 0, 0.5, -13),
                BackgroundColor3 = Theme.ElementAlt, Text = current.Name, TextColor3 = Theme.TextDim,
                Font = Enum.Font.BuilderSansMedium, TextSize = 12, TextTruncate = Enum.TextTruncate.AtEnd,
            }, Control)
            corner(button, UDim.new(0, 4))
            stroke(button)

            local binding = {}
            local function setKey(value, silent)
                if type(value) == "string" then
                    local ok, key = pcall(function() return Enum.KeyCode[value] end)
                    if not ok then return false end
                    value = key
                end
                if typeof(value) ~= "EnumItem" or value.EnumType ~= Enum.KeyCode then return false end
                current = value
                button.Text, button.TextColor3 = current.Name, Theme.TextDim
                if rebindKey == binding then rebindKey = nil end
                if cfg.Flag then FlagStore[cfg.Flag] = current.Name end
                if not silent then safeCall(cfg.Changed, current) end
            end
            binding.Get = function() return current end
            binding.Set = setKey
            binding.Cancel = function() setKey(current, true) end
            binding.Fire = function(key) if isEnabled(EFrame) then safeCall(cfg.Callback, key) end end
            keybinds[binding] = true
            button.Activated:Connect(function()
                if not isEnabled(EFrame) then return end
                bringToFront()
                if rebindKey and rebindKey ~= binding then rebindKey.Cancel() end
                rebindKey = binding
                button.Text, button.TextColor3 = "Press a key", Theme.AccentA
            end)
            return valueControl(EFrame, cfg, binding.Get, setKey, {
                Changed = cfg.Changed or function() end,
                OnDisable = function() if rebindKey == binding then binding.Cancel() end end,
                Save = function() return current.Name end,
                Cleanup = function()
                    keybinds[binding] = nil
                    if rebindKey == binding then rebindKey = nil end
                end,
            })
        end

        function Tab:ColorPicker(cfg)
            cfg = cfg or {}
            local EFrame, Control = elementFrame(cfg, 40)
            local color = cfg.Default or Color3.fromRGB(255, 255, 255)
            if cfg.Flag and FlagStore[cfg.Flag] ~= nil then
                local st = FlagStore[cfg.Flag]
                if type(st) == "table" then color = Color3.fromRGB(st[1] or st.r or 0, st[2] or st.g or 0, st[3] or st.b or 0)
                elseif type(st) == "string" then pcall(function() color = Color3.fromHex(st) end) end
            end
            
            local r, g, b = math.floor(color.R*255), math.floor(color.G*255), math.floor(color.B*255)
            
            local Swatch = new("TextButton", { Size = UDim2.new(1, 0, 0, 20), Position = UDim2.new(0, 0, 0.5, -10), BackgroundColor3 = color, Text = "" }, Control)
            corner(Swatch, UDim.new(0, 4))
            stroke(Swatch)
            
            local Popup = new("Frame", { Size = UDim2.fromOffset(200, 174), BackgroundColor3 = Theme.Sidebar, Visible = false, ZIndex = 110 }, Overlay)
            corner(Popup, UDim.new(0, 6))
            stroke(Popup)
            local hex = new("TextBox", {
                Name = "Hex", Size = UDim2.new(1, -20, 0, 28), Position = UDim2.fromOffset(10, 135),
                BackgroundColor3 = Theme.Element, Text = "#" .. color:ToHex():upper(), TextColor3 = Theme.Text,
                TextSize = 12, ClearTextOnFocus = false, Font = Enum.Font.BuilderSansMedium,
            }, Popup)
            corner(hex, UDim.new(0, 6))
            stroke(hex)

            local function updateSwatch()
                Swatch.BackgroundColor3 = color
                hex.Text = "#" .. color:ToHex():upper()
            end
            
            local function setColor(c3, silent)
                if typeof(c3) ~= "Color3" then return false end
                r, g, b = math.floor(c3.R*255), math.floor(c3.G*255), math.floor(c3.B*255)
                color = c3
                updateSwatch()
                -- Update popup visuals if it's open
                do
                    for _, child in ipairs(Popup:GetChildren()) do
                        if child:IsA("Frame") and child.Name:match("Channel") then
                            local ch = child.Name:sub(8,8)
                            local val = ch == "R" and r or ch == "G" and g or b
                            local fill = child.SliderBg.Fill
                            local tbox = child.SliderBg.ValBox
                            fill.Size = UDim2.new(val/255, 0, 1, 0)
                            tbox.Text = tostring(val)
                        end
                    end
                end
                if cfg.Flag then FlagStore[cfg.Flag] = { r=r, g=g, b=b } end
                if silent ~= true and cfg.Callback then safeCall(cfg.Callback, color) end
            end
            
            local function channelSlider(label, initial, onChange)
                local row = new("Frame", { Size = UDim2.new(1, 0, 0, 40), BackgroundTransparency = 1, Name = "Channel" .. label }, Popup)
                local Lbl = new("TextLabel", { Size = UDim2.new(0, 20, 1, 0), Position = UDim2.new(0, 10, 0, 0), BackgroundTransparency = 1, Text = label, TextColor3 = Theme.TextDim, Font = Enum.Font.BuilderSansMedium, TextSize = 12 }, row)
                local SliderBg = new("Frame", { Size = UDim2.new(1, -80, 0, 6), Position = UDim2.new(0, 30, 0.5, -3), BackgroundColor3 = Theme.ElementAlt, Name = "SliderBg" }, row)
                corner(SliderBg, UDim.new(1, 0))
                stroke(SliderBg)
                local Fill = new("Frame", { Size = UDim2.new(initial/255, 0, 1, 0), BackgroundColor3 = label == "R" and Color3.fromRGB(255,100,100) or label == "G" and Color3.fromRGB(100,255,100) or Color3.fromRGB(100,100,255), Name = "Fill" }, SliderBg)
                corner(Fill, UDim.new(1, 0))
                local ValBox = new("TextBox", { Size = UDim2.new(0, 35, 0, 20), Position = UDim2.new(1, 5, 0.5, -10), BackgroundColor3 = Theme.ElementAlt, Text = tostring(initial), TextColor3 = Theme.Text, Font = Enum.Font.BuilderSansMedium, TextSize = 11, Name = "ValBox" }, SliderBg)
                corner(ValBox, UDim.new(0, 4))
                stroke(ValBox)
                
                local function updateDrag(input)
                    if not isEnabled(EFrame) or SliderBg.AbsoluteSize.X <= 0 then return end
                    local relX = math.clamp(input.Position.X - SliderBg.AbsolutePosition.X, 0, SliderBg.AbsoluteSize.X)
                    local perc = relX / SliderBg.AbsoluteSize.X
                    local v = math.floor(perc * 255)
                    Fill.Size = UDim2.new(perc, 0, 1, 0)
                    ValBox.Text = tostring(v)
                    onChange(v)
                end
                
                local btn = new("TextButton", { Size = UDim2.new(1, 0, 1, 14), Position = UDim2.new(0, 0, 0.5, -7), BackgroundTransparency = 1, Text = "" }, SliderBg)
                btn.InputBegan:Connect(function(input, gpe)
                    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
                        beginControlDrag(input, updateDrag)
                    end
                end)
                ValBox.FocusLost:Connect(function()
                    local n = tonumber(ValBox.Text)
                    if n and isEnabled(EFrame) then
                        n = math.clamp(n, 0, 255)
                        Fill.Size = UDim2.new(n/255, 0, 1, 0)
                        ValBox.Text = tostring(n)
                        onChange(n)
                    end
                end)
                return row
            end
            
            local function update() setColor(Color3.fromRGB(r, g, b), false) end
            local rRow = channelSlider("R", r, function(v) r = v update() end)
            local gRow = channelSlider("G", g, function(v) g = v update() end)
            local bRow = channelSlider("B", b, function(v) b = v update() end)
            rRow.Position = UDim2.new(0, 0, 0, 10)
            gRow.Position = UDim2.new(0, 0, 0, 50)
            bRow.Position = UDim2.new(0, 0, 0, 90)
            
            hex.FocusLost:Connect(function()
                local text = hex.Text:match("^%s*#?(%x%x%x%x%x%x)%s*$")
                if text and isEnabled(EFrame) then setColor(Color3.fromHex(text), false)
                else updateSwatch() end
            end)
            Swatch.Activated:Connect(function()
                if not isEnabled(EFrame) then return end
                if Popup.Visible then closeOverlays(); return end
                openOverlay(function() Popup.Visible = false end)
                placePopup(Swatch, Popup, 200, 174)
                Popup.Visible = true
            end)
            
            return valueControl(EFrame, cfg, function() return color end, setColor, {
                Save = function() return { r = r, g = g, b = b } end,
                Load = function(value, silent)
                    if type(value) == "table" and finite(value.r) and finite(value.g) and finite(value.b) then
                        return setColor(Color3.fromRGB(math.clamp(value.r, 0, 255),
                            math.clamp(value.g, 0, 255), math.clamp(value.b, 0, 255)), silent)
                    end
                    return false
                end,
                OnDisable = function() if Popup.Visible then closeOverlays() end end,
                Cleanup = function()
                    if Popup.Visible then closeOverlays() end
                    Popup:Destroy()
                end,
            })
        end

        local function choiceControl(cfg, multiple)
            cfg = cfg or {}
            local frame, control = elementFrame(cfg, 150)
            local button = new("TextButton", {
                Size = UDim2.new(1, 0, 0, 26), Position = UDim2.new(0, 0, 0.5, -13),
                BackgroundColor3 = Theme.ElementAlt, Text = "", AutoButtonColor = false,
            }, control)
            corner(button, UDim.new(0, 4))
            stroke(button)
            local label = new("TextLabel", {
                Size = UDim2.new(1, -30, 1, 0), Position = UDim2.fromOffset(8, 0), BackgroundTransparency = 1,
                TextColor3 = Theme.Text, TextSize = 12, Font = Enum.Font.BuilderSansMedium,
                TextXAlignment = Enum.TextXAlignment.Left, TextTruncate = Enum.TextTruncate.AtEnd,
            }, button)
            new("ImageLabel", {
                Size = UDim2.fromOffset(14, 14), Position = UDim2.new(1, -20, 0.5, -7),
                BackgroundTransparency = 1, Image = "rbxassetid://10709790948", ImageColor3 = Theme.TextDim,
            }, button)
            local popup = new("Frame", {
                BackgroundColor3 = Theme.Sidebar, Visible = false, ZIndex = 110, ClipsDescendants = true, Active = true,
            }, Overlay)
            corner(popup, UDim.new(0, 6))
            stroke(popup)
            local search = new("TextBox", {
                Name = "ChoiceSearch", Size = UDim2.new(1, -12, 0, 26), Position = UDim2.fromOffset(6, 6),
                BackgroundColor3 = Theme.Element, Text = "", PlaceholderText = "Find an option...",
                TextColor3 = Theme.Text, Font = Enum.Font.BuilderSansMedium, TextSize = 12, ClearTextOnFocus = false,
            }, popup)
            corner(search, UDim.new(0, 4))
            stroke(search)
            local scroll = new("ScrollingFrame", {
                Size = UDim2.new(1, -12, 1, -44), Position = UDim2.fromOffset(6, 38), BorderSizePixel = 0,
                BackgroundTransparency = 1, ScrollBarThickness = 2, CanvasSize = UDim2.fromOffset(0, 0),
                AutomaticCanvasSize = Enum.AutomaticSize.Y,
            }, popup)
            new("UIListLayout", { SortOrder = Enum.SortOrder.LayoutOrder, Padding = UDim.new(0, 2) }, scroll)
            local empty = new("TextLabel", {
                Size = UDim2.new(1, 0, 0, 24), BackgroundTransparency = 1, Text = "No matching options",
                TextColor3 = Theme.TextDim, Font = Enum.Font.BuilderSansMedium, TextSize = 11, Visible = false,
            }, scroll)

            local cursor = listCursor(scroll, Theme.Sidebar)
            local values, allowed, rows = {}, {}, {}
            local rowsByValue, selectedPaint = {}, {}
            local selected
            if multiple then selected = {} end
            local setValue

            local function getValue()
                if multiple then return table.clone(selected) end
                return selected
            end

            local function choose(value)
                if not isEnabled(frame) or not allowed[value] then return end
                if not multiple then
                    setValue(value, false)
                    closeOverlays()
                    return
                end
                local nextValue = table.clone(selected)
                local index = table.find(nextValue, value)
                if index then table.remove(nextValue, index) else nextValue[#nextValue + 1] = value end
                setValue(nextValue, false)
            end

            local function selectionSet()
                local picked = {}
                if multiple then
                    for _, value in ipairs(selected) do picked[value] = true end
                elseif selected ~= nil then
                    picked[selected] = true
                end
                return picked
            end

            local function repaintSelection()
                local picked = selectionSet()
                for value in pairs(selectedPaint) do
                    local row = rowsByValue[value]
                    if row and not picked[value] then row.button.TextColor3 = Theme.Text end
                end
                for value in pairs(picked) do
                    local row = rowsByValue[value]
                    if row and not selectedPaint[value] then row.button.TextColor3 = Theme.AccentA end
                end
                selectedPaint = picked
            end

            local function refreshRows()
                local query = search.Text:lower()
                local visible = {}
                local picked = selectionSet()
                table.clear(rowsByValue)
                for index, value in ipairs(values) do
                    local row = rows[index]
                    if not row then
                        local option = new("TextButton", {
                            Size = UDim2.new(1, -4, 0, 24), LayoutOrder = index, BackgroundColor3 = Theme.Sidebar,
                            Font = Enum.Font.BuilderSansMedium, TextSize = 12, TextXAlignment = Enum.TextXAlignment.Left,
                            TextTruncate = Enum.TextTruncate.AtEnd,
                        }, scroll)
                        padding(option, 8, 6, 0, 0)
                        corner(option, UDim.new(0, 4))
                        row = { button = option }
                        row.activate = function() choose(row.value) end
                        option.Activated:Connect(row.activate)
                        rows[index] = row
                    end
                    local option = allowed[value]
                    row.value = value
                    rowsByValue[value] = row
                    row.button.Text = option.text
                    row.button.Visible = option.key:find(query, 1, true) ~= nil
                    row.button.TextColor3 = picked[value] and Theme.AccentA or Theme.Text
                    if row.button.Visible then visible[#visible + 1] = row end
                end
                for index = #values + 1, #rows do
                    rows[index].button.Visible = false
                    rows[index].value = nil
                end
                selectedPaint = picked
                empty.Visible = #visible == 0
                scroll.CanvasPosition = Vector2.zero
                cursor:Set(visible)
                placePopup(button, popup, math.max(tonumber(cfg.ListWidth) or 240, button.AbsoluteSize.X),
                    math.clamp(#visible * 26 + 44, 72, 228))
            end

            local function update(silent, resetCursor)
                if multiple then
                    if #selected == 0 then label.Text = cfg.Placeholder or "Select..."
                    elseif #selected == 1 then label.Text = tostring(selected[1])
                    else label.Text = tostring(selected[1]) .. " (+" .. (#selected - 1) .. ")" end
                else
                    label.Text = selected == nil and (cfg.Placeholder or "Select...") or tostring(selected)
                end
                if cfg.Flag then FlagStore[cfg.Flag] = getValue() end
                if popup.Visible then
                    if resetCursor then refreshRows() else repaintSelection() end
                end
                if not silent then safeCall(cfg.Callback, getValue()) end
            end

            setValue = function(value, silent)
                if multiple then
                    if type(value) ~= "table" then return false end
                    local picked, seen = {}, {}
                    for _, option in ipairs(value) do
                        if allowed[option] and not seen[option] then
                            picked[#picked + 1], seen[option] = option, true
                        end
                    end
                    selected = picked
                else
                    if value ~= nil and not allowed[value] then return false end
                    selected = value
                end
                update(silent, false)
            end

            local function setValues(options, silent)
                if type(options) ~= "table" then return false end
                table.clear(values)
                table.clear(allowed)
                for _, value in ipairs(options) do
                    if (type(value) == "string" or type(value) == "boolean" or finite(value)) and not allowed[value] then
                        local text = tostring(value)
                        values[#values + 1], allowed[value] = value, { text = text, key = text:lower() }
                    end
                end
                if multiple then
                    for index = #selected, 1, -1 do
                        if not allowed[selected[index]] then table.remove(selected, index) end
                    end
                elseif selected ~= nil and not allowed[selected] then
                    selected = nil
                end
                update(silent, true)
            end
            setValues(cfg.Values or {}, true)
            if cfg.Default ~= nil then setValue(cfg.Default, true) end

            search:GetPropertyChangedSignal("Text"):Connect(function()
                if popup.Visible then refreshRows() end
            end)
            search.FocusLost:Connect(function(submitted)
                if submitted and popup.Visible then cursor:Activate() end
            end)
            local function showChoices()
                if not isEnabled(frame) then return end
                if popup.Visible then closeOverlays(); return end
                openOverlay(function()
                    popup.Visible = false
                    search:ReleaseFocus()
                end, function(key, focused)
                    return cursor:Key(key, focused == search)
                end)
                search.Text = ""
                popup.Visible = true
                refreshRows()
            end
            button.Activated:Connect(showChoices)

            local handle = valueControl(frame, cfg, getValue, setValue, {
                OnDisable = function() if popup.Visible then closeOverlays() end end,
                Cleanup = function()
                    if popup.Visible then closeOverlays() end
                    popup:Destroy()
                end,
            })
            function handle:SetValues(options, silent)
                if frame.Parent then return setValues(options, silent) end
            end
            return handle
        end

        function Tab:Dropdown(cfg) return choiceControl(cfg, false) end
        function Tab:MultiDropdown(cfg) return choiceControl(cfg, true) end

        return Tab
    end
    
    if config.EnableConfigTab then
        task.defer(function()
            if _destroyed then return end
            local tab = Window:Tab({ Title = "Config", Icon = "settings", IsConfigTab = true })
            local saved, autoLoad, refreshProfiles
            local name = tab:TextBox({
                Title = "Profile Name", Default = config.ConfigName or "default",
                Callback = function() refreshProfiles() end,
            })
            refreshProfiles = function()
                saved:SetValues(Window:GetConfigs(), true)
                saved:Set(name:Get(), true)
                autoLoad:Set(Window:GetAutoLoad() == profileName(name:Get()), true)
            end
            saved = tab:Dropdown({
                Title = "Saved Profiles",
                Values = Window:GetConfigs(),
                Callback = function(value)
                    if value ~= nil then name:Set(value, true); refreshProfiles() end
                end,
            })
            autoLoad = tab:Toggle({
                Title = "Auto Load",
                Desc = "Load the named profile when this script opens.",
                Callback = function(enabled)
                    if enabled then Window:SetAutoLoad(name:Get()) else Window:SetAutoLoad(nil) end
                    refreshProfiles()
                end,
            })
            tab:Button({ Title = "Refresh Profiles", ButtonText = "Refresh", Callback = refreshProfiles })
            tab:Button({ Title = "Save Profile", ButtonText = "Save", Callback = function()
                if Window:SaveConfig(name:Get()) then refreshProfiles() end
            end })
            tab:Button({ Title = "Load Profile", ButtonText = "Load", Callback = function()
                if Window:LoadConfig(name:Get()) then refreshProfiles() end
            end })
            tab:Button({ Title = "Delete Profile", ButtonText = "Delete", Callback = function()
                local selected = name:Get()
                Window:Confirm({
                    Title = "Delete profile", Text = ("Remove the saved profile “%s”?"):format(selected),
                    ConfirmText = "Delete", Danger = true,
                    Callback = function(confirmed)
                        if confirmed and Window:DeleteConfig(selected) then refreshProfiles() end
                    end,
                })
            end })
            tab:Button({ Title = "Reset Window Layout", ButtonText = "Reset", Callback = function() Window:ResetLayout() end })
            tab:Button({ Title = "Unload UI", ButtonText = "Unload", Callback = function() Window:Destroy() end })
            refreshProfiles()
        end)
    end

    if config.AutoLoad ~= false then
        task.delay(0.5, function()
            if _destroyed then return end
            local name = Window:GetAutoLoad()
            if name then Window:LoadConfig(name) end
        end)
    end

    return Window
end

return StarHubUI

--[[
================================================================
FULL USAGE EXAMPLE
================================================================
]]
