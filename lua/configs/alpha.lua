local alpha = require "alpha"
local dashboard = require "alpha.themes.dashboard"

-- Portrait and matching color map, sampled from the 80-column reference.
-- Backslashes in Lua long strings are literal. Keep the two grids aligned.
local art = vim.split([=[
                            ░▒--------▒
                        ----------===--\-░
                    ░------------------=-----░
                  ░/-------//++++++++++------\\░
                ▒--//---/===++-----+++++++*\\-\\
              ░//---===============+--------+\=|░
             //////-============++++=---------+||
            ///-//----------===+/-\+|========\+||
          ░///////-----\-------\|-|-\|====--==||▒
        ▒///-///||/------/---\\\\-/-*\-------=||
       ////-=-||/|----|/#---/|****##********---|
     ▒////==/-||*/---\\---*****#####***********|░
     ░||\-=---|\-|\-//|***###**-----/===\\-----\\
    ▒|\\\\----=\\****/**#*-----\+-+++---/**|=--------
    ░▒▒\\----\\-\\**\-**-//-==-|**/\++++--+=\-/--//=\----
       \---\|//=//+/\----======|--+/+++---+---/--------+---
       \▒ ///=---/||--=-=====+===+++++\***++**\\\|%%/\\---|-\
        ////-/-\/--//--========+++\++++//-----++\\-----\/-\\\\
       ░▒\\--▒▒///--/-\--==-----===\\++||/-------****\\\\-@\\\
          ░▒▒---//-=----//--------===---\\--#############\--|\|
          ////--\--:-----------\+/-\==--||/*#-------------\\#--|
         ░|/=-//-------//++\\-////-/=---\\|%|/-----**-----\\\|@|
          \\|=---\++=/--+/-----/=-//--+|/\\-///-\********\\-\\\\███
           \--/-\\\=-+**/-=-----\\\\++-\|-\\--/-\\+---------\|#---█
           ▒\----||/+/--/==-\|------\\\\\|-\\--=\\*/--\\--\-||//-\\▒
            \--\\/|/--\\=----=/-\|:-\\\-|\-\\\---\-//-\\+=\+|\/|-\\--▒█
               ▒\-//#//|/--\//-||----:\--=-\\:\\-==-=\-|*|\|/|#|\/|*---▒█
             ▒|\--#//-\\----/█\\-----------\-------------\//---\\##--//\\▒
           ███ █\\+\\-/-----██\████--█----\\-/█--███\---█--█-██\|/----|-\\\▒
              █▒-----\|\█\██--\█---\█--██////█---\█/-███-█--█--█|\-\=-//\\▒\█
              ░|/---\|-----//-\---\\//----|██/-/-\------\--------#*\\\||\\\-----
               |\--//-//----|:|-\\\\-|\:\\\█//|\|\----\=/+///\\\-----+||-\\\-\\-
             ▒///-|+---===--/:||*\|\\/|-/|-//\\-/--\-||+++\\|-\\\*|/\-//::||/++*
            ░//--\\//-\----::/|---|\\-/-\-//:::::::--|\-\\+\\\-\--/|/-||-:|\\--\
            ▒|\\-|-//::::--//-=|-\=\:--::::::::::::--||=\|++\\|-\\-/|=||::\\--\\
             ▒\\-----------/|+==|-\=\\-:::::::::::---//==||+/||:/---\-//::::--||
               ▒\------==--\\-/=|\-==\|:::::::::::::||\==||\|\\---/----/::::--||
               ▒\-\||==-//-\----==---//:::::::::::::\\|/-=\-/+\\\|:::::::----|/|
               |▒|///---/--:--------:-::::::::::::::||//*|-----/|\:-:::::---:||=
               |▒///---:::----::--:::::::::::::::::-//////==-\--=||::::::::::\\-
              ░/-/||::::::::---::\=\-:::::::::------||-//--=|----/|:::::::::::--
              //--|--:::::::::--::---::::::::::::::\\\-=--==|/\-----------::::::
 ░░░         |//--------:--::::---::::::::::::::::::\\\===-=|:------/\----::::::
▒▒▒▒▒▒░      ||--::----------:::----::::-::::::::::--\\\----=\-:::://\\---::::::
▒▒▒▒▒▒       //-------::::::--:----:::::----:::::::::::\\----/-----/░░\\\:::::::
░▒▒▒░  ░░░ ▒/||---:::::::---:::::::::::::\-=--\:::::::::\----|+/=///  ░\\\-:::::
░░▒▒▒░      |||=----------:--:::::::::::::\\==\\::::::--:---||--///     \\\|::::
▒▒▒▒▒▒▒▒▒░ ▒||//--::::::-----:::::::::::::::\-==\\::::------\-:///       \||::--
▒▒▒▒▒▒▒▒▒░ ////-------:::::---:::::::--:::::::----\:::--:-:::///||       ▒\\\---
▒▒▒▒▒▒▒   ////-----------::::::::::::-----::::::\\--\::-=---///\\        ░▒\\--:
  ▒▒     //||:::::::-------:::::::::::------\::::\------\-==\---\\         ▒||::
  ░░     |//==\:::::::::::-/-\::::::::::---=\\::::/--------\::::\\|         \\--
  ░     ▒\\----------------------------------------------▒-------//         ░\--
           ░░░░░░░░░░░░░░░░░ \▒░░░░░░░░░░░░\\----/          ▒▒▒▒▒▒░      ░    ░▒
]=], "\n", { trimempty = true })

