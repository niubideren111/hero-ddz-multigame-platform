
local MainScene = class("MainScene", cc.load("mvc").ViewBase)

function MainScene:onCreate()
	local params = {
		icon = "gameres/zhaociji/ZhaoCiJi_Button_07.png",
		gameid = 5,
		version = "1.83.000",
		onenter = function (callback)
			Game.betMng:betStop()
			Game.tcDB = require_ex("games.threecard.models.TCDB")
		    Game.tcCom = require_ex("games.threecard.models.TCCom")
		    Game.tcCom:onEnter(callback)
		end,
		onexit = function ()
			if Game.tcCom then
		        Game.tcCom:onExit()
		    end
		end,
	}
	if GAME_OPEN_FUNC_CFG.KY_IS_SETTING then
		params.icon = "gameres/zhaociji/ZhaoCiJi_Button_02.png"
	end
	Game:addLayer(require("ui.common.GameEntryUI"):new(params))

	maskScene(self)
end

function MainScene:exitScene()
	if Game.tcCom and Game.tcCom:getBetUI() then
		Game.tcCom:getBetUI():onBackClicked()
	end
end

function MainScene:toString()
    print("ThreeCard Main scene")
end

return MainScene
