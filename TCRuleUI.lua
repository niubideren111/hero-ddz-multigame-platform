
local UIer = require_ex("ui.common.UIer")
local TCRuleUI = class("TCRuleUI", UIer)

function TCRuleUI:ctor(_, room_type)
    self.room_type = room_type

    UIer.ctor(self)
    self:init()
end

function TCRuleUI:init()
    self._BindWidget = {
        ["panel_center"] = {},
        ["panel_touch"] = {handle = handler(self, self.onBackClicked)},
        -- ["panel_center/ScrollView_rule"] = {key = "sv_rule"},
        ["panel_center/Button_close"] = {key = "btn_close", handle = handler(self, self.onBackClicked)},
        ["panel_center/Button_rule1"] = {key = "btn_rule1", tag = 1, handle = handler(self, self.onRuleInfo)},
        ["panel_center/Button_rule2"] = {key = "btn_rule2", tag = 2, handle = handler(self, self.onRuleInfo)},
        ["panel_center/panel_rule1"] = {key = "panel_rule1"},
        ["panel_center/panel_rule2"] = {key = "panel_rule2"},
    }

    self._widgets = {}
    self._currTab = 1

    self:initViews()
end

function TCRuleUI:initViews(initLayer)
    if initLayer == nil then
        local uiNode = createCsbNode("subgame/threecard/tc_rule.csb")
        self:addChild(uiNode, 1)

        bindWidgetList(uiNode, self._BindWidget, self._widgets)

        -- sideScrollBar(self._widgets.sv_rule)

        self:switchTable(self.room_type)
    end
end

-------------------------------
function TCRuleUI:onBackClicked()

    local data = Game.playerDB:getSubGameInfo(5)
    if data and data == 0 then -- 如果是第一次进入游戏,不请求进入房间,直接进入并弹出新手提示,之后再请求
        Game.playerDB:setSubGameInfo(5, 1)
        -- Game.tcCom:onEnterRoom(Game.tcDB:getRoomType())
    end
    self:destroy()
end

function TCRuleUI:onRuleInfo(sender, eventType)
    self:switchTable(sender:getTag())
end

function TCRuleUI:switchTable(tab)
    if not tab or self._currTab == tab then return end

    -- self:changeRuleBtnEnabled(self._widgets["btn_rule"..self._currTab], true)
    self._widgets["panel_rule"..self._currTab]:setVisible(false)

    self._currTab = tab

    -- self:changeRuleBtnEnabled(self._widgets["btn_rule"..self._currTab], false)
    self._widgets["panel_rule"..self._currTab]:setVisible(true)
    -- self._widgets["panel_rule"..self._currTab]:scrollToTop(0, false)
end

function TCRuleUI:changeRuleBtnEnabled(btn, enable)
    btn:setEnabled(enable)
    btn:getChildByName("Text_d"):setVisible(not enable)
    btn:getChildByName("Text_e"):setVisible(enable)
end

return TCRuleUI
