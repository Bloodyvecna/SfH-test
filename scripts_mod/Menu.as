package
{
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import flash.events.KeyboardEvent;
   import flash.events.MouseEvent;

   [Embed(source="/_assets/assets.swf", symbol="symbol1137")]
   public class Menu extends Sprite
   {
      public static var CURPLAYLABEL:String;

      public var menumask:MovieClip;
      public var bg:MovieClip;
      public var menfr:MovieClip;

      private var curLabel:String;
      private var curTab:String;
      private var tabbuts:Array;
      private var tempbuts:Array;
      private var main:Main;

      private var tempAr:Array;
      private var tempNum:Number;
      private var tempStr:String;
      private var tempOb:Object;

      public function Menu(param1:Main, param2:Object)
      {
         super();
         this.main = param1;
         this.tabbuts = ["play", "soldiers", "options", "medals", "tips", "version"];
         this.tempAr = [];
         this.tempOb = {
            "hp": 0,
            "crit": 0,
            "aim": 0,
            "amm": 0
         };

         if(this.menfr && this.menfr.stop)
         {
            this.menfr.stop();
         }
         if(this.menumask && this.menumask.stop)
         {
            this.menumask.stop();
         }

         if(SH && SH.playMusic != null)
         {
            SH.playMusic(M_Menu);
         }

         if(!CURPLAYLABEL)
         {
            if(SD && SD.checkSave != null && !SD.checkSave() && this.menfr && this.menfr.gotoAndStop)
            {
               this.menfr.gotoAndStop("name");
            }
         }
         else
         {
            this.curTab = String(this.tabbuts[0]);
            if(this.menfr && this.menfr["btn_" + this.curTab])
            {
               this.menfr["btn_" + this.curTab].textColor = 16777215;
            }
            if(this.menfr && this.menfr.gotoAndStop)
            {
               this.menfr.gotoAndStop(CURPLAYLABEL);
            }
         }

         if(this.menfr)
         {
            trace(this.menfr.currentLabel);
         }
         if(this.menumask)
         {
            trace(this.menumask.currentLabel);
         }
      }

      protected function onMenuInit() : void
      {
      }

      protected function onMenuTick() : void
      {
      }

      protected function onMenuMouseDown() : void
      {
      }

      protected function onMenuLoadoutAction(pAction:String, pItemId:String) : void
      {
      }

      private function playClassPreviewVoice(pClassId:uint) : void
      {
         if(!SH || SH.playVoice == null || !UT || UT.randEl == null)
         {
            return;
         }

         switch(pClassId)
         {
            case 1:
               SH.playVoice(UT.randEl([V_Medic1, V_Medic2]));
               break;
            case 2:
               SH.playVoice(UT.randEl([V_Sniper1, V_Sniper2]));
               break;
            case 3:
               SH.playVoice(UT.randEl([V_Soldier1, V_Soldier2]));
               break;
            case 4:
               SH.playVoice(UT.randEl([V_Tank1, V_Tank2, V_Tank3]));
               break;
         }
      }

      public function setTeams(param1:MovieClip, param2:uint) : void
      {
         if(!param1 || !MatchSettings)
         {
            return;
         }

         var _loc3_:uint = 0;
         if(param1.barp)
         {
            if(param1.barp.txt_name && SD)
            {
               param1.barp.txt_name.text = String(SD.name || "");
            }
            if(param1.barp.txt_num)
            {
               param1.barp.txt_num.text = "1";
            }
            if(param1.barp.gotoAndStop)
            {
               param1.barp.gotoAndStop(2);
            }
         }

         switch(param2)
         {
            case 1:
               MatchSettings.qmTeams = false;
               if(!MatchSettings.qmBots0)
               {
                  MatchSettings.qmBots0 = [];
               }
               if(!MatchSettings.qmBots0.length && MatchSettings.addBot != null)
               {
                  MatchSettings.addBot(0);
               }
               _loc3_ = 0;
               while(_loc3_ < 11)
               {
                  var _loc4_b0:MovieClip = param1["bar" + _loc3_] as MovieClip;
                  if(_loc4_b0)
                  {
                     if(_loc3_ >= MatchSettings.qmBots0.length)
                     {
                        _loc4_b0.visible = false;
                     }
                     else
                     {
                        if(_loc4_b0.txt_name && MatchSettings.qmBots0[_loc3_])
                        {
                           _loc4_b0.txt_name.text = String(MatchSettings.qmBots0[_loc3_].name || "");
                        }
                        if(_loc4_b0.txt_num)
                        {
                           _loc4_b0.txt_num.text = "" + (_loc3_ + 2);
                        }
                        _loc4_b0.visible = true;
                     }
                  }
                  _loc3_++;
               }
               if(param1.bt_rem0)
               {
                  param1.bt_rem0.visible = MatchSettings.qmBots0.length > 1;
               }
               if(param1.bt_add0)
               {
                  param1.bt_add0.visible = MatchSettings.qmBots0.length < 11;
               }
               break;

            case 2:
               MatchSettings.qmTeams = true;
               if(!MatchSettings.qmBots1)
               {
                  MatchSettings.qmBots1 = [];
               }
               if(!MatchSettings.qmBots2)
               {
                  MatchSettings.qmBots2 = [];
               }
               _loc3_ = 0;
               while(_loc3_ < 5)
               {
                  var _loc5_b1:MovieClip = param1["bar1_" + _loc3_] as MovieClip;
                  if(_loc5_b1)
                  {
                     if(_loc3_ >= MatchSettings.qmBots1.length)
                     {
                        _loc5_b1.visible = false;
                     }
                     else
                     {
                        if(_loc5_b1.txt_name && MatchSettings.qmBots1[_loc3_])
                        {
                           _loc5_b1.txt_name.text = String(MatchSettings.qmBots1[_loc3_].name || "");
                        }
                        if(_loc5_b1.txt_num)
                        {
                           _loc5_b1.txt_num.text = "" + (_loc3_ + 2);
                        }
                        _loc5_b1.visible = true;
                     }
                  }
                  _loc3_++;
               }
               if(param1.bt_rem1)
               {
                  param1.bt_rem1.visible = MatchSettings.qmBots1.length > 0;
               }
               if(param1.bt_add1)
               {
                  param1.bt_add1.visible = MatchSettings.qmBots1.length < 5;
               }

               if(!MatchSettings.qmBots2.length && MatchSettings.addBot != null)
               {
                  MatchSettings.addBot(2);
               }
               _loc3_ = 0;
               while(_loc3_ < 6)
               {
                  var _loc6_b2:MovieClip = param1["bar2_" + _loc3_] as MovieClip;
                  if(_loc6_b2)
                  {
                     if(_loc3_ >= MatchSettings.qmBots2.length)
                     {
                        _loc6_b2.visible = false;
                     }
                     else
                     {
                        if(_loc6_b2.txt_name && MatchSettings.qmBots2[_loc3_])
                        {
                           _loc6_b2.txt_name.text = String(MatchSettings.qmBots2[_loc3_].name || "");
                        }
                        if(_loc6_b2.txt_num)
                        {
                           _loc6_b2.txt_num.text = "" + (_loc3_ + 1);
                        }
                        _loc6_b2.visible = true;
                     }
                  }
                  _loc3_++;
               }
               if(param1.bt_rem2)
               {
                  param1.bt_rem2.visible = MatchSettings.qmBots2.length > 1;
               }
               if(param1.bt_add2)
               {
                  param1.bt_add2.visible = MatchSettings.qmBots2.length < 6;
               }
               break;
         }
      }

      public function Init() : void
      {
         if(!this.menfr)
         {
            return;
         }

         var _loc1_:uint = 0;
         var _loc1_len:uint = 0;
         var _loc2_:Object = null;
         var _loc3_:* = undefined;
         var _loc4_:Holder_Gun = null;
         var _loc5_:* = null;

         this.curLabel = String(this.menfr.currentLabel || "");

         if(this.menfr.bg && this.menfr.bg.gotoAndPlay && this.bg)
         {
            this.menfr.bg.gotoAndPlay(this.bg.currentFrame);
         }
         if(this.menumask && this.menumask.gotoAndStop && this.menfr.currentFrame)
         {
            this.menumask.gotoAndStop(this.menfr.currentFrame);
         }

         if(this.curLabel == "campaign" || this.curLabel == "quickmatch" || this.curLabel == "challenges")
         {
            CURPLAYLABEL = this.curLabel;
         }

         _loc1_ = 0;
         _loc1_len = this.tabbuts ? uint(this.tabbuts.length) : 0;
         while(_loc1_ < _loc1_len)
         {
            if(this.menfr["btn_" + this.tabbuts[_loc1_]])
            {
               this.menfr["btn_" + this.tabbuts[_loc1_]].textColor = 13421772;
            }
            _loc1_++;
         }

         if(this.curTab && this.menfr["btn_" + this.curTab])
         {
            this.menfr["btn_" + this.curTab].textColor = 16777215;
         }

         switch(this.curLabel)
         {
            case "play":
               if(this.menfr.newsbox)
               {
                  this.menfr.newsbox.visible = false;
               }
               if(CURPLAYLABEL && this.menfr.gotoAndStop)
               {
                  this.menfr.gotoAndStop(CURPLAYLABEL);
               }
               if(Main.NEWS && this.menfr.newsbox)
               {
                  this.menfr.newsbox.visible = true;
                  if(this.menfr.newsbox.txt_news)
                  {
                     this.menfr.newsbox.txt_news.text = String(Main.NEWS);
                  }
               }
               if(this.menfr.txt_name && SD)
               {
                  this.menfr.txt_name.text = String(SD.name || "");
               }
               break;

            case "home":
            case "name":
               if(this.menfr.txt_name && SD)
               {
                  this.menfr.txt_name.text = String(SD.name || "");
               }
               break;

            case "quickmatch":
               if(SD && SD.curCampaign == 1 && !SD.warnQuickmatch)
               {
                  SD.warnQuickmatch = true;
                  if(this.menfr.gotoAndStop)
                  {
                     this.menfr.gotoAndStop("toquickmatch");
                  }
                  break;
               }

               if(Stats_Misc && Stats_Misc.buildModList != null)
               {
                  Stats_Misc.buildModList();
               }
               _loc2_ = (Stats_Maps && Stats_Maps.getMap != null && MatchSettings) ? Stats_Maps.getMap(MatchSettings.qmMap) : null;
               if(_loc2_)
               {
                  if(this.menfr.mc_map && this.menfr.mc_map.gotoAndStop)
                  {
                     this.menfr.mc_map.gotoAndStop(_loc2_.id);
                  }
                  if(this.menfr.txt_name)
                  {
                     this.menfr.txt_name.text = String(_loc2_.name || "");
                  }
                  if(this.menfr.txt_mapdesc)
                  {
                     this.menfr.txt_mapdesc.text = String(_loc2_.desc || "");
                  }
               }

               _loc1_ = 0;
               _loc1_len = (Stats_Misc && Stats_Misc.gameModes) ? uint(Stats_Misc.gameModes.length) : 0;
               while(_loc1_ < _loc1_len)
               {
                  var _loc6_icon:* = this.menfr["mc_icon" + _loc1_];
                  if(_loc6_icon)
                  {
                     var _loc7_gm:Object = (Stats_Misc && Stats_Misc.getGameMode != null) ? Stats_Misc.getGameMode(Stats_Misc.gameModes[_loc1_]) : null;
                     if(_loc6_icon.gotoAndStop && _loc7_gm)
                     {
                        _loc6_icon.gotoAndStop(_loc7_gm.sprite);
                     }
                     _loc6_icon.alpha = (MatchSettings && Stats_Misc.gameModes[_loc1_] != MatchSettings.qmMode) ? 0.5 : 1;
                  }
                  _loc1_++;
               }

               this.tempOb = (Stats_Misc && Stats_Misc.getGameMode != null && MatchSettings) ? Stats_Misc.getGameMode(MatchSettings.qmMode) : null;
               if(this.tempOb)
               {
                  if(this.menfr.txt_mode)
                  {
                     this.menfr.txt_mode.text = String(this.tempOb.name || "");
                  }
                  if(this.menfr.txt_desc)
                  {
                     this.menfr.txt_desc.text = String(this.tempOb.desc || "");
                  }
                  if(this.menfr.txt_scoretype)
                  {
                     this.menfr.txt_scoretype.text = String(this.tempOb.scoretype || "");
                  }
                  if(this.menfr.txt_type)
                  {
                     this.menfr.txt_type.text = (this.tempOb.teams != 1) ? "Blue vs Orange" : "Free for All";
                  }
                  if(this.menfr.mc_teams)
                  {
                     if(this.menfr.mc_teams.currentFrame != this.tempOb.teams && this.menfr.mc_teams.gotoAndStop)
                     {
                        this.menfr.mc_teams.gotoAndStop("teams_" + this.tempOb.teams);
                     }
                     else
                     {
                        this.setTeams(this.menfr.mc_teams, uint(this.tempOb.teams));
                     }
                  }
               }

               if(this.menfr.txt_score && MatchSettings)
               {
                  this.menfr.txt_score.text = String(MatchSettings.qmScore);
               }
               if(this.menfr.txt_soldiers && MatchSettings)
               {
                  if(MatchSettings.qmSoldiers)
                  {
                     var _loc8_cls:Object = (Stats_Classes && Stats_Classes.getClass != null) ? Stats_Classes.getClass(uint(MatchSettings.qmSoldiers)) : null;
                     this.menfr.txt_soldiers.text = (_loc8_cls ? String(_loc8_cls.name || "") : "") + "s Only";
                  }
                  else
                  {
                     this.menfr.txt_soldiers.text = "All";
                  }
               }
               if(this.menfr.txt_skills && MatchSettings)
               {
                  this.menfr.txt_skills.text = !MatchSettings.qmSkills ? "Disabled" : "Enabled";
               }
               if(this.menfr.txt_streaks && MatchSettings)
               {
                  this.menfr.txt_streaks.text = !MatchSettings.qmStreaks ? "Disabled" : "Enabled";
               }

               var _loc9_mod:Object = (Stats_Misc && Stats_Misc.getMod != null && MatchSettings) ? Stats_Misc.getMod(MatchSettings.qmMod) : null;
               if(_loc9_mod)
               {
                  if(this.menfr.txt_modifier) { this.menfr.txt_modifier.text = String(_loc9_mod.name || ""); }
                  if(this.menfr.txt_moddesc) { this.menfr.txt_moddesc.text = String(_loc9_mod.desc || ""); }
                  if(this.menfr.txt_modexp) { this.menfr.txt_modexp.text = String(_loc9_mod.exp || ""); }
               }

               if(this.menfr.txt_diff && MatchSettings && Stats_Classes && Stats_Classes.getDiffName != null)
               {
                  this.menfr.txt_diff.text = String(Stats_Classes.getDiffName(uint(MatchSettings.qmDiff)));
               }
               if(this.menfr.txt_recc && MatchSettings && Stats_Classes && Stats_Classes.getReccLevel != null)
               {
                  this.menfr.txt_recc.text = "Recommended Level: " + Stats_Classes.getReccLevel(int(MatchSettings.qmDiff));
               }

               this.tempAr = ["pscore", "nscore", "psoldiers", "nsoldiers", "pskills", "nskills", "pstreaks", "nstreaks", "pmod", "nmod", "pdiff", "ndiff"];
               break;

            case "campaign":
               if(MatchSettings)
               {
                  MatchSettings.caType = 0;
               }
               _loc1_ = 1;
               while(_loc1_ <= 15)
               {
                  var _loc10_bar:* = this.menfr["bar" + _loc1_];
                  if(_loc10_bar)
                  {
                     if(_loc10_bar.txt_num)
                     {
                        _loc10_bar.txt_num.text = "" + _loc1_;
                     }
                     if(!SD || _loc1_ > uint(SD.curCampaign))
                     {
                        if(_loc10_bar.txt_name)
                        {
                           _loc10_bar.txt_name.text = "Locked";
                        }
                        _loc10_bar.alpha = 0.5;
                     }
                     else
                     {
                        if(Stats_Campaign && Stats_Campaign.setMatch != null)
                        {
                           Stats_Campaign.setMatch(_loc1_, true);
                        }
                        if(_loc10_bar.txt_name && MatchSettings)
                        {
                           _loc10_bar.txt_name.text = String(MatchSettings.caName || "");
                        }
                     }
                  }
                  _loc1_++;
               }
               if(this.menfr.mc_map)
               {
                  if(this.menfr.mc_map.bt_prev) { this.menfr.mc_map.bt_prev.visible = false; }
                  if(this.menfr.mc_map.bt_next) { this.menfr.mc_map.bt_next.visible = false; }
               }
               if(SD)
               {
                  this.selectMission(SD.curCampaign);
               }
               break;

            case "challenges":
               if(SD && SD.curChallenge == 1 && SD.curCampaign <= 7 && !SD.warnChallenges)
               {
                  SD.warnChallenges = true;
                  if(this.menfr.gotoAndStop)
                  {
                     this.menfr.gotoAndStop("tochallenges");
                  }
                  break;
               }
               if(MatchSettings)
               {
                  MatchSettings.caType = 1;
               }
               _loc1_ = 1;
               while(_loc1_ <= 15)
               {
                  var _loc11_bar:* = this.menfr["bar" + _loc1_];
                  if(_loc11_bar)
                  {
                     if(_loc11_bar.txt_num)
                     {
                        _loc11_bar.txt_num.text = "" + _loc1_;
                     }
                     if(!SD || _loc1_ > uint(SD.curChallenge))
                     {
                        if(_loc11_bar.txt_name)
                        {
                           _loc11_bar.txt_name.text = "Locked";
                        }
                        _loc11_bar.alpha = 0.5;
                     }
                     else
                     {
                        if(Stats_Campaign && Stats_Campaign.setMatch != null)
                        {
                           Stats_Campaign.setMatch(_loc1_, true);
                        }
                        if(_loc11_bar.txt_name && MatchSettings)
                        {
                           _loc11_bar.txt_name.text = String(MatchSettings.caName || "");
                        }
                     }
                  }
                  _loc1_++;
               }
               if(this.menfr.mc_map)
               {
                  if(this.menfr.mc_map.bt_prev) { this.menfr.mc_map.bt_prev.visible = false; }
                  if(this.menfr.mc_map.bt_next) { this.menfr.mc_map.bt_next.visible = false; }
               }
               if(SD)
               {
                  this.selectMission(SD.curChallenge);
               }
               break;

            case "soldiers":
               var _loc12_sel:uint = SD ? uint(SD.selClass) : 1;
               var _loc13_save:Object = (SD && SD.classSaves) ? SD.classSaves[_loc12_sel] : null;
               var _loc14_clsInfo:Object = (Stats_Classes && Stats_Classes.getClass != null) ? Stats_Classes.getClass(_loc12_sel) : null;

               _loc1_ = 1;
               while(_loc1_ <= 4)
               {
                  var _loc15_ic:* = this.menfr["bt_icon" + _loc1_];
                  if(_loc15_ic)
                  {
                     _loc15_ic.alpha = 0.5;
                     if(_loc15_ic.gotoAndStop && Stats_Classes && Stats_Classes.getClass != null)
                     {
                        var _loc16_c:Object = Stats_Classes.getClass(_loc1_);
                        if(_loc16_c) { _loc15_ic.gotoAndStop(_loc16_c.icon); }
                     }
                  }
                  _loc1_++;
               }
               if(this.menfr["bt_icon" + _loc12_sel])
               {
                  this.menfr["bt_icon" + _loc12_sel].alpha = 1;
               }

               _loc1_ = 1;
               while(_loc1_ <= 5)
               {
                  var _loc17_col:* = this.menfr["bt_color" + _loc1_];
                  if(_loc17_col)
                  {
                     _loc17_col.alpha = 0.5;
                     if(_loc17_col.gotoAndStop)
                     {
                        _loc17_col.gotoAndStop(_loc1_);
                     }
                  }
                  _loc1_++;
               }
               if(_loc13_save && this.menfr["bt_color" + _loc13_save.skin])
               {
                  this.menfr["bt_color" + _loc13_save.skin].alpha = 1;
               }

               if(this.menfr.txt_classname && _loc14_clsInfo)
               {
                  this.menfr.txt_classname.text = String(_loc14_clsInfo.name || "");
               }
               if(this.menfr.txt_level && _loc13_save)
               {
                  this.menfr.txt_level.text = "Level " + _loc13_save.level;
               }
               if(_loc13_save)
               {
                  if(_loc13_save.level != 50)
                  {
                     var _loc18_nextExp:Number = (Stats_Classes && Stats_Classes.getNextExp != null) ? Number(Stats_Classes.getNextExp(uint(_loc13_save.level))) : 0;
                     if(this.menfr.txt_exp)
                     {
                        this.menfr.txt_exp.text = "Exp " + _loc13_save.exp + " / " + _loc18_nextExp;
                     }
                     if(this.menfr.bar_exp && _loc18_nextExp > 0)
                     {
                        this.menfr.bar_exp.width = (Number(_loc13_save.exp) / _loc18_nextExp) * 220;
                     }
                  }
                  else
                  {
                     if(this.menfr.txt_exp)
                     {
                        this.menfr.txt_exp.text = "Level Maxed";
                     }
                     if(this.menfr.bar_exp)
                     {
                        this.menfr.bar_exp.width = 220;
                     }
                  }
               }

               _loc3_ = (_loc14_clsInfo ? Number(_loc14_clsInfo.startFrame) : 0) + (_loc13_save ? Number(_loc13_save.skin) : 0);
               if(this.menfr.char)
               {
                  if(this.menfr.char.headhold && this.menfr.char.headhold.gotoAndStop) { this.menfr.char.headhold.gotoAndStop(_loc3_); }
                  if(this.menfr.char.body && this.menfr.char.body.gotoAndStop) { this.menfr.char.body.gotoAndStop(_loc3_); }
                  if(this.menfr.char.legup1)
                  {
                     if(this.menfr.char.legup1.gotoAndStop) { this.menfr.char.legup1.gotoAndStop(_loc3_); }
                     if(this.menfr.char.legup1.gun) { this.menfr.char.legup1.gun.visible = false; }
                  }
                  if(this.menfr.char.legup2)
                  {
                     if(this.menfr.char.legup2.gotoAndStop) { this.menfr.char.legup2.gotoAndStop(_loc3_); }
                     if(this.menfr.char.legup2.gun) { this.menfr.char.legup2.gun.visible = false; }
                  }
                  if(this.menfr.char.leglow1 && this.menfr.char.leglow1.gotoAndStop) { this.menfr.char.leglow1.gotoAndStop(_loc3_); }
                  if(this.menfr.char.leglow2 && this.menfr.char.leglow2.gotoAndStop) { this.menfr.char.leglow2.gotoAndStop(_loc3_); }
                  if(this.menfr.char.foot1 && this.menfr.char.foot1.gotoAndStop) { this.menfr.char.foot1.gotoAndStop(_loc3_); }
                  if(this.menfr.char.foot2 && this.menfr.char.foot2.gotoAndStop) { this.menfr.char.foot2.gotoAndStop(_loc3_); }

                  if(_loc13_save && Stats_Guns && Stats_Guns.gunOb)
                  {
                     var _loc19_pGun:Object = Stats_Guns.gunOb[_loc13_save.primary];
                     if(this.menfr.char.gun && this.menfr.char.gun.gotoAndStop && _loc19_pGun)
                     {
                        this.menfr.char.gun.gotoAndStop(_loc19_pGun.sprite);
                     }
                  }

                  if(this.menfr.char.arm1hold)
                  {
                     if(this.menfr.char.arm1hold.armup1 && this.menfr.char.arm1hold.armup1.gotoAndStop) { this.menfr.char.arm1hold.armup1.gotoAndStop(_loc3_); }
                     if(this.menfr.char.arm1hold.armlow1 && this.menfr.char.arm1hold.armlow1.gotoAndStop) { this.menfr.char.arm1hold.armlow1.gotoAndStop(_loc3_); }
                     if(this.menfr.char.arm1hold.hand1 && this.menfr.char.arm1hold.hand1.gotoAndStop) { this.menfr.char.arm1hold.hand1.gotoAndStop(_loc3_); }
                     if(this.menfr.char.arm1hold.hand2 && this.menfr.char.arm1hold.hand2.gotoAndStop) { this.menfr.char.arm1hold.hand2.gotoAndStop(_loc3_); }
                     if(_loc13_save && Stats_Guns && Stats_Guns.gunOb)
                     {
                        var _loc20_sGun:Object = Stats_Guns.gunOb[_loc13_save.secondary];
                        if(this.menfr.char.arm1hold.gun && this.menfr.char.arm1hold.gun.gotoAndStop && _loc20_sGun)
                        {
                           this.menfr.char.arm1hold.gun.gotoAndStop(_loc20_sGun.sprite);
                        }
                     }
                  }
               }

               if(_loc13_save)
               {
                  if(this.menfr.bt_primary && this.menfr.bt_primary.mc_gun && Stats_Guns && Stats_Guns.gunOb)
                  {
                     this.menfr.bt_primary.mc_gun.setGun(Stats_Guns.gunOb[_loc13_save.primary], "Primary");
                  }
                  if(this.menfr.bt_secondary && this.menfr.bt_secondary.mc_gun && Stats_Guns && Stats_Guns.gunOb)
                  {
                     this.menfr.bt_secondary.mc_gun.setGun(Stats_Guns.gunOb[_loc13_save.secondary], "Secondary");
                  }
                  if(this.menfr.bt_skill && Stats_Skills && Stats_Skills.skillOb)
                  {
                     this.menfr.bt_skill.setSkill(Stats_Skills.skillOb[_loc13_save.skill]);
                  }
                  if(this.menfr.bt_killstreak && Stats_Streaks && Stats_Streaks.streakOb)
                  {
                     this.menfr.bt_killstreak.setStreak(Stats_Streaks.streakOb[_loc13_save.streak]);
                  }
               }

               if(!this.tempOb || this.tempOb.hp == null)
               {
                  this.tempOb = {
                     "hp": 0,
                     "crit": 0,
                     "aim": 0,
                     "amm": 0
                  };
               }
               if(this.tempStr == "return")
               {
                  if(this.menfr.bt_primary && this.menfr.bt_primary.mc_gun && this.menfr.bt_primary.mc_gun.modStats)
                  {
                     this.menfr.bt_primary.mc_gun.modStats(true);
                  }
                  if(this.menfr.bt_secondary && this.menfr.bt_secondary.mc_gun && this.menfr.bt_secondary.mc_gun.modStats)
                  {
                     this.menfr.bt_secondary.mc_gun.modStats(true);
                  }
               }
               this.tempStr = "";
               if(this.menfr.txt_funds && _loc13_save && UT && UT.addNumCommas != null)
               {
                  this.menfr.txt_funds.text = "$" + UT.addNumCommas(_loc13_save.funds);
               }
               break;

            case "primary":
               var _loc21_saveP:Object = (SD && SD.classSaves) ? SD.classSaves[SD.selClass] : null;
               if(this.menfr.txt_funds && _loc21_saveP && UT && UT.addNumCommas != null)
               {
                  this.menfr.txt_funds.text = "$" + UT.addNumCommas(_loc21_saveP.funds);
               }
               if(this.menfr.bt_gun && this.menfr.bt_gun.mc_gun && _loc21_saveP && Stats_Guns && Stats_Guns.gunOb)
               {
                  this.menfr.bt_gun.mc_gun.setGun(Stats_Guns.gunOb[_loc21_saveP.primary], "", this.menfr);
                  if(this.menfr.bt_gun.mc_gun.modStats)
                  {
                     this.menfr.bt_gun.mc_gun.modStats(true);
                  }
               }
               this.tempAr = [];
               this.tempStr = _loc21_saveP ? String(_loc21_saveP.primary || "") : "";
               var _loc22_pList:Array = (Stats_Guns && Stats_Guns.classAr && SD) ? Stats_Guns.classAr[SD.selClass] : null;
               _loc1_ = 0;
               _loc1_len = _loc22_pList ? uint(_loc22_pList.length) : 0;
               while(_loc1_ < _loc1_len)
               {
                  _loc4_ = new Holder_Gun(_loc22_pList[_loc1_]);
                  _loc4_.y = _loc1_ * 95;
                  this.tempAr.push(_loc4_);
                  if(this.menfr.gunCont)
                  {
                     this.menfr.gunCont.addChild(_loc4_);
                  }
                  if(_loc4_.gun && _loc4_.gun.id == this.tempStr && _loc4_.gotoAndStop)
                  {
                     _loc4_.gotoAndStop(3);
                  }
                  _loc1_++;
               }
               if(this.menfr.gunCont && this.menfr.gunMask)
               {
                  this.menfr.gunCont.mask = this.menfr.gunMask;
               }
               break;

            case "secondary":
               var _loc23_saveS:Object = (SD && SD.classSaves) ? SD.classSaves[SD.selClass] : null;
               if(this.menfr.txt_funds && _loc23_saveS && UT && UT.addNumCommas != null)
               {
                  this.menfr.txt_funds.text = "$" + UT.addNumCommas(_loc23_saveS.funds);
               }
               if(this.menfr.bt_gun && this.menfr.bt_gun.mc_gun && _loc23_saveS && Stats_Guns && Stats_Guns.gunOb)
               {
                  this.menfr.bt_gun.mc_gun.setGun(Stats_Guns.gunOb[_loc23_saveS.secondary], "", this.menfr);
                  if(this.menfr.bt_gun.mc_gun.modStats)
                  {
                     this.menfr.bt_gun.mc_gun.modStats(true);
                  }
               }
               this.tempAr = [];
               this.tempStr = _loc23_saveS ? String(_loc23_saveS.secondary || "") : "";
               var _loc24_sList:Array = (Stats_Guns && Stats_Guns.classAr) ? Stats_Guns.classAr[0] : null;
               _loc1_ = 0;
               _loc1_len = _loc24_sList ? uint(_loc24_sList.length) : 0;
               while(_loc1_ < _loc1_len)
               {
                  _loc4_ = new Holder_Gun(_loc24_sList[_loc1_]);
                  _loc4_.y = _loc1_ * 95;
                  this.tempAr.push(_loc4_);
                  if(this.menfr.gunCont)
                  {
                     this.menfr.gunCont.addChild(_loc4_);
                  }
                  if(_loc4_.gun && _loc4_.gun.id == this.tempStr && _loc4_.gotoAndStop)
                  {
                     _loc4_.gotoAndStop(3);
                  }
                  _loc1_++;
               }
               if(this.menfr.gunCont && this.menfr.gunMask)
               {
                  this.menfr.gunCont.mask = this.menfr.gunMask;
               }
               break;

            case "skill":
               var _loc25_saveSk:Object = (SD && SD.classSaves) ? SD.classSaves[SD.selClass] : null;
               if(this.menfr.txt_funds && _loc25_saveSk && UT && UT.addNumCommas != null)
               {
                  this.menfr.txt_funds.text = "$" + UT.addNumCommas(_loc25_saveSk.funds);
               }
               if(this.menfr.bt_skillbox && this.menfr.bt_skillbox.mc_skill && _loc25_saveSk && Stats_Skills && Stats_Skills.skillOb)
               {
                  this.menfr.bt_skillbox.mc_skill.setSkill(Stats_Skills.skillOb[_loc25_saveSk.skill]);
                  if(this.menfr.bt_skillbox.mc_skill.setText)
                  {
                     this.menfr.bt_skillbox.mc_skill.setText(this.menfr);
                  }
               }
               this.tempAr = [];
               this.tempStr = _loc25_saveSk ? String(_loc25_saveSk.skill || "") : "";
               var _loc26_skList:Array = (Stats_Skills && Stats_Skills.classAr && SD) ? Stats_Skills.classAr[SD.selClass] : null;
               _loc1_ = 0;
               _loc1_len = _loc26_skList ? uint(_loc26_skList.length) : 0;
               while(_loc1_ < _loc1_len)
               {
                  _loc5_ = new Holder_Skill(_loc26_skList[_loc1_]);
                  _loc5_.y = _loc1_ * 95;
                  this.tempAr.push(_loc5_);
                  if(this.menfr.gunCont)
                  {
                     this.menfr.gunCont.addChild(_loc5_);
                  }
                  if(_loc5_.skill && _loc5_.skill.id == this.tempStr && _loc5_.gotoAndStop)
                  {
                     _loc5_.gotoAndStop(3);
                  }
                  _loc1_++;
               }
               if(this.menfr.gunCont && this.menfr.gunMask)
               {
                  this.menfr.gunCont.mask = this.menfr.gunMask;
               }
               break;

            case "killstreak":
               var _loc27_saveSt:Object = (SD && SD.classSaves) ? SD.classSaves[SD.selClass] : null;
               if(this.menfr.txt_funds && _loc27_saveSt && UT && UT.addNumCommas != null)
               {
                  this.menfr.txt_funds.text = "$" + UT.addNumCommas(_loc27_saveSt.funds);
               }
               if(this.menfr.bt_skillbox && this.menfr.bt_skillbox.mc_skill && _loc27_saveSt && Stats_Streaks && Stats_Streaks.streakOb)
               {
                  this.menfr.bt_skillbox.mc_skill.setStreak(Stats_Streaks.streakOb[_loc27_saveSt.streak]);
                  if(this.menfr.bt_skillbox.mc_skill.setText)
                  {
                     this.menfr.bt_skillbox.mc_skill.setText(this.menfr);
                  }
               }
               this.tempAr = [];
               this.tempStr = _loc27_saveSt ? String(_loc27_saveSt.streak || "") : "";
               var _loc28_stList:Array = (Stats_Streaks && Stats_Streaks.classAr && SD) ? Stats_Streaks.classAr[SD.selClass] : null;
               _loc1_ = 0;
               _loc1_len = _loc28_stList ? uint(_loc28_stList.length) : 0;
               while(_loc1_ < _loc1_len)
               {
                  _loc5_ = new Holder_Skill(_loc28_stList[_loc1_]);
                  _loc5_.y = _loc1_ * 95;
                  this.tempAr.push(_loc5_);
                  if(this.menfr.gunCont)
                  {
                     this.menfr.gunCont.addChild(_loc5_);
                  }
                  if(_loc5_.streak && _loc5_.streak.id == this.tempStr && _loc5_.gotoAndStop)
                  {
                     _loc5_.gotoAndStop(3);
                  }
                  _loc1_++;
               }
               if(this.menfr.gunCont && this.menfr.gunMask)
               {
                  this.menfr.gunCont.mask = this.menfr.gunMask;
               }
               break;

            case "options":
               this.tempAr = [
                  this.menfr.rd_qualL, this.menfr.rd_qualM, this.menfr.rd_qualH,
                  this.menfr.rd_partL, this.menfr.rd_partM, this.menfr.rd_partH,
                  this.menfr.cb_light, this.menfr.cb_music, this.menfr.cb_sound,
                  this.menfr.cb_voices, this.menfr.cb_shake, this.menfr.cb_bloody,
                  this.menfr.rd_bloodL, this.menfr.rd_bloodM, this.menfr.rd_bloodH
               ];

               if(SD)
               {
                  if(SD.graphQual == 0 && this.menfr.rd_qualL) { this.menfr.rd_qualL.selected = true; }
                  if(SD.graphQual == 1 && this.menfr.rd_qualM) { this.menfr.rd_qualM.selected = true; }
                  if(SD.graphQual == 2 && this.menfr.rd_qualH) { this.menfr.rd_qualH.selected = true; }

                  if(SD.graphPart == 0 && this.menfr.rd_partL) { this.menfr.rd_partL.selected = true; }
                  if(SD.graphPart == 1 && this.menfr.rd_partM) { this.menfr.rd_partM.selected = true; }
                  if(SD.graphPart == 2 && this.menfr.rd_partH) { this.menfr.rd_partH.selected = true; }

                  if(this.menfr.cb_light) { this.menfr.cb_light.selected = Boolean(SD.graphLights); }
                  if(this.menfr.cb_music) { this.menfr.cb_music.selected = Boolean(SD.music); }
                  if(this.menfr.cb_sound) { this.menfr.cb_sound.selected = Boolean(SD.sound); }
                  if(this.menfr.cb_voices) { this.menfr.cb_voices.selected = Boolean(SD.voices); }
                  if(this.menfr.cb_shake) { this.menfr.cb_shake.selected = Boolean(SD.screenShake); }
                  if(this.menfr.cb_bloody) { this.menfr.cb_bloody.selected = Boolean(SD.screenBlood); }

                  if(SD.blood == 0 && this.menfr.rd_bloodL) { this.menfr.rd_bloodL.selected = true; }
                  if(SD.blood == 1 && this.menfr.rd_bloodM) { this.menfr.rd_bloodM.selected = true; }
                  if(SD.blood == 2 && this.menfr.rd_bloodH) { this.menfr.rd_bloodH.selected = true; }

                  if(this.menfr.sl_music) { this.menfr.sl_music.value = SD.music; }
                  if(this.menfr.sl_sound) { this.menfr.sl_sound.value = SD.sound; }
               }
               break;

            case "medals":
               _loc1_ = 0;
               while(_loc1_ < 10)
               {
                  var _loc29_achCard:* = this.menfr["ach" + _loc1_];
                  var _loc30_achData:Object = (Stats_Achievements && Stats_Achievements.getAchievementNum != null) ? Stats_Achievements.getAchievementNum(_loc1_) : null;
                  if(_loc29_achCard && _loc30_achData)
                  {
                     if(_loc29_achCard.txt_desc)
                     {
                        _loc29_achCard.txt_desc.text = String(_loc30_achData.desc || "");
                     }
                     if(!SD || !SD.achievements || SD.achievements.indexOf(_loc1_) == -1)
                     {
                        if(_loc30_achData.secret && _loc29_achCard.txt_desc)
                        {
                           _loc29_achCard.txt_desc.text = "Secret achievement";
                        }
                        if(_loc29_achCard.gotoAndStop)
                        {
                           _loc29_achCard.gotoAndStop(2);
                        }
                     }
                     else if(_loc29_achCard.gotoAndStop)
                     {
                        _loc29_achCard.gotoAndStop(1);
                     }
                     if(_loc29_achCard.icon && _loc29_achCard.icon.gotoAndStop && Stats_Achievements && Stats_Achievements.achOrder)
                     {
                        _loc29_achCard.icon.gotoAndStop(Stats_Achievements.achOrder[_loc1_]);
                     }
                     if(_loc29_achCard.txt_name)
                     {
                        _loc29_achCard.txt_name.text = String(_loc30_achData.name || "");
                     }
                     if(_loc29_achCard.txt_unlock)
                     {
                        if(!_loc30_achData.unlock)
                        {
                           _loc29_achCard.txt_unlock.text = "";
                        }
                        else
                        {
                           var _loc31_uMod:Object = (Stats_Misc && Stats_Misc.getMod != null) ? Stats_Misc.getMod(String(_loc30_achData.unlock)) : null;
                           _loc29_achCard.txt_unlock.text = "Unlocks " + (_loc31_uMod ? String(_loc31_uMod.name || "") : "") + " mod";
                        }
                     }
                  }
                  _loc1_++;
               }
               break;
         }

         this.onMenuInit();
      }

      public function EnterFrame() : void
      {
         if(!this.menfr)
         {
            return;
         }

         var _loc1_:uint = 0;
         var _loc1_len:uint = 0;
         var _loc2_:Object = null;

         _loc1_ = 0;
         _loc1_len = this.tabbuts ? uint(this.tabbuts.length) : 0;
         while(_loc1_ < _loc1_len)
         {
            if(this.curTab != this.tabbuts[_loc1_])
            {
               var _loc3_tabBtn:* = this.menfr["btn_" + this.tabbuts[_loc1_]];
               if(_loc3_tabBtn)
               {
                  _loc3_tabBtn.alpha = !this.ht(_loc3_tabBtn) ? 0.5 : 1;
               }
            }
            _loc1_++;
         }

         if(SD && SD.setLogos != null)
         {
            SD.setLogos(this.menfr.logo1, this.menfr.logo2);
         }

         switch(this.curLabel)
         {
            case "play":
               if(this.menfr.bt_campaign)
               {
                  this.menfr.bt_campaign.alpha = !this.ht(this.menfr.bt_campaign) ? 0.5 : 1;
               }
               if(this.menfr.bt_challenges)
               {
                  this.menfr.bt_challenges.alpha = !this.ht(this.menfr.bt_challenges) ? 0.5 : 1;
               }
               if(this.menfr.bt_quickmatch)
               {
                  this.menfr.bt_quickmatch.alpha = !this.ht(this.menfr.bt_quickmatch) ? 0.5 : 1;
               }
               if(this.menfr.txt_name && SD)
               {
                  SD.name = String(this.menfr.txt_name.text);
               }
               break;

            case "home":
               if(this.menfr.txt_name && SD)
               {
                  SD.name = String(this.menfr.txt_name.text);
               }
               break;

            case "name":
               if(this.menfr.txt_name && SD)
               {
                  SD.name = String(this.menfr.txt_name.text);
               }
               if(this.menfr.bt_continue)
               {
                  this.menfr.bt_continue.alpha = !this.ht(this.menfr.bt_continue) ? 0.5 : 1;
               }
               break;

            case "toquickmatch":
            case "tochallenges":
               if(this.menfr.bt_goto)
               {
                  this.menfr.bt_goto.alpha = !this.ht(this.menfr.bt_goto) ? 0.5 : 1;
               }
               if(this.menfr.bt_continue)
               {
                  this.menfr.bt_continue.alpha = !this.ht(this.menfr.bt_continue) ? 0.5 : 1;
               }
               break;

            case "quickmatch":
               if(this.menfr.mc_map)
               {
                  if(this.menfr.mc_map.bt_prev) { this.menfr.mc_map.bt_prev.alpha = !this.ht(this.menfr.mc_map.bt_prev) ? 0.5 : 1; }
                  if(this.menfr.mc_map.bt_next) { this.menfr.mc_map.bt_next.alpha = !this.ht(this.menfr.mc_map.bt_next) ? 0.5 : 1; }
               }
               if(this.menfr.bt_start)
               {
                  this.menfr.bt_start.alpha = !this.ht(this.menfr.bt_start) ? 0.5 : 1;
               }
               if(this.menfr.bt_back)
               {
                  this.menfr.bt_back.alpha = !this.ht(this.menfr.bt_back) ? 0.5 : 1;
               }
               if(this.menfr.mc_teams)
               {
                  if(this.menfr.mc_teams.bt_add0) { this.menfr.mc_teams.bt_add0.alpha = !this.ht(this.menfr.mc_teams.bt_add0) ? 0.5 : 1; }
                  if(this.menfr.mc_teams.bt_add1) { this.menfr.mc_teams.bt_add1.alpha = !this.ht(this.menfr.mc_teams.bt_add1) ? 0.5 : 1; }
                  if(this.menfr.mc_teams.bt_add2) { this.menfr.mc_teams.bt_add2.alpha = !this.ht(this.menfr.mc_teams.bt_add2) ? 0.5 : 1; }
                  if(this.menfr.mc_teams.bt_rem0) { this.menfr.mc_teams.bt_rem0.alpha = !this.ht(this.menfr.mc_teams.bt_rem0) ? 0.5 : 1; }
                  if(this.menfr.mc_teams.bt_rem1) { this.menfr.mc_teams.bt_rem1.alpha = !this.ht(this.menfr.mc_teams.bt_rem1) ? 0.5 : 1; }
                  if(this.menfr.mc_teams.bt_rem2) { this.menfr.mc_teams.bt_rem2.alpha = !this.ht(this.menfr.mc_teams.bt_rem2) ? 0.5 : 1; }
               }
               _loc1_ = 0;
               _loc1_len = (Stats_Misc && Stats_Misc.gameModes) ? uint(Stats_Misc.gameModes.length) : 0;
               while(_loc1_ < _loc1_len)
               {
                  if(MatchSettings && Stats_Misc.gameModes[_loc1_] != MatchSettings.qmMode)
                  {
                     var _loc4_gmIcon:* = this.menfr["mc_icon" + _loc1_];
                     if(_loc4_gmIcon)
                     {
                        _loc4_gmIcon.alpha = !this.ht(_loc4_gmIcon) ? 0.5 : 1;
                     }
                  }
                  _loc1_++;
               }
               _loc1_ = 0;
               _loc1_len = this.tempAr ? uint(this.tempAr.length) : 0;
               while(_loc1_ < _loc1_len)
               {
                  var _loc5_optBtn:* = this.menfr["bt_" + this.tempAr[_loc1_]];
                  if(_loc5_optBtn)
                  {
                     _loc5_optBtn.alpha = !this.ht(_loc5_optBtn) ? 0.2 : 1;
                  }
                  _loc1_++;
               }
               break;

            case "campaign":
               var _loc1_campMax:uint = (SD && MatchSettings) ? Math.min(uint(SD.curCampaign), 15) : 0;
               _loc1_ = 1;
               while(_loc1_ <= _loc1_campMax)
               {
                  if(_loc1_ != uint(MatchSettings.caStage))
                  {
                     var _loc6_cBar:* = this.menfr["bar" + _loc1_];
                     if(_loc6_cBar && _loc6_cBar.gotoAndStop)
                     {
                        _loc6_cBar.gotoAndStop(!this.ht(_loc6_cBar) ? 1 : 2);
                     }
                  }
                  _loc1_++;
               }
               if(this.menfr.bt_start) { this.menfr.bt_start.alpha = !this.ht(this.menfr.bt_start) ? 0.5 : 1; }
               if(this.menfr.bt_back) { this.menfr.bt_back.alpha = !this.ht(this.menfr.bt_back) ? 0.5 : 1; }
               break;

            case "challenges":
               var _loc1_chalMax:uint = (SD && MatchSettings) ? Math.min(uint(SD.curChallenge), 15) : 0;
               _loc1_ = 1;
               while(_loc1_ <= _loc1_chalMax)
               {
                  if(_loc1_ != uint(MatchSettings.caStage))
                  {
                     var _loc7_chBar:* = this.menfr["bar" + _loc1_];
                     if(_loc7_chBar && _loc7_chBar.gotoAndStop)
                     {
                        _loc7_chBar.gotoAndStop(!this.ht(_loc7_chBar) ? 1 : 2);
                     }
                  }
                  _loc1_++;
               }
               if(this.menfr.bt_start) { this.menfr.bt_start.alpha = !this.ht(this.menfr.bt_start) ? 0.5 : 1; }
               if(this.menfr.bt_back) { this.menfr.bt_back.alpha = !this.ht(this.menfr.bt_back) ? 0.5 : 1; }
               break;

            case "soldiers":
               var _loc1_selClass:uint = SD ? uint(SD.selClass) : 1;
               _loc1_ = 1;
               while(_loc1_ <= 4)
               {
                  if(_loc1_selClass != _loc1_)
                  {
                     var _loc8_sIcon:* = this.menfr["bt_icon" + _loc1_];
                     if(_loc8_sIcon)
                     {
                        _loc8_sIcon.alpha = !this.ht(_loc8_sIcon) ? 0.5 : 0.8;
                     }
                  }
                  _loc1_++;
               }
               var _loc9_curSave:Object = (SD && SD.classSaves) ? SD.classSaves[_loc1_selClass] : null;
               _loc1_ = 1;
               while(_loc1_ <= 5)
               {
                  if(!_loc9_curSave || _loc9_curSave.skin != _loc1_)
                  {
                     var _loc10_sCol:* = this.menfr["bt_color" + _loc1_];
                     if(_loc10_sCol)
                     {
                        _loc10_sCol.alpha = !this.ht(_loc10_sCol) ? 0.5 : 0.8;
                     }
                  }
                  _loc1_++;
               }

               _loc2_ = (Stats_Classes && Stats_Classes.getClass != null) ? Stats_Classes.getClass(_loc1_selClass, _loc9_curSave ? uint(_loc9_curSave.level) : 1) : null;
               if(_loc2_)
               {
                  if(this.menfr.bar_hp) { this.menfr.bar_hp.width += (Number(_loc2_.hp) / 300 * 135 - this.menfr.bar_hp.width) * 0.3; }
                  if(this.menfr.bar_crit) { this.menfr.bar_crit.width += (Number(_loc2_.crit) / 50 * 135 - this.menfr.bar_crit.width) * 0.3; }
                  if(this.menfr.bar_aim) { this.menfr.bar_aim.width += (Number(_loc2_.aim) / 130 * 135 - this.menfr.bar_aim.width) * 0.3; }
                  if(this.menfr.bar_amm) { this.menfr.bar_amm.width += (Number(_loc2_.amm) / 300 * 135 - this.menfr.bar_amm.width) * 0.3; }

                  if(this.menfr.box_hp) { this.menfr.box_hp.width += (Number(_loc2_.hpMax) / 300 * 135 - this.menfr.box_hp.width) * 0.3; }
                  if(this.menfr.box_crit) { this.menfr.box_crit.width += (Number(_loc2_.critMax) / 50 * 135 - this.menfr.box_crit.width) * 0.3; }
                  if(this.menfr.box_aim) { this.menfr.box_aim.width += (Number(_loc2_.aimMax) / 130 * 135 - this.menfr.box_aim.width) * 0.3; }
                  if(this.menfr.box_amm) { this.menfr.box_amm.width += (Number(_loc2_.ammMax) / 300 * 135 - this.menfr.box_amm.width) * 0.3; }

                  if(!this.tempOb)
                  {
                     this.tempOb = { "hp": 0, "crit": 0, "aim": 0, "amm": 0 };
                  }
                  this.tempOb.hp = Number(this.tempOb.hp) + (Number(_loc2_.hp) - Number(this.tempOb.hp)) * 0.5;
                  this.tempOb.crit = Number(this.tempOb.crit) + (Number(_loc2_.crit) - Number(this.tempOb.crit)) * 0.5;
                  this.tempOb.aim = Number(this.tempOb.aim) + (Number(_loc2_.aim) - Number(this.tempOb.aim)) * 0.5;
                  this.tempOb.amm = Number(this.tempOb.amm) + (Number(_loc2_.amm) - Number(this.tempOb.amm)) * 0.5;

                  if(this.menfr.txt_hp) { this.menfr.txt_hp.text = Math.round(Number(this.tempOb.hp)) + ""; }
                  if(this.menfr.txt_crit) { this.menfr.txt_crit.text = Math.round(Number(this.tempOb.crit)) + "%"; }
                  if(this.menfr.txt_aim) { this.menfr.txt_aim.text = Math.round(Number(this.tempOb.aim)) + "%"; }
                  if(this.menfr.txt_amm) { this.menfr.txt_amm.text = Math.round(Number(this.tempOb.amm)) + "%"; }
               }

               if(this.menfr.bt_primary && this.menfr.bt_primary.mc_gun)
               {
                  if(this.menfr.bt_primary.mc_gun.modStats) { this.menfr.bt_primary.mc_gun.modStats(); }
                  if(this.menfr.bt_primary.mc_gun.gotoAndStop) { this.menfr.bt_primary.mc_gun.gotoAndStop(!this.ht(this.menfr.bt_primary.mc_gun) ? 1 : 2); }
               }
               if(this.menfr.bt_secondary && this.menfr.bt_secondary.mc_gun)
               {
                  if(this.menfr.bt_secondary.mc_gun.modStats) { this.menfr.bt_secondary.mc_gun.modStats(); }
                  if(this.menfr.bt_secondary.mc_gun.gotoAndStop) { this.menfr.bt_secondary.mc_gun.gotoAndStop(!this.ht(this.menfr.bt_secondary.mc_gun) ? 1 : 2); }
               }
               if(this.menfr.bt_skill && this.menfr.bt_skill.gotoAndStop)
               {
                  this.menfr.bt_skill.gotoAndStop(!this.ht(this.menfr.bt_skill) ? 1 : 2);
               }
               if(this.menfr.bt_killstreak && this.menfr.bt_killstreak.gotoAndStop)
               {
                  this.menfr.bt_killstreak.gotoAndStop(!this.ht(this.menfr.bt_killstreak) ? 1 : 2);
               }
               break;

            case "primary":
            case "secondary":
               if(this.menfr.scrollbar && this.menfr.scrollbar.EnterFrame)
               {
                  this.menfr.scrollbar.EnterFrame(this.menfr);
               }
               if(this.menfr.bt_gun && this.menfr.bt_gun.mc_gun && this.menfr.bt_gun.mc_gun.modStats)
               {
                  this.menfr.bt_gun.mc_gun.modStats();
               }
               if(this.menfr.gunCont && this.menfr.gunMask && this.menfr.scrollbar)
               {
                  this.menfr.gunCont.y = Number(this.menfr.gunMask.y) + Number(this.menfr.scrollbar.scrollPos) * (Number(this.menfr.gunMask.height) - Number(this.menfr.gunCont.height));
               }
               _loc1_ = 0;
               _loc1_len = this.tempAr ? uint(this.tempAr.length) : 0;
               while(_loc1_ < _loc1_len)
               {
                  var _loc11_gItem:* = this.tempAr[_loc1_];
                  if(_loc11_gItem && _loc11_gItem.gun && _loc11_gItem.gun.id != this.tempStr && _loc11_gItem.gotoAndStop)
                  {
                     _loc11_gItem.gotoAndStop(!(this.ht(_loc11_gItem) && this.ht(this.menfr.gunMask)) ? 1 : 2);
                  }
                  _loc1_++;
               }
               if(this.menfr.bt_back) { this.menfr.bt_back.alpha = !this.ht(this.menfr.bt_back) ? 0.5 : 1; }
               if(this.menfr.bt_equip) { this.menfr.bt_equip.alpha = !this.ht(this.menfr.bt_equip) ? 0.5 : 1; }
               break;

            case "skill":
               if(this.menfr.scrollbar && this.menfr.scrollbar.EnterFrame)
               {
                  this.menfr.scrollbar.EnterFrame(this.menfr);
               }
               if(this.menfr.gunCont && this.menfr.gunMask && this.menfr.scrollbar)
               {
                  this.menfr.gunCont.y = Number(this.menfr.gunMask.y) + Number(this.menfr.scrollbar.scrollPos) * (Number(this.menfr.gunMask.height) - Number(this.menfr.gunCont.height));
               }
               _loc1_ = 0;
               _loc1_len = this.tempAr ? uint(this.tempAr.length) : 0;
               while(_loc1_ < _loc1_len)
               {
                  var _loc12_skItem:* = this.tempAr[_loc1_];
                  if(_loc12_skItem && _loc12_skItem.skill && _loc12_skItem.skill.id != this.tempStr && _loc12_skItem.gotoAndStop)
                  {
                     _loc12_skItem.gotoAndStop(!(this.ht(_loc12_skItem) && this.ht(this.menfr.gunMask)) ? 1 : 2);
                  }
                  _loc1_++;
               }
               if(this.menfr.bt_back) { this.menfr.bt_back.alpha = !this.ht(this.menfr.bt_back) ? 0.5 : 1; }
               if(this.menfr.bt_equip) { this.menfr.bt_equip.alpha = !this.ht(this.menfr.bt_equip) ? 0.5 : 1; }
               break;

            case "killstreak":
               if(this.menfr.scrollbar && this.menfr.scrollbar.EnterFrame)
               {
                  this.menfr.scrollbar.EnterFrame(this.menfr);
               }
               if(this.menfr.gunCont && this.menfr.gunMask && this.menfr.scrollbar)
               {
                  this.menfr.gunCont.y = Number(this.menfr.gunMask.y) + Number(this.menfr.scrollbar.scrollPos) * (Number(this.menfr.gunMask.height) - Number(this.menfr.gunCont.height));
               }
               _loc1_ = 0;
               _loc1_len = this.tempAr ? uint(this.tempAr.length) : 0;
               while(_loc1_ < _loc1_len)
               {
                  var _loc13_stItem:* = this.tempAr[_loc1_];
                  if(_loc13_stItem && _loc13_stItem.streak && _loc13_stItem.streak.id != this.tempStr && _loc13_stItem.gotoAndStop)
                  {
                     _loc13_stItem.gotoAndStop(!(this.ht(_loc13_stItem) && this.ht(this.menfr.gunMask)) ? 1 : 2);
                  }
                  _loc1_++;
               }
               if(this.menfr.bt_back) { this.menfr.bt_back.alpha = !this.ht(this.menfr.bt_back) ? 0.5 : 1; }
               if(this.menfr.bt_equip) { this.menfr.bt_equip.alpha = !this.ht(this.menfr.bt_equip) ? 0.5 : 1; }
               break;
         }

         this.onMenuTick();
      }

      private function updateEquipButtonState(pTargetId:String, pEquippedId:String, pLvlReq:Number, pCost:Number) : void
      {
         if(!this.menfr || !this.menfr.bt_equip || !SD || !SD.classSaves)
         {
            return;
         }
         var _loc1_save:Object = SD.classSaves[SD.selClass];
         if(pEquippedId != pTargetId)
         {
            if(_loc1_save && Number(_loc1_save.level) >= pLvlReq)
            {
               if(!SD.unlocks || SD.unlocks.indexOf(pTargetId) == -1)
               {
                  if(_loc1_save && Number(_loc1_save.funds) >= pCost)
                  {
                     this.menfr.bt_equip.textColor = 16776960;
                     this.menfr.bt_equip.text = "Buy $" + pCost;
                  }
                  else
                  {
                     this.menfr.bt_equip.textColor = 16750899;
                     this.menfr.bt_equip.text = "Req $" + pCost;
                  }
               }
               else
               {
                  this.menfr.bt_equip.textColor = 16777215;
                  this.menfr.bt_equip.text = "Equip";
               }
            }
            else
            {
               this.menfr.bt_equip.textColor = 16750899;
               this.menfr.bt_equip.text = "Req lvl " + pLvlReq;
            }
         }
         else
         {
            this.menfr.bt_equip.textColor = 13421772;
            this.menfr.bt_equip.text = "Equipped";
         }
      }

      public function MouseDown() : void
      {
         if(!this.menfr)
         {
            return;
         }

         var _loc1_:uint = 0;
         var _loc1_len:uint = 0;
         var _loc2_:* = null;

         if(this.menfr.logo1 && this.menfr.logo2 && SD && SD.pressLogos != null)
         {
            SD.pressLogos(this, this.menfr.logo1, this.menfr.logo2);
         }

         _loc1_ = 0;
         _loc1_len = this.tabbuts ? uint(this.tabbuts.length) : 0;
         while(_loc1_ < _loc1_len)
         {
            if(!(this.curTab == this.tabbuts[_loc1_] && this.tabbuts[_loc1_] != "play"))
            {
               var _loc3_tBtn:* = this.menfr["btn_" + this.tabbuts[_loc1_]];
               if(_loc3_tBtn && this.ht(_loc3_tBtn))
               {
                  this.curTab = String(this.tabbuts[_loc1_]);
                  if(this.menfr.gotoAndStop)
                  {
                     this.menfr.gotoAndStop(this.curTab);
                  }
                  if(SD && SD.saveGame != null)
                  {
                     SD.saveGame();
                  }
                  if(this.curTab == "soldiers" && SD)
                  {
                     this.playClassPreviewVoice(uint(SD.selClass));
                  }
                  if(SH && SH.playSound != null)
                  {
                     SH.playSound(S_Click, true);
                  }
               }
            }
            _loc1_++;
         }

         switch(this.curLabel)
         {
            case "play":
               if(this.menfr.bt_campaign && this.ht(this.menfr.bt_campaign))
               {
                  if(SH && SH.playSound != null) { SH.playSound(S_Click, true); }
                  if(this.menfr.gotoAndStop) { this.menfr.gotoAndStop("campaign"); }
               }
               if(this.menfr.bt_challenges && this.ht(this.menfr.bt_challenges))
               {
                  if(SH && SH.playSound != null) { SH.playSound(S_Click, true); }
                  if(this.menfr.gotoAndStop) { this.menfr.gotoAndStop("challenges"); }
               }
               if(this.menfr.bt_quickmatch && this.ht(this.menfr.bt_quickmatch))
               {
                  if(SH && SH.playSound != null) { SH.playSound(S_Click, true); }
                  if(this.menfr.gotoAndStop) { this.menfr.gotoAndStop("quickmatch"); }
               }
               if(Main.DEBUGMODE && SD)
               {
                  if(this.menfr.bt_ucamp && this.ht(this.menfr.bt_ucamp))
                  {
                     if(SH && SH.playSound != null) { SH.playSound(S_Equip); }
                     SD.curCampaign = 15;
                  }
                  if(this.menfr.bt_uchal && this.ht(this.menfr.bt_uchal))
                  {
                     if(SH && SH.playSound != null) { SH.playSound(S_Equip); }
                     SD.curChallenge = 15;
                  }
                  if(this.menfr.bt_msold && this.ht(this.menfr.bt_msold) && SD.classSaves)
                  {
                     if(SH && SH.playSound != null) { SH.playSound(S_Equip); }
                     if(SD.classSaves[1]) { SD.classSaves[1].level = 50; }
                     if(SD.classSaves[2]) { SD.classSaves[2].level = 50; }
                     if(SD.classSaves[3]) { SD.classSaves[3].level = 50; }
                     if(SD.classSaves[4]) { SD.classSaves[4].level = 50; }
                  }
                  if(this.menfr.bt_mfund && this.ht(this.menfr.bt_mfund) && SD.classSaves)
                  {
                     if(SH && SH.playSound != null) { SH.playSound(S_Equip); }
                     if(SD.classSaves[1]) { SD.classSaves[1].funds = 999999; }
                     if(SD.classSaves[2]) { SD.classSaves[2].funds = 999999; }
                     if(SD.classSaves[3]) { SD.classSaves[3].funds = 999999; }
                     if(SD.classSaves[4]) { SD.classSaves[4].funds = 999999; }
                  }
                  if(this.menfr.bt_reset && this.ht(this.menfr.bt_reset))
                  {
                     if(SH && SH.playSound != null) { SH.playSound(S_rocketExplode); }
                     if(SD.eraseGame != null) { SD.eraseGame(); }
                     if(SD.Init != null) { SD.Init(); }
                     if(this.menfr.txt_name)
                     {
                        this.menfr.txt_name.text = "Player";
                     }
                  }
               }
               break;

            case "name":
               if(this.menfr.bt_continue && this.ht(this.menfr.bt_continue))
               {
                  if(SH && SH.playSound != null) { SH.playSound(S_Click, true); }
                  if(this.menfr.gotoAndStop) { this.menfr.gotoAndStop("home"); }
               }
               break;

            case "toquickmatch":
               if(this.menfr.bt_goto && this.ht(this.menfr.bt_goto))
               {
                  if(SH && SH.playSound != null) { SH.playSound(S_Click, true); }
                  if(this.menfr.gotoAndStop) { this.menfr.gotoAndStop("campaign"); }
               }
               if(this.menfr.bt_continue && this.ht(this.menfr.bt_continue))
               {
                  if(SH && SH.playSound != null) { SH.playSound(S_Click, true); }
                  if(this.menfr.gotoAndStop) { this.menfr.gotoAndStop("quickmatch"); }
               }
               break;

            case "tochallenges":
               if(this.menfr.bt_goto && this.ht(this.menfr.bt_goto))
               {
                  if(SH && SH.playSound != null) { SH.playSound(S_Click, true); }
                  if(this.menfr.gotoAndStop) { this.menfr.gotoAndStop("campaign"); }
               }
               if(this.menfr.bt_continue && this.ht(this.menfr.bt_continue))
               {
                  if(SH && SH.playSound != null) { SH.playSound(S_Click, true); }
                  if(this.menfr.gotoAndStop) { this.menfr.gotoAndStop("challenges"); }
               }
               break;

            case "quickmatch":
               if(MatchSettings && Stats_Misc && Stats_Misc.gameModes)
               {
                  _loc1_ = 0;
                  _loc1_len = uint(Stats_Misc.gameModes.length);
                  while(_loc1_ < _loc1_len)
                  {
                     if(Stats_Misc.gameModes[_loc1_] != MatchSettings.qmMode)
                     {
                        var _loc4_gmClick:* = this.menfr["mc_icon" + _loc1_];
                        if(_loc4_gmClick && this.ht(_loc4_gmClick))
                        {
                           MatchSettings.qmMode = String(Stats_Misc.gameModes[_loc1_]);
                           var _loc5_gmSel:Object = (Stats_Misc.getGameMode != null) ? Stats_Misc.getGameMode(MatchSettings.qmMode) : null;
                           if(_loc5_gmSel)
                           {
                              MatchSettings.qmScore = uint(_loc5_gmSel.startscore);
                           }
                           this.Init();
                        }
                     }
                     _loc1_++;
                  }
               }

               _loc1_ = 0;
               _loc1_len = this.tempAr ? uint(this.tempAr.length) : 0;
               while(_loc1_ < _loc1_len)
               {
                  _loc2_ = this.tempAr[_loc1_];
                  var _loc6_optClick:* = this.menfr["bt_" + _loc2_];
                  if(_loc6_optClick && this.ht(_loc6_optClick) && MatchSettings && UT && UT.getNextEl != null)
                  {
                     switch(_loc2_)
                     {
                        case "pscore":
                           MatchSettings.qmScore = uint(UT.getNextEl(MatchSettings.qmScore, false, this.tempOb ? this.tempOb.scorelist : null));
                           break;
                        case "nscore":
                           MatchSettings.qmScore = uint(UT.getNextEl(MatchSettings.qmScore, true, this.tempOb ? this.tempOb.scorelist : null));
                           break;
                        case "psoldiers":
                           MatchSettings.qmSoldiers = int(MatchSettings.qmSoldiers) - 1;
                           if(MatchSettings.qmSoldiers < 0)
                           {
                              MatchSettings.qmSoldiers = 4;
                           }
                           break;
                        case "nsoldiers":
                           MatchSettings.qmSoldiers = int(MatchSettings.qmSoldiers) + 1;
                           if(MatchSettings.qmSoldiers > 4)
                           {
                              MatchSettings.qmSoldiers = 0;
                           }
                           break;
                        case "pskills":
                        case "nskills":
                           MatchSettings.qmSkills = !MatchSettings.qmSkills;
                           break;
                        case "pstreaks":
                        case "nstreaks":
                           MatchSettings.qmStreaks = !MatchSettings.qmStreaks;
                           break;
                        case "pmod":
                           MatchSettings.qmMod = String(UT.getNextEl(MatchSettings.qmMod, false, Stats_Misc ? Stats_Misc.mods : null));
                           break;
                        case "nmod":
                           MatchSettings.qmMod = String(UT.getNextEl(MatchSettings.qmMod, true, Stats_Misc ? Stats_Misc.mods : null));
                           break;
                        case "pdiff":
                           MatchSettings.qmDiff = uint(UT.getNextEl(MatchSettings.qmDiff, false, [1, 3, 5, 7, 9]));
                           break;
                        case "ndiff":
                           MatchSettings.qmDiff = uint(UT.getNextEl(MatchSettings.qmDiff, true, [1, 3, 5, 7, 9]));
                           break;
                     }
                     this.Init();
                  }
                  _loc1_++;
               }

               if(this.menfr.mc_teams && MatchSettings)
               {
                  if(this.menfr.mc_teams.bt_add0 && this.ht(this.menfr.mc_teams.bt_add0) && MatchSettings.addBot != null)
                  {
                     MatchSettings.addBot(0);
                     trace("added");
                     this.Init();
                  }
                  if(this.menfr.mc_teams.bt_add1 && this.ht(this.menfr.mc_teams.bt_add1) && MatchSettings.addBot != null)
                  {
                     MatchSettings.addBot(1);
                     this.Init();
                  }
                  if(this.menfr.mc_teams.bt_add2 && this.ht(this.menfr.mc_teams.bt_add2) && MatchSettings.addBot != null)
                  {
                     MatchSettings.addBot(2);
                     this.Init();
                  }
                  if(this.menfr.mc_teams.bt_rem0 && this.ht(this.menfr.mc_teams.bt_rem0) && MatchSettings.remBot != null)
                  {
                     MatchSettings.remBot(0);
                     this.Init();
                  }
                  if(this.menfr.mc_teams.bt_rem1 && this.ht(this.menfr.mc_teams.bt_rem1) && MatchSettings.remBot != null)
                  {
                     MatchSettings.remBot(1);
                     this.Init();
                  }
                  if(this.menfr.mc_teams.bt_rem2 && this.ht(this.menfr.mc_teams.bt_rem2) && MatchSettings.remBot != null)
                  {
                     MatchSettings.remBot(2);
                     this.Init();
                  }
               }

               if(this.menfr.mc_map && MatchSettings && UT && UT.getNextEl != null && Stats_Maps)
               {
                  if(this.menfr.mc_map.bt_next && this.ht(this.menfr.mc_map.bt_next))
                  {
                     MatchSettings.qmMap = String(UT.getNextEl(MatchSettings.qmMap, true, Stats_Maps.mapOrder));
                     this.Init();
                  }
                  if(this.menfr.mc_map.bt_prev && this.ht(this.menfr.mc_map.bt_prev))
                  {
                     MatchSettings.qmMap = String(UT.getNextEl(MatchSettings.qmMap, false, Stats_Maps.mapOrder));
                     this.Init();
                  }
               }

               if(this.menfr.bt_start && this.ht(this.menfr.bt_start))
               {
                  if(MatchSettings && MatchSettings.startQuickmatch != null)
                  {
                     MatchSettings.startQuickmatch();
                  }
                  if(this.main && this.main.startClass)
                  {
                     this.main.startClass(Game);
                  }
               }
               if(this.menfr.bt_back && this.ht(this.menfr.bt_back))
               {
                  if(SH && SH.playSound != null) { SH.playSound(S_Click, true); }
                  CURPLAYLABEL = "";
                  if(this.menfr.gotoAndStop) { this.menfr.gotoAndStop("play"); }
               }
               break;

            case "campaign":
               var _loc1_cClickMax:uint = SD ? Math.min(uint(SD.curCampaign), 15) : 0;
               _loc1_ = 1;
               while(_loc1_ <= _loc1_cClickMax)
               {
                  var _loc7_cClick:* = this.menfr["bar" + _loc1_];
                  if(_loc7_cClick && this.ht(_loc7_cClick))
                  {
                     this.selectMission(_loc1_);
                  }
                  _loc1_++;
               }
               if(this.menfr.bt_start && this.ht(this.menfr.bt_start))
               {
                  if(MatchSettings && MatchSettings.startCampaign != null)
                  {
                     MatchSettings.startCampaign();
                  }
                  if(this.main && this.main.startClass && MatchSettings)
                  {
                     if(!MatchSettings.preCutFrames)
                     {
                        this.main.startClass(Game);
                     }
                     else
                     {
                        this.main.startClass(Cutscene, {"type": "pre"});
                     }
                  }
               }
               if(this.menfr.bt_back && this.ht(this.menfr.bt_back))
               {
                  if(SH && SH.playSound != null) { SH.playSound(S_Click, true); }
                  CURPLAYLABEL = "";
                  if(this.menfr.gotoAndStop) { this.menfr.gotoAndStop("play"); }
               }
               break;

            case "challenges":
               var _loc1_chClickMax:uint = SD ? Math.min(uint(SD.curChallenge), 15) : 0;
               _loc1_ = 1;
               while(_loc1_ <= _loc1_chClickMax)
               {
                  var _loc8_chClick:* = this.menfr["bar" + _loc1_];
                  if(_loc8_chClick && this.ht(_loc8_chClick))
                  {
                     this.selectMission(_loc1_);
                  }
                  _loc1_++;
               }
               if(this.menfr.bt_start && this.ht(this.menfr.bt_start))
               {
                  if(MatchSettings && MatchSettings.startCampaign != null)
                  {
                     MatchSettings.startCampaign();
                  }
                  if(this.main && this.main.startClass && MatchSettings)
                  {
                     if(!MatchSettings.preCutFrames)
                     {
                        this.main.startClass(Game);
                     }
                     else
                     {
                        this.main.startClass(Cutscene, {"type": "pre"});
                     }
                  }
               }
               if(this.menfr.bt_back && this.ht(this.menfr.bt_back))
               {
                  if(SH && SH.playSound != null) { SH.playSound(S_Click, true); }
                  CURPLAYLABEL = "";
                  if(this.menfr.gotoAndStop) { this.menfr.gotoAndStop("play"); }
               }
               break;

            case "soldiers":
               if(SD)
               {
                  _loc1_ = 1;
                  while(_loc1_ <= 4)
                  {
                     if(SD.selClass != _loc1_)
                     {
                        var _loc9_clsBtn:* = this.menfr["bt_icon" + _loc1_];
                        if(_loc9_clsBtn && this.ht(_loc9_clsBtn))
                        {
                           SD.selClass = _loc1_;
                           this.playClassPreviewVoice(_loc1_);
                           this.Init();
                        }
                     }
                     _loc1_++;
                  }
               }

               var _loc10_sSave:Object = (SD && SD.classSaves) ? SD.classSaves[SD.selClass] : null;
               _loc1_ = 1;
               while(_loc1_ <= 5)
               {
                  if(_loc10_sSave && _loc10_sSave.skin != _loc1_)
                  {
                     var _loc11_colBtn:* = this.menfr["bt_color" + _loc1_];
                     if(_loc11_colBtn && this.ht(_loc11_colBtn))
                     {
                        _loc10_sSave.skin = _loc1_;
                        this.Init();
                     }
                  }
                  _loc1_++;
               }

               if(this.menfr.bt_primary && this.menfr.bt_primary.mc_gun && this.ht(this.menfr.bt_primary.mc_gun))
               {
                  if(SH && SH.playSound != null) { SH.playSound(S_Click, true); }
                  if(this.menfr.gotoAndStop) { this.menfr.gotoAndStop("primary"); }
                  return;
               }
               if(this.menfr.bt_secondary && this.menfr.bt_secondary.mc_gun && this.ht(this.menfr.bt_secondary.mc_gun))
               {
                  if(SH && SH.playSound != null) { SH.playSound(S_Click, true); }
                  if(this.menfr.gotoAndStop) { this.menfr.gotoAndStop("secondary"); }
                  return;
               }
               if(this.menfr.bt_skill && this.ht(this.menfr.bt_skill))
               {
                  if(SH && SH.playSound != null) { SH.playSound(S_Click, true); }
                  if(this.menfr.gotoAndStop) { this.menfr.gotoAndStop("skill"); }
                  return;
               }
               if(this.menfr.bt_killstreak && this.ht(this.menfr.bt_killstreak))
               {
                  if(SH && SH.playSound != null) { SH.playSound(S_Click, true); }
                  if(this.menfr.gotoAndStop) { this.menfr.gotoAndStop("killstreak"); }
                  return;
               }
               break;

            case "primary":
               if(this.menfr.scrollbar && this.menfr.scrollbar.MouseDown)
               {
                  this.menfr.scrollbar.MouseDown(this.menfr);
               }
               var _loc12_pSave:Object = (SD && SD.classSaves) ? SD.classSaves[SD.selClass] : null;
               _loc1_ = 0;
               _loc1_len = this.tempAr ? uint(this.tempAr.length) : 0;
               while(_loc1_ < _loc1_len)
               {
                  var _loc13_pItem:* = this.tempAr[_loc1_];
                  if(_loc13_pItem && _loc13_pItem.gun && _loc13_pItem.gun.id != this.tempStr)
                  {
                     if(this.ht(_loc13_pItem) && this.ht(this.menfr.gunMask))
                     {
                        if(_loc13_pItem.gotoAndStop) { _loc13_pItem.gotoAndStop(3); }
                        this.tempStr = String(_loc13_pItem.gun.id);
                        if(this.menfr.bt_gun && this.menfr.bt_gun.mc_gun)
                        {
                           this.menfr.bt_gun.mc_gun.setGun(_loc13_pItem.gun, "", this.menfr);
                        }
                        this.updateEquipButtonState(
                           this.tempStr,
                           _loc12_pSave ? String(_loc12_pSave.primary || "") : "",
                           Number(_loc13_pItem.gun.lvlReq),
                           Number(_loc13_pItem.gun.cost)
                        );
                     }
                  }
                  _loc1_++;
               }
               if(this.menfr.bt_back && this.ht(this.menfr.bt_back))
               {
                  if(SH && SH.playSound != null) { SH.playSound(S_Click, true); }
                  this.tempStr = "return";
                  if(this.menfr.gotoAndStop) { this.menfr.gotoAndStop("soldiers"); }
                  return;
               }
               if(this.menfr.bt_equip && this.ht(this.menfr.bt_equip))
               {
                  var _loc14_pEquipLbl:String = String(this.menfr.bt_equip.text);
                  if(_loc14_pEquipLbl == "Equip")
                  {
                     if(_loc12_pSave) { _loc12_pSave.primary = this.tempStr; }
                     this.onMenuLoadoutAction("equip_primary", this.tempStr);
                     this.tempStr = "return";
                     if(this.menfr.gotoAndStop) { this.menfr.gotoAndStop("soldiers"); }
                     if(SH && SH.playSound != null) { SH.playSound(S_Equip); }
                  }
                  else
                  {
                     var _loc15_pGunData:Object = (Stats_Guns && Stats_Guns.gunOb) ? Stats_Guns.gunOb[this.tempStr] : null;
                     if(_loc14_pEquipLbl.substring(0, 3) == "Buy" && _loc12_pSave && _loc15_pGunData && Number(_loc12_pSave.funds) >= Number(_loc15_pGunData.cost))
                     {
                        _loc12_pSave.funds = Number(_loc12_pSave.funds) - Number(_loc15_pGunData.cost);
                        if(SD && SD.unlocks) { SD.unlocks.push(this.tempStr); }
                        _loc12_pSave.primary = this.tempStr;
                        this.onMenuLoadoutAction("buy_primary", this.tempStr);
                        this.tempStr = "return";
                        if(this.menfr.gotoAndStop) { this.menfr.gotoAndStop("soldiers"); }
                        if(Stats_Guns && Stats_Guns.checkWeapMedal != null) { Stats_Guns.checkWeapMedal(); }
                        if(SH && SH.playSound != null) { SH.playSound(S_Equip); }
                     }
                     else
                     {
                        if(SH && SH.playSound != null) { SH.playSound(S_Error); }
                     }
                  }
                  return;
               }
               break;

            case "secondary":
               if(this.menfr.scrollbar && this.menfr.scrollbar.MouseDown)
               {
                  this.menfr.scrollbar.MouseDown(this.menfr);
               }
               var _loc16_sSave2:Object = (SD && SD.classSaves) ? SD.classSaves[SD.selClass] : null;
               _loc1_ = 0;
               _loc1_len = this.tempAr ? uint(this.tempAr.length) : 0;
               while(_loc1_ < _loc1_len)
               {
                  var _loc17_sItem:* = this.tempAr[_loc1_];
                  if(_loc17_sItem && _loc17_sItem.gun && _loc17_sItem.gun.id != this.tempStr)
                  {
                     if(this.ht(_loc17_sItem) && this.ht(this.menfr.gunMask))
                     {
                        if(_loc17_sItem.gotoAndStop) { _loc17_sItem.gotoAndStop(3); }
                        this.tempStr = String(_loc17_sItem.gun.id);
                        if(this.menfr.bt_gun && this.menfr.bt_gun.mc_gun)
                        {
                           this.menfr.bt_gun.mc_gun.setGun(_loc17_sItem.gun, "", this.menfr);
                        }
                        this.updateEquipButtonState(
                           this.tempStr,
                           _loc16_sSave2 ? String(_loc16_sSave2.secondary || "") : "",
                           Number(_loc17_sItem.gun.lvlReq),
                           Number(_loc17_sItem.gun.cost)
                        );
                     }
                  }
                  _loc1_++;
               }
               if(this.menfr.bt_back && this.ht(this.menfr.bt_back))
               {
                  if(SH && SH.playSound != null) { SH.playSound(S_Click, true); }
                  this.tempStr = "return";
                  if(this.menfr.gotoAndStop) { this.menfr.gotoAndStop("soldiers"); }
                  return;
               }
               if(this.menfr.bt_equip && this.ht(this.menfr.bt_equip))
               {
                  var _loc18_sEquipLbl:String = String(this.menfr.bt_equip.text);
                  if(_loc18_sEquipLbl == "Equip")
                  {
                     if(_loc16_sSave2) { _loc16_sSave2.secondary = this.tempStr; }
                     this.onMenuLoadoutAction("equip_secondary", this.tempStr);
                     this.tempStr = "return";
                     if(this.menfr.gotoAndStop) { this.menfr.gotoAndStop("soldiers"); }
                     if(SH && SH.playSound != null) { SH.playSound(S_Equip); }
                  }
                  else
                  {
                     var _loc19_sGunData:Object = (Stats_Guns && Stats_Guns.gunOb) ? Stats_Guns.gunOb[this.tempStr] : null;
                     if(_loc18_sEquipLbl.substring(0, 3) == "Buy" && _loc16_sSave2 && _loc19_sGunData && Number(_loc16_sSave2.funds) >= Number(_loc19_sGunData.cost))
                     {
                        _loc16_sSave2.funds = Number(_loc16_sSave2.funds) - Number(_loc19_sGunData.cost);
                        if(SD && SD.unlocks) { SD.unlocks.push(this.tempStr); }
                        _loc16_sSave2.secondary = this.tempStr;
                        this.onMenuLoadoutAction("buy_secondary", this.tempStr);
                        this.tempStr = "return";
                        if(this.menfr.gotoAndStop) { this.menfr.gotoAndStop("soldiers"); }
                        if(SH && SH.playSound != null) { SH.playSound(S_Equip); }
                     }
                     else
                     {
                        if(SH && SH.playSound != null) { SH.playSound(S_Error); }
                     }
                  }
                  return;
               }
               break;

            case "skill":
               if(this.menfr.scrollbar && this.menfr.scrollbar.MouseDown)
               {
                  this.menfr.scrollbar.MouseDown(this.menfr);
               }
               var _loc20_skSave2:Object = (SD && SD.classSaves) ? SD.classSaves[SD.selClass] : null;
               _loc1_ = 0;
               _loc1_len = this.tempAr ? uint(this.tempAr.length) : 0;
               while(_loc1_ < _loc1_len)
               {
                  var _loc21_skItem:* = this.tempAr[_loc1_];
                  if(_loc21_skItem && _loc21_skItem.skill && _loc21_skItem.skill.id != this.tempStr)
                  {
                     if(this.ht(_loc21_skItem) && this.ht(this.menfr.gunMask))
                     {
                        if(_loc21_skItem.gotoAndStop) { _loc21_skItem.gotoAndStop(3); }
                        this.tempStr = String(_loc21_skItem.skill.id);
                        if(this.menfr.bt_skillbox && this.menfr.bt_skillbox.mc_skill)
                        {
                           this.menfr.bt_skillbox.mc_skill.setSkill(_loc21_skItem.skill);
                           if(this.menfr.bt_skillbox.mc_skill.setText)
                           {
                              this.menfr.bt_skillbox.mc_skill.setText(this.menfr);
                           }
                        }
                        this.updateEquipButtonState(
                           this.tempStr,
                           _loc20_skSave2 ? String(_loc20_skSave2.skill || "") : "",
                           Number(_loc21_skItem.skill.lvlReq),
                           Number(_loc21_skItem.skill.cost)
                        );
                     }
                  }
                  _loc1_++;
               }
               if(this.menfr.bt_back && this.ht(this.menfr.bt_back))
               {
                  if(SH && SH.playSound != null) { SH.playSound(S_Click, true); }
                  this.tempStr = "return";
                  if(this.menfr.gotoAndStop) { this.menfr.gotoAndStop("soldiers"); }
                  return;
               }
               if(this.menfr.bt_equip && this.ht(this.menfr.bt_equip))
               {
                  var _loc22_skEquipLbl:String = String(this.menfr.bt_equip.text);
                  if(_loc22_skEquipLbl == "Equip")
                  {
                     if(_loc20_skSave2) { _loc20_skSave2.skill = this.tempStr; }
                     this.onMenuLoadoutAction("equip_skill", this.tempStr);
                     this.tempStr = "return";
                     if(this.menfr.gotoAndStop) { this.menfr.gotoAndStop("soldiers"); }
                     if(SH && SH.playSound != null) { SH.playSound(S_Equip); }
                  }
                  else
                  {
                     var _loc23_skData:Object = (Stats_Skills && Stats_Skills.skillOb) ? Stats_Skills.skillOb[this.tempStr] : null;
                     if(_loc22_skEquipLbl.substring(0, 3) == "Buy" && _loc20_skSave2 && _loc23_skData && Number(_loc20_skSave2.funds) >= Number(_loc23_skData.cost))
                     {
                        _loc20_skSave2.funds = Number(_loc20_skSave2.funds) - Number(_loc23_skData.cost);
                        if(SD && SD.unlocks) { SD.unlocks.push(this.tempStr); }
                        _loc20_skSave2.skill = this.tempStr;
                        this.onMenuLoadoutAction("buy_skill", this.tempStr);
                        this.tempStr = "return";

                        var _loc24_skClass:Array = (Stats_Skills && Stats_Skills.classAr && SD) ? Stats_Skills.classAr[SD.selClass] : null;
                        if(SD && SD.unlocks && _loc24_skClass && _loc24_skClass.length >= 5 && Stats_Achievements && Stats_Achievements.setAchievement != null)
                        {
                           if(
                              SD.unlocks.indexOf(_loc24_skClass[1].id) != -1 &&
                              SD.unlocks.indexOf(_loc24_skClass[2].id) != -1 &&
                              SD.unlocks.indexOf(_loc24_skClass[3].id) != -1 &&
                              SD.unlocks.indexOf(_loc24_skClass[4].id) != -1
                           )
                           {
                              Stats_Achievements.setAchievement("allskills");
                           }
                        }

                        if(this.menfr.gotoAndStop) { this.menfr.gotoAndStop("soldiers"); }
                        if(SH && SH.playSound != null) { SH.playSound(S_Equip); }
                     }
                     else
                     {
                        if(SH && SH.playSound != null) { SH.playSound(S_Error); }
                     }
                  }
                  return;
               }
               break;

            case "killstreak":
               if(this.menfr.scrollbar && this.menfr.scrollbar.MouseDown)
               {
                  this.menfr.scrollbar.MouseDown(this.menfr);
               }
               var _loc25_stSave2:Object = (SD && SD.classSaves) ? SD.classSaves[SD.selClass] : null;
               _loc1_ = 0;
               _loc1_len = this.tempAr ? uint(this.tempAr.length) : 0;
               while(_loc1_ < _loc1_len)
               {
                  var _loc26_stItem:* = this.tempAr[_loc1_];
                  if(_loc26_stItem && _loc26_stItem.streak && _loc26_stItem.streak.id != this.tempStr)
                  {
                     if(this.ht(_loc26_stItem) && this.ht(this.menfr.gunMask))
                     {
                        if(_loc26_stItem.gotoAndStop) { _loc26_stItem.gotoAndStop(3); }
                        this.tempStr = String(_loc26_stItem.streak.id);
                        if(this.menfr.bt_skillbox && this.menfr.bt_skillbox.mc_skill)
                        {
                           this.menfr.bt_skillbox.mc_skill.setStreak(_loc26_stItem.streak);
                           if(this.menfr.bt_skillbox.mc_skill.setText)
                           {
                              this.menfr.bt_skillbox.mc_skill.setText(this.menfr);
                           }
                        }
                        this.updateEquipButtonState(
                           this.tempStr,
                           _loc25_stSave2 ? String(_loc25_stSave2.streak || "") : "",
                           Number(_loc26_stItem.streak.lvlReq),
                           Number(_loc26_stItem.streak.cost)
                        );
                     }
                  }
                  _loc1_++;
               }
               if(this.menfr.bt_back && this.ht(this.menfr.bt_back))
               {
                  if(SH && SH.playSound != null) { SH.playSound(S_Click, true); }
                  this.tempStr = "return";
                  if(this.menfr.gotoAndStop) { this.menfr.gotoAndStop("soldiers"); }
                  return;
               }
               if(this.menfr.bt_equip && this.ht(this.menfr.bt_equip))
               {
                  var _loc27_stEquipLbl:String = String(this.menfr.bt_equip.text);
                  if(_loc27_stEquipLbl == "Equip")
                  {
                     if(_loc25_stSave2) { _loc25_stSave2.streak = this.tempStr; }
                     this.onMenuLoadoutAction("equip_streak", this.tempStr);
                     this.tempStr = "return";
                     if(this.menfr.gotoAndStop) { this.menfr.gotoAndStop("soldiers"); }
                     if(SH && SH.playSound != null) { SH.playSound(S_Equip); }
                  }
                  else
                  {
                     var _loc28_stData:Object = (Stats_Streaks && Stats_Streaks.streakOb) ? Stats_Streaks.streakOb[this.tempStr] : null;
                     if(_loc27_stEquipLbl.substring(0, 3) == "Buy" && _loc25_stSave2 && _loc28_stData && Number(_loc25_stSave2.funds) >= Number(_loc28_stData.cost))
                     {
                        _loc25_stSave2.funds = Number(_loc25_stSave2.funds) - Number(_loc28_stData.cost);
                        if(SD && SD.unlocks) { SD.unlocks.push(this.tempStr); }
                        _loc25_stSave2.streak = this.tempStr;
                        this.onMenuLoadoutAction("buy_streak", this.tempStr);
                        this.tempStr = "return";

                        var _loc29_stClass:Array = (Stats_Streaks && Stats_Streaks.classAr && SD) ? Stats_Streaks.classAr[SD.selClass] : null;
                        if(SD && SD.unlocks && _loc29_stClass && _loc29_stClass.length >= 5 && Stats_Achievements && Stats_Achievements.setAchievement != null)
                        {
                           if(
                              SD.unlocks.indexOf(_loc29_stClass[1].id) != -1 &&
                              SD.unlocks.indexOf(_loc29_stClass[2].id) != -1 &&
                              SD.unlocks.indexOf(_loc29_stClass[3].id) != -1 &&
                              SD.unlocks.indexOf(_loc29_stClass[4].id) != -1
                           )
                           {
                              Stats_Achievements.setAchievement("allstreaks");
                           }
                        }

                        if(this.menfr.gotoAndStop) { this.menfr.gotoAndStop("soldiers"); }
                        if(SH && SH.playSound != null) { SH.playSound(S_Equip); }
                     }
                     else
                     {
                        if(SH && SH.playSound != null) { SH.playSound(S_Error); }
                     }
                  }
                  return;
               }
               break;

            case "options":
               _loc1_ = 0;
               _loc1_len = this.tempAr ? uint(this.tempAr.length) : 0;
               while(_loc1_ < _loc1_len)
               {
                  var _loc30_ctrl:* = this.tempAr[_loc1_];
                  if(_loc30_ctrl && _loc30_ctrl.hitTestPoint && _loc30_ctrl.hitTestPoint(mouseX, mouseY, false) && SD)
                  {
                     var _loc31_cName:String = String(_loc30_ctrl.name || "");
                     if(_loc31_cName.charAt(0) == "r")
                     {
                        _loc30_ctrl.selected = true;
                     }
                     else
                     {
                        _loc30_ctrl.enabled = false;
                        _loc30_ctrl.selected = !_loc30_ctrl.selected;
                     }

                     switch(_loc31_cName)
                     {
                        case "rd_qualL":
                           SD.graphQual = 0;
                           if(Main.STAGE) { Main.STAGE.quality = "low"; }
                           break;
                        case "rd_qualM":
                           SD.graphQual = 1;
                           if(Main.STAGE) { Main.STAGE.quality = "medium"; }
                           break;
                        case "rd_qualH":
                           SD.graphQual = 2;
                           if(Main.STAGE) { Main.STAGE.quality = "high"; }
                           break;
                        case "rd_partL":
                           SD.graphPart = 0;
                           break;
                        case "rd_partM":
                           SD.graphPart = 1;
                           break;
                        case "rd_partH":
                           SD.graphPart = 2;
                           break;
                        case "cb_light":
                           if(this.menfr.cb_light) { SD.graphLights = this.menfr.cb_light.selected; }
                           break;
                        case "cb_music":
                           if(this.menfr.cb_music) { SD.music = this.menfr.cb_music.selected; }
                           break;
                        case "cb_sound":
                           if(this.menfr.cb_sound) { SD.sound = this.menfr.cb_sound.selected; }
                           break;
                        case "cb_voices":
                           if(this.menfr.cb_voices) { SD.voices = this.menfr.cb_voices.selected; }
                           break;
                        case "cb_shake":
                           if(this.menfr.cb_shake) { SD.screenShake = this.menfr.cb_shake.selected; }
                           break;
                        case "cb_bloody":
                           if(this.menfr.cb_bloody) { SD.screenBlood = this.menfr.cb_bloody.selected; }
                           break;
                        case "rd_bloodL":
                           SD.blood = 0;
                           break;
                        case "rd_bloodM":
                           SD.blood = 1;
                           break;
                        case "rd_bloodH":
                           SD.blood = 2;
                           break;
                     }
                  }
                  _loc1_++;
               }
               break;
         }

         this.onMenuMouseDown();
      }

      public function selectMission(param1:*) : void
      {
         if(!this.menfr)
         {
            return;
         }

         var _loc1_bar:* = this.menfr["bar" + param1];
         if(_loc1_bar && _loc1_bar.gotoAndStop)
         {
            _loc1_bar.gotoAndStop(3);
         }

         if(Stats_Campaign && Stats_Campaign.setMatch != null)
         {
            Stats_Campaign.setMatch(uint(param1));
         }

         var _loc2_mapInfo:Object = (Stats_Maps && Stats_Maps.getMap != null && MatchSettings) ? Stats_Maps.getMap(MatchSettings.caMap) : null;
         var _loc3_modeInfo:Object = (Stats_Misc && Stats_Misc.getGameMode != null && MatchSettings) ? Stats_Misc.getGameMode(MatchSettings.caMode) : null;

         if(this.menfr.mc_map && this.menfr.mc_map.gotoAndStop && MatchSettings)
         {
            this.menfr.mc_map.gotoAndStop(MatchSettings.caMap);
         }
         if(this.menfr.txt_desc && MatchSettings)
         {
            this.menfr.txt_desc.text = String(MatchSettings.caDesc || "");
         }
         if(this.menfr.txt_name && _loc2_mapInfo)
         {
            this.menfr.txt_name.text = String(_loc2_mapInfo.name || "");
         }
         if(this.menfr.txt_mapdesc && _loc2_mapInfo)
         {
            this.menfr.txt_mapdesc.text = String(_loc2_mapInfo.desc || "");
         }
         if(this.menfr.txt_mode && _loc3_modeInfo)
         {
            this.menfr.txt_mode.text = String(_loc3_modeInfo.name || "");
         }
         if(this.menfr.txt_scoretype && _loc3_modeInfo)
         {
            this.menfr.txt_scoretype.text = String(_loc3_modeInfo.scoretype || "");
         }
         if(this.menfr.txt_score && MatchSettings)
         {
            this.menfr.txt_score.text = String(MatchSettings.caScore);
         }
         if(this.menfr.txt_special && MatchSettings)
         {
            this.menfr.txt_special.text = !MatchSettings.caSpecial ? "None" : String(MatchSettings.caSpecial);
         }
         if(this.menfr.txt_diff && MatchSettings && Stats_Classes && Stats_Classes.getDiffName != null)
         {
            this.menfr.txt_diff.text = String(Stats_Classes.getDiffName(uint(MatchSettings.caDiff)));
         }
         if(this.menfr.txt_recc && MatchSettings && Stats_Classes && Stats_Classes.getReccLevel != null)
         {
            this.menfr.txt_recc.text = "Recommended Level: " + Stats_Classes.getReccLevel(int(MatchSettings.caDiff));
         }
         if(this.menfr.mc_map)
         {
            if(this.menfr.mc_map.bt_prev) { this.menfr.mc_map.bt_prev.visible = false; }
            if(this.menfr.mc_map.bt_next) { this.menfr.mc_map.bt_next.visible = false; }
         }
      }

      public function ht(param1:*) : Boolean
      {
         return Boolean(param1) && Boolean(param1.visible) && Boolean(param1.hitTestPoint(mouseX, mouseY, false));
      }

      public function MouseUp() : void
      {
         if(!this.menfr)
         {
            return;
         }

         var _loc1_:uint = 0;
         var _loc1_len:uint = 0;

         switch(this.curLabel)
         {
            case "primary":
            case "secondary":
            case "skill":
            case "killstreak":
               if(this.menfr.scrollbar && this.menfr.scrollbar.MouseUp)
               {
                  this.menfr.scrollbar.MouseUp();
               }
               break;

            case "options":
               _loc1_ = 0;
               _loc1_len = this.tempAr ? uint(this.tempAr.length) : 0;
               while(_loc1_ < _loc1_len)
               {
                  if(this.tempAr[_loc1_])
                  {
                     this.tempAr[_loc1_].enabled = true;
                  }
                  _loc1_++;
               }
               break;
         }
      }

      public function MouseWheel(param1:MouseEvent) : void
      {
         if(!this.menfr)
         {
            return;
         }

         switch(this.curLabel)
         {
            case "primary":
            case "secondary":
            case "skill":
            case "killstreak":
               if(this.menfr.scrollbar)
               {
                  if(this.menfr.scrollbar.MouseUp) { this.menfr.scrollbar.MouseUp(); }
                  if(this.menfr.scrollbar.MouseWheel) { this.menfr.scrollbar.MouseWheel(param1); }
               }
               break;
         }
      }

      public function KeyDown(param1:KeyboardEvent) : void
      {
         if(Main.DEBUGMODE && param1 && param1.keyCode == 32 && SD)
         {
            if(SH && SH.playSound != null) { SH.playSound(S_rocketExplode); }
            if(SD.eraseGame != null) { SD.eraseGame(); }
            if(SD.Init != null) { SD.Init(); }
            if(this.menfr && this.menfr.txt_name)
            {
               this.menfr.txt_name.text = "Player";
            }
         }
      }

      public function KeyUp(param1:KeyboardEvent) : void
      {
      }

      public function flashActivate() : void
      {
      }

      public function flashDeactivate() : void
      {
      }

      private function destroy() : void
      {
      }
   }
}