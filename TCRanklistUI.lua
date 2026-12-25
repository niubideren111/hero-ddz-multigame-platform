
local UIer = require_ex("ui.common.UIer")
local TCRanklistUI = class("TCRanklistUI", UIer)

function TCRanklistUI:ctor()
    UIer.ctor(self)
    self:init()
end

function TCRanklistUI:init()
    self._BindWidget = {
        ["panel_touch"] = {handle = handler(self, self.onBackClicked)},
        ["Bnt_back"] = {handle = handler(self, self.onBackClicked)},
        ["ListView"] = {key = "lv_record"},

        ["temp_listitem"] = {},
    }

    self._widgets = {}
    self._currTab = 1

    self:initViews()
end

function TCRanklistUI:initViews()
    local uiNode = createCsbNode("subgame/threecard/tc_ranklist.csb")
    self:addChild(uiNode, 1)

    bindWidgetList(uiNode, self._BindWidget, self._widgets)

    sideScrollBar(self._widgets.lv_record)
    
    self:initList()
end

function TCRanklistUI:initList(tab)
    self._widgets.lv_record:stopAllActions()
    self._widgets.lv_record:removeAllItems()

    tab = tab or self._currTab
    local ranklist = Game.tcDB:getRandList(tab)
    local item, txt_time, txt_reward, img_head, txt_name, txt_nametop, panel_rank, flag_rank
    for i,v in ipairs(ranklist) do
        flag_rank = {"rank_1","rank_2","rank_3","rank_n"}
        item = self._widgets.temp_listitem:clone()
        panel_rank = item:getChildByName("panel_rank")
        for idx,rank in ipairs(flag_rank) do
            flag_rank[idx] = panel_rank:getChildByName(rank)
        end
        img_head = item:getChildByName("img_icon")
        txt_nametop = item:getChildByName("txt_name_top")
        txt_name = item:getChildByName("txt_name")
        txt_reward = item:getChildByName("txt_coin")
        txt_time = item:getChildByName("txt_time")

        txt_reward:setString(common_util.getShortString(v.val))
        if i > 3 then
            flag_rank[4]:setString(i)
            for idx=1,4 do
                flag_rank[idx]:setVisible(idx == 4)
            end
            txt_name:setString(v.role_name)
            txt_name:setVisible(true)
            txt_nametop:setVisible(false)
            img_head:setVisible(false)
        else
            for idx=1,4 do
                flag_rank[idx]:setVisible(idx == i)
            end
            txt_nametop:setString(v.role_name)
            Game.playerDB:setHeadIcon(img_head, v.facelook)
            txt_nametop:setVisible(true)
            img_head:setVisible(true)
            txt_name:setVisible(false)
        end
        item:setVisible(true)

        self._widgets.lv_record:pushBackCustomItem(item)
    end

    self._widgets.lv_record:jumpToTop()
end

function TCRanklistUI:onBackClicked()
    self:destroy()
end

return TCRanklistUI
