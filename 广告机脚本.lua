-- =================================================================
-- AliceMenu Advertiser Script
-- =================================================================

local N_IS_SESSION_ACTIVE = 0xD83C2B94E7508980 
local N_GET_PED = 0x43A66C31C68491C0
local N_HANDLE_FROM_PLAYER = 0x388EB2B86C73B6B3
local N_SEND_TEXT = 0x3A214F2EC889B100

-- ==================== 消息池配置 ====================
local AD_MESSAGES = {
    "我是你们爹,气不气?I'm Your dad",
    "你是聋啊你是傻子",
    "你总是知道怎么让性爱变得更有趣",
    "Let's go!",
    "都是同龄人我原本没想降维打击",
    "你玛大饼人人插,左叉叉右叉叉,插的你玛饼开花",
    "哈喽大家好我是少羽",
    "几天没照镜子,你猜这么着，又变帅了",
    --在这里添加你想要发送的广告词，严格按照格式，每条广告词用双引号括起来，并以逗号分隔
}

local current_msg_index = 1   -- 当前使用的消息索引

-- 配置信息
local STAY_TIME = 300
local MSG_INTERVAL = 30

local function findNewPublicSession()
    globals.set_int(1575044, 0)
    globals.set_int(1574589, 1)
    globals.set_int(1574589 + 2, 0)
end

-- 运行状态
local is_running = false
local session_start = 0
local next_msg_time = 0

-- 群发短信
function SendAds()
    local text = AD_MESSAGES[current_msg_index] or AD_MESSAGES[1]
    
    local handle_ptr = memory.allocate(104)
    if handle_ptr ~= 0 then
        for i = 0, 31 do
            local ped = natives.invoke(N_GET_PED, i):get_int()
            if ped ~= 0 then
                natives.invoke(N_HANDLE_FROM_PLAYER, i, handle_ptr, 13)
                natives.invoke(N_SEND_TEXT, text, handle_ptr)
                sleep(2500)  -- 等待2.5秒再发送下一条消息，自己换算，想改多少改多少
            end
        end
        memory.free(handle_ptr)
    end
end

-- 循环过程
menu.add_looped(function()
    if not is_running then return end

    if natives.invoke(N_IS_SESSION_ACTIVE):get_bool() then
        if session_start == 0 then
            session_start = os.time()
            next_msg_time = os.time() + 15
        end

        if os.time() >= next_msg_time then
            SendAds()
            next_msg_time = os.time() + MSG_INTERVAL
        end

        if os.time() - session_start >= STAY_TIME then
            findNewPublicSession()
            session_start = 0
        end
    else
        session_start = 0
    end
end)

-- =================================================================
-- 菜单界面
-- =================================================================
local sub = menu.add_submenu("AliceMenu广告机Advertiser")

sub:add_toggle("▶ 开启循环 ◀（在公开战局使用）", function(t)
    is_running = t:get_value()
    if is_running then session_start = 0 end
end)

sub:add_action("立即发一次广告", function()
    SendAds()
end)

-- 新增：切换消息
sub:add_int_range("选择广告词", 1, 1, #AD_MESSAGES, function(i)
    current_msg_index = i:get_value()
end)

sub:add_action("立即寻找新的公开战局", function()
    findNewPublicSession()
end)

sub:add_action("立即进入邀请战局", function()
    globals.set_int(1575044, 11)
    globals.set_int(1574589, 1)
    globals.set_int(1574589 + 2, 0)
end)

sub:add_action("--------------------------------", function() end)
sub:add_action("I'm done", function() end)
sub:add_action("I'm done apologizing", function() end)
sub:add_action("I am done being persecuted for my strength", function() end)
sub:add_action("You people should be thanking Christ that I am who and what I am", function() end)
sub:add_action("Because You need me to save you , you do", function() end)
sub:add_action("I am the only one who possibly can", function() end)
sub:add_action("You're not the real heros I'm the real hero", function() end)
sub:add_action("--------------------------------", function() end)

-- =================================================================
-- I, Fischl,
-- Prinzessin der Verurteilung,
-- descend upon this land by the call of fate!
-- =================================================================
-- =================================================================
-- Unauthorized use, sale, or dissemination is prohibited.
-- =================================================================
-- 未经允许，禁止盗用，贩卖，散播
-- Farah_Secondary creation