local ink = vim.split([=[
                            rBWWNPtttNB
                        WttjjfffffiiifftNr
                    rWDjjfffmmlmmmmmmmlwmfjtNr
                  rOsjffdlmmwGGGGwGGGGGwGulffDOB
                BDjjfdfmGmmwwwmmmmCGwwGGGGGRCfsO
              BPzfddmwwwwwwwwwwwwwmmmmmmmmmmwGmtB
             WzjfdmmmmmmmwwmwwwwwCwwwmmmmmmmmlwfN
            PjfdfxtmmfmfffmmwmmwAowwfmmmmmmmmmmfN
          rDfccjDDJJtJwwmGwmmmmAkcgwAcooooggmmlhB
        BOsidfjDfJJJRJwRwXXXRXSSAkIIvkkkkkkggogh
       WzzifsfftDtJRRRRXXRXSSIkIkIIVFnnnnnnekkoh
     BNzsjjsxbbtPDfgeAJRRAvHFFLLLVVHvvvHHHHHHvegB
     BtsxfifcdfswekcewJRvFLLFvkIoglluumluulgoMAIY
    BtxxiiiefjsjwqpnkRIFLvkohlluulGGMGGMSGUMAggllCEY8
    BBrNsiifjszfiIkaS0nkglhduudCMUuCGCCCgoAAAooAgooACCQY8
       PttNOssxieexwGlhhluCuluCCCluCMuCMooIMooIIIA0SSMluEE4
       WB WPxieiiMRwddudluuClCCuCuGGCuMMGGMIMGMSSI00~~77SChhZ
        WPsxeiEWxmluldhuuuuCCCCuuuCCGooCGoMGolCGSUSSS707~~7Mu5
       rBOzxtBBEClddddlhhlullllgoAAoAIII33XXSSMCCMMMUGUU39~~GC
          rrrhdglgdlbbbbglhdbbcgooAAAoggAISSSXXXXUUUUUU2YY2!!MQ
          TyddddgbbcbddhllAAMMGMMAooAoccAIISSMMMMMGMMMUUUU2YYY34
         BldllCuhllllhhyMMASSMMCogboogooA070IIIMMMCMSMCMMGU22!!8
          TcduhhhEQECChluEhhllooAgAIoooIggSSIIIoMMMMSMUGMUMGU22!456
           udhgbdlClhQQUEuodbdggCAooAMAoAccAIoAoAMMGCCGMGGGMGGXU2!4
           rdddbdguQKyulAoCMCcbdddggCuUMocbcAggAAGRColCCClCCGX9UEY2y
            KyKKudEKyuoAoooollclCbcbcoGGGldcbggooAGGClCGCCCCCXXGGGQQUy4
               rCluTTZZdocbccgKZCdcbbcgdgCoobcbggoogoodgRgAlGMXXCCCEQQEy4
             ByEKTTThbglbbdbK1ZldhhhlhhlhhhudcddhuhhKhlElGgGRKRRQTTKEQCuQr
           111 1TEEEEyK5y5Z41151111Ky6TZ455Tg11T4Z11ZE541QK15614KEumuQudCKYy
              1rTT4ZZTE51461TKQ44KTT1TZ61TEE56Tyyu5Zy111Z6541K81KAmwuhEdlQyUZ
              Bhbddhcu5KgK4MgbChbbc4TbbdhKQ11gbbbgKhKKuhmEuEummuQUMUCudbduQQKEEQ
               EClhlQ4uccccoocogogboogccbbQ1ldgkbcbekcAoGImwmAIwmmlhCACcbdguuuQE
             rQCCguQlbcoAoddlcgMMMbblCgccuEccdggcbbgcggIwwwjjfmxJJffdhogccdCEEEU
            rQgbbbECcbccbbbccgocgldbbbbbccbbcccccccbbgAgwJJJjffsjmwblhbcbccuGCCU
            BhcbbcldbccccbbcAgoAbgCgcbbcccccccccccddbgAomfDwRsjdbfmgdhddccbccglC
             BKuddbbbbbcccgooMACodgodbbcccccccccccbbbgAoofjwwmbcdfddhhulccccbbcd
               ByuhullgoogeoAoAoocdluoccccccccccccdcgAooodwJjwldfdbbbbbcccccbcbd
               rKKQuumoggecgggddCobbdlccccccccccccccdgcAoAwwJxJJfbcccccccbcbbcog
               yrTQumgddccccbbbbdbdccbcccccccccccccccgAIIcmjfwmwoccbcccccbcbcbgo
               yrQCgbbbcccbdbbccbdcccccccccccccccccbdoIAIowmbmfdogbcccccccccccgg
              BKEubbccccccccbcdccgodbcccccccccbbbbbboIIAogdClfdddgbcccccccccccbb
              KdbludbcccccccccccccbdbcccccccccccccccoGdAddmogdddddbbbbbbbbcccccc
 rrr         Kdcddbbbbbbcbbccccbbbcccccccccccccccccccmjwwmfwgcbbbbbbdddddbcccccc
rrrBBBB      KcdbccbbbbbbcbcbcccbbbbccccbccccccccccbbbdjfffflcbccccbyEdbbbcccccc
rrrBrr       TlddddbbbccccccbbcbbbbcccccbdbbcccccccccccdjffbdldddhddBBubdccccccc
rBBBr  rrr rydbcbbcccccccbbbccccccccccccccdocbbcccccccccbddbbdEyuhdT  BKlcbccccc
rrrrBB      yyhldddddbddcbcbbcccccccccccccbdoAgbccccccbbcbbbduhbcu1     TlEccccc
BrrrBBrBBr BQugdbbccccccbbbbbcccccccccccccccbdoocbccccddbbbbdhchT5       Tycccbb
rrrrBrrBBr TQyuddbbbbbcccccbbbcccccccbbcccccccbbddccccbbcbcccbcuT5       rEdcbbb
rrrrBBr   KuudbbbbbdddcbbccccccccccccddcbbcccccccggccccbogccgAAAE        rrKhbbc
  BB     TEubcccccccbbbbddbcccccccccccbddgcbbcccccbddcbbcdooooggoE         rbbcc
  rr     Tyullccccccccccccbbbbccccccccccbbgogcccccbbbbbbbbbbccccccy         ucbb
  r     BKybbddbbbbbbbbbbbbbEcbbbbbbbbbbbbdddccbbbdyyyyyyrThcdccceK         rKhd
           BrrrBBrrrBBBrrBBB ZrBrrrrBBBrrBrTyhyhhT          rrrrrrr      B    Br
]=], "\n", { trimempty = true })

