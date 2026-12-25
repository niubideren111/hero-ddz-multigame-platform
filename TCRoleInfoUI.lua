
local UIer = require_ex("ui.common.UIer")
local TCRoleInfoUI = class("TCRoleInfoUI", UIer)

function TCRoleInfoUI:ctor(_, info, closeCallback)
    self._closeCallback = closeCallback
    UIer.ctor(self)
    self:setDark(false)
    self:init(info)
    
    self._playerInfo = info
    self._playerId = info.player_id
    self._playerSeat = info.seatIdx
end

local RuleTab = {
    game = 1,
    rule = 2,
}

function TCRoleInfoUI:init(info)
    self._BindWidget = {
        ["panel_touch"] = {handle = handler(self, self.onBackClicked)},
        ["panel_center"] = {},
        ["panel_center/Button_close"] = {key = "btn_close", handle = handler(self, self.onBackClicked)},

        ["panel_center/txt"] = {key = "txt_cost"},

        ["panel_center/panel_info"] = {key = "panel_info"},
        ["panel_center/panel_info/img_headIcon"] = {key = "img_head"},
        ["panel_center/panel_info/Txt_coin"] = {key = "txt_coin"},
        ["panel_center/panel_info/Txt_name"] = {key = "txt_name"},
        ["panel_center/panel_info/txt_sign"] = {key = "txt_sign"},

        ["panel_center/panel_mofa"] = {key = "panel_mofa"},
        ["panel_center/panel_mofa/img_1/btn"] = {key = "btn_me1", tag = 1, handle = handler(self, self.onMagicEmoji)},
        ["panel_center/panel_mofa/img_2/btn"] = {key = "btn_me2", tag = 2, handle = handler(self, self.onMagicEmoji)},
        ["panel_center/panel_mofa/img_3/btn"] = {key = "btn_me3", tag = 3, handle = handler(self, self.onMagicEmoji)},
        ["panel_center/panel_mofa/img_4/btn"] = {key = "btn_me4", tag = 4, handle = handler(self, self.onMagicEmoji)},
        ["panel_center/panel_mofa/img_5/btn"] = {key = "btn_me5", tag = 5, handle = handler(self, self.onMagicEmoji)},

        ["panel_center/btn_banker_down"] = {key = "btn_banker_down", handle = handler(self, self.onBanker)},
        ["panel_center/Panel_wait/Text_wait_tip"] = {key = "txt_wait_tip"},
        ["panel_center/Panel_wait/Text_wait_num"] = {key = "txt_wait_num"},
        ["panel_center/Panel_wait/Text_wait_no"] = {key = "txt_wait_no"},
        ["panel_center/ListView_reward"] = {key = "lv_banker"},
    }

    self._widgets = {}
    
    self:initViews(nil, info)
end

function TCRoleInfoUI:initViews(initLayer, info)
    if initLayer == nil then
        local uiNode = createCsbNode("subgame/threecard/infor_ui.csb")
        self:addChild(uiNode, 1)

        bindWidgetList(uiNode, self._BindWidget, self._widgets)
    end

    if self._widgets.txt_cost then
        local needCoin = common_cfgConfig.value(2) or 1000
        self._widgets.txt_cost:setString(string.format("魔法表情 每次使用消耗%d金币", needCoin))
    end

    self:initRoleInfo(info)
end

function TCRoleInfoUI:initRoleInfo(info)
    if type(info) ~= "table" then return end
    Game.playerDB:setHeadIcon(self._widgets.img_head, info.facelook)
    self._widgets.txt_name:setString(info.name)
    self._widgets.txt_coin:setString(info.coin)
    local sign = info.signature
    if sign and sign~= "" then
        self._widgets.txt_sign:setString(sign)
    else
        self._widgets.txt_sign:setString("这个人很懒，什么都没留下")
    end

    self._viewRoleId = info.player_id
end

function TCRoleInfoUI:updateRoleInfo(info)
    self:initRoleInfo(info)
end

-------------------------------
function TCRoleInfoUI:onBackClicked()
    if self._closeCallback then
        self._closeCallback()
    end
    self:destroy()
end

function TCRoleInfoUI:onMagicEmoji(sender)
    common_util.playSoundConfig(self, "magic_emoji")

    local me_id = sender:getTag()
    Game.tcCom:onSendGift(me_id, self._playerId, self._playerSeat)

    self:onBackClicked()
end

return TCRoleInfoUI