-- Each non-space character in the ink grid indexes one sRGB swatch.
local keys = "abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789!~<>"
local palette = {
  "#233c9e", "#453f45", "#4e4b55", "#5c4d4b", "#584e78", "#80454f", "#665b5d", "#716442",
  "#924f79", "#ab4c53", "#62688a", "#796556", "#8c5f5b", "#4475b8", "#766c6c", "#4270f0",
  "#6c61d1", "#897c01", "#cd4c58", "#b0603a", "#887355", "#6080a7", "#a36d65", "#bf5d75",
  "#8e8132", "#ef4c5e", "#857d7e", "#9a8900", "#907e6a", "#d5674b", "#9a8d4d", "#6096e1",
  "#a68873", "#6e99be", "#959299", "#d37e60", "#ab9f32", "#60a5f7", "#a69781", "#d88e21",
  "#ff7d26", "#f38046", "#b5a454", "#ce967e", "#b4a89a", "#bbb833", "#bcae7f", "#8dbfd8",
  "#faaa28", "#d8b496", "#d1c65d", "#d2d630", "#c2c6c2", "#dcdf0e", "#dbd374", "#dbd4a8",
  "#e2e537", "#f2f124", "#f8f903", "#dfe6d2", "#f6f349", "#f8e2c2", "#f6f27a", "#fcfff8",
  "#20e8ff", "#ff225e",
}
local groups = {}
for i = 1, #keys do
  groups[keys:sub(i, i)] = "AlphaCyber" .. i
end

local function set_colors()
  for i, color in ipairs(palette) do
    vim.api.nvim_set_hl(0, "AlphaCyber" .. i, { fg = color })
  end
  vim.api.nvim_set_hl(0, "AlphaCyberStatus", { fg = "#d8d000" })
end
set_colors()
vim.api.nvim_create_autocmd("ColorScheme", { callback = set_colors })

-- scaryPonens: italic half-block lettering. The cap and descender sit
-- inside the portrait, with the visor running through the five middle rows.
local mark = {
  "                                   ██████▄",
  "    ▄▄▄▄  ▄▄▄▄  ▄▄▄▄  ▄▄ ▄▄ ▄▄  ▄▄ ██   ██  ▄▄▄▄  ▄▄ ▄▄   ▄▄▄▄  ▄▄ ▄▄   ▄▄▄▄",
  "  ██▀▀▀ ██▀▀▀  ▀▀▀██ ███▀▀ ██  ██ ██▄▄▄██ ██▀▀██ ███▀██ ██▀▀██ ███▀██ ██▀▀▀",
  "  ▀███▄ ██    ▄█████ ██    ██  ██ ██▀▀▀▀  ██  ██ ██  ██ █████▀ ██  ██ ▀███▄",
  " ▄▄▄██ ██▄▄▄ ██▄▄██ ██    ██▄▄██ ██      ██▄▄██ ██  ██ ██▄▄▄▄ ██  ██ ▄▄▄██",
  " ▀▀▀▀   ▀▀▀▀  ▀▀▀▀▀ ▀▀     ▀▀▀██ ▀▀       ▀▀▀▀  ▀▀  ▀▀  ▀▀▀▀▀ ▀▀  ▀▀ ▀▀▀▀",
  "                         ████▀",
}
local width, top = 80, 26
local tones = { "6", "8", "6", "6", "5", "1", "1" }
local function letter_row(i, shift, tint)
  local glyphs = mark[i]:gsub("^ +", "")
  local left = 1 + shift + #mark[i]:match("^ *")
  local line = "▐" .. glyphs .. "▌"
  local map = "<" .. string.rep(tint or tones[i], vim.fn.strchars(glyphs)) .. ">"
  if i ~= 1 and i ~= #mark then
    local pad = string.rep(" ", left)
    return pad .. line, pad .. map
  end
  -- Leave a one-cell gap around the P and the tail of the y.
  local y, right = top + i - 1, left + #map + 1
  return vim.fn.strcharpart(art[y], 0, left - 1) .. " " .. line .. " " .. vim.fn.strcharpart(art[y], right),
    ink[y]:sub(1, left - 1) .. " " .. map .. " " .. ink[y]:sub(right + 1)
end

-- Alpha uses UTF-8 byte offsets rather than display columns.
local function spans(line, map)
  local result, col = {}, 1
  while col <= #map do
    local key, first = map:sub(col, col), col
    repeat
      col = col + 1
    until map:sub(col, col) ~= key
    if key ~= " " then
      result[#result + 1] = { groups[key], vim.fn.byteidx(line, first - 1), vim.fn.byteidx(line, col - 1) }
    end
  end
  return result
end

local base = { lines = vim.list_slice(art), hl = {} }
for i, line in ipairs(art) do
  base.hl[i] = spans(line, ink[i])
end
for i = 1, #mark do
  local line, map = letter_row(i, 0)
  base.lines[top + i - 1], base.hl[top + i - 1] = line, spans(line, map)
end

base.hl[#art + 1] = {}
base.hl[#art + 2] = { { "AlphaCyberStatus", 0, -1 } }

-- Precompute just the displaced scanlines. All other portrait spans are shared.
local function glitch(offsets, eye)
  local frame = { lines = vim.list_slice(base.lines), hl = vim.list_slice(base.hl) }
  for i, dx in pairs(offsets) do
    local line, map = letter_row(i, dx, dx < 0 and "<" or ">")
    frame.lines[top + i - 1], frame.hl[top + i - 1] = line, spans(line, map)
  end
  local line = string.rep(" ", 5 + eye) .. art[12]:sub(6)
  frame.lines[12] = line
  frame.hl[12] = spans(line, string.rep(" ", 5 + eye) .. ink[12]:sub(6))
  return frame
end
local frames = { base, glitch({ [2] = 1, [4] = -3, [5] = 3 }, -3), glitch({ [3] = -2, [6] = 4 }, 4) }
local status = { "SYSTEM ONLINE", "SIGNAL ACQUIRED", "READY TO BUILD", "NIGHT MODE" }
local header = dashboard.section.header
header.opts.shrink_margin = false
header.val = function()
  local frame = frames[vim.b.cyber_frame or 1]
  local text = "[ USER: scaryPonens // " .. status[vim.b.cyber_status or 1] .. " ]"
  local lines = vim.list_slice(frame.lines)
  lines[#art + 1] = ""
  lines[#art + 2] = string.rep(" ", math.floor((width - #text) / 2)) .. text
  header.opts.position = vim.api.nvim_win_get_width(0) >= width and "center" or "left"
  header.opts.hl = frame.hl
  return lines
end

dashboard.section.buttons.val = {
  dashboard.button("e", "New file", "<cmd>ene<CR>"),
  dashboard.button("f", "Find file", "<cmd>Telescope find_files<CR>"),
  dashboard.button("r", "Recent files", "<cmd>Telescope oldfiles<CR>"),
  dashboard.button("g", "Search text", "<cmd>Telescope live_grep<CR>"),
  dashboard.button("q", "Quit", "<cmd>qa<CR>"),
}
dashboard.section.footer.val = "NEOVIM  //  GRUVBOX NIGHT"
dashboard.section.footer.opts.hl = "Comment"
dashboard.section.buttons.opts.spacing = 1
dashboard.config.layout = {
  { type = "padding", val = 1 },
  dashboard.section.header,
  { type = "padding", val = 1 },
  dashboard.section.buttons,
  { type = "padding", val = 1 },
  dashboard.section.footer,
}
dashboard.config.opts.margin = 0

alpha.setup(dashboard.config)

-- Two brief signal breaks, then a steady mark. Cancel if the dashboard closes.
local sequence = {
  -- delay (ms), frame, status
  { 180, 2, 1 }, { 70, 1, 1 }, { 135, 3, 2 }, { 75, 1, 2 },
  { 750, 1, 4 }, { 850, 1, 3 },
}
vim.api.nvim_create_autocmd("User", {
  pattern = "AlphaReady",
  callback = function()
    local buf = vim.api.nvim_get_current_buf()
    local function step(i)
      local change = sequence[i]
      if not change then return end
      vim.defer_fn(function()
        if vim.api.nvim_get_current_buf() ~= buf or vim.bo.filetype ~= "alpha" then return end
        vim.b.cyber_frame, vim.b.cyber_status = change[2], change[3]
        alpha.redraw()
        step(i + 1)
      end, change[1])
    end
    step(1)
  end,
})