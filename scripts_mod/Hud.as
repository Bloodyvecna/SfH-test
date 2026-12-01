package
{
   import fl.controls.CheckBox;
   import fl.controls.RadioButton;
   import flash.display.MovieClip;
   import flash.text.TextField;
   import flash.text.TextFormat;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol1541")]
   public class Hud extends MovieClip
   {
      public var cc1:MovieClip;
      public var rd_qualM:RadioButton;
      public var cc2:MovieClip;
      public var txt_changeclass:TextField;
      public var txt_respawn:TextField;
      public var txt_flags:TextField;
      public var icon:MovieClip;
      public var logo1:MovieClip;
      public var cb_voices:CheckBox;
      public var rd_bloodH:RadioButton;
      public var rd_qualL:RadioButton;
      public var debug:MovieClip;
      public var cc3:MovieClip;
      public var txt_nextsong:TextField;
      public var txt_streakready:TextField;
      public var txt_classname:TextField;
      public var logo2:MovieClip;
      public var cc4:MovieClip;
      public var mc_streak:MovieClip;
      public var bulletCont:MovieClip;
      public var rd_partM:RadioButton;
      public var txt_ammo:TextField;
      public var cb_sound:CheckBox;
      public var txt_quit:TextField;
      public var rd_partL:RadioButton;
      public var flag1:MovieClip;
      public var rd_qualH:RadioButton;
      public var flag2:MovieClip;
      public var txt_feed:TextField;
      public var bloodyscreen:MovieClip;
      public var flag3:MovieClip;
      public var nextgun:MovieClip;
      public var txt_win:TextField;
      public var expholder:MovieClip;
      public var rd_partH:RadioButton;
      public var mc_streakarrow:DownArrow;
      public var cb_light:CheckBox;
      public var mc_speak:MovieClip;
      public var mc_skill:MovieClip;
      public var txt_curgun:TextField;
      public var curgun:MovieClip;
      public var txt_hp:TextField;
      public var cb_music:CheckBox;
      public var scorebar:MovieClip;
      public var txt_level:TextField;
      public var barCont:MovieClip;
      public var txt_streaknum:TextField;
      public var rd_bloodL:RadioButton;
      public var txt_resume:TextField;
      public var cb_bloody:CheckBox;
      public var txt_song:TextField;
      public var rd_bloodM:RadioButton;
      public var cb_shake:CheckBox;
      
      private var game:Game;
      private var classChange:Boolean;
      private var pauseButs:Array;
      public var won:Boolean;
      public var msgForce:Boolean;
      public var msgTimer:uint;
      public var respawnTimer:uint;
      private var feeds:Array;
      private var txtFmt:TextFormat;
      private var curSong:*;
      
      public function Hud(param1:Game)
      {
         super();
         addFrameScript(14, this.frame15, 73, this.frame74, 103, this.frame104, 104, this.frame105, 254, this.frame255);
         this.game = param1;
         var _loc2_:uint = 1;
         while (_loc2_ <= 4)
         {
            var _loc3_cc:MovieClip = this["cc" + _loc2_];
            if (_loc3_cc)
            {
               _loc3_cc.gotoAndStop(Stats_Classes.getClass(_loc2_).icon);
            }
            _loc2_++;
         }
         gotoAndPlay("start");
         this.reset();
         this.scorebar.modetxt.text = Stats_Misc.getGameMode(MatchSettings.useMode).name;
         this.feeds = [];
         this.txtFmt = new TextFormat();
         this.processFeed();
         if (MatchSettings.useMode != "dom")
         {
            if (MatchSettings.useMode != "ctf")
            {
               this.flag1.visible = false;
               this.flag2.visible = false;
               this.flag3.visible = false;
            }
            else
            {
               this.flag2.visible = false;
               if (this.game.arena && this.game.arena.flag1)
               {
                  this.flag1.gotoAndStop(this.game.arena.flag1.team * 5);
               }
               if (this.game.arena && this.game.arena.flag2)
               {
                  this.flag3.gotoAndStop(this.game.arena.flag2.team * 5);
               }
               this.flag1.txt_letter.text = "";
               this.flag3.txt_letter.text = "";
            }
         }
         else
         {
            this.flag1.txt_letter.text = "A";
            this.flag2.txt_letter.text = "B";
            this.flag3.txt_letter.text = "C";
         }
         this.txt_flags.text = "";
         if (MatchSettings.isCampaign || SH.songList.length == 0)
         {
            this.txt_song.visible = false;
            this.txt_nextsong.visible = false;
         }
         else
         {
            this.curSong = UT.randEl(SH.songList);
            SH.playMusic(this.curSong);
            this.txt_song.alpha = 0.5;
            this.txt_nextsong.alpha = 0.5;
            this.txt_song.text = "Song: " + SH.songNames[SH.songList.indexOf(this.curSong)];
         }
         if (MatchSettings.isCampaign && Boolean(MatchSettings.useSong))
         {
            SH.playMusic(MatchSettings.useSong);
         }
         this.mc_streakarrow.visible = false;
      }
      
      public function reset() : void
      {
         this.txt_respawn.text = "";
         this.setClassChange();
      }
      
      public function setClassChange(param1:Boolean = false) : void
      {
         this.classChange = param1;
         this.txt_changeclass.visible = this.classChange;
         var _loc2_:uint = 1;
         while (_loc2_ <= 4)
         {
            var _loc3_cc:MovieClip = this["cc" + _loc2_];
            if (_loc3_cc)
            {
               _loc3_cc.visible = this.classChange;
            }
            _loc2_++;
         }
      }
      
      public function setGuns(param1:Stats_Guns, param2:Stats_Guns) : void
      {
         this.txt_curgun.text = param1.name;
         this.curgun.gotoAndStop(param1.sprite);
         this.nextgun.gotoAndStop(param2.sprite);
      }
      
      public function addExp(param1:uint = 0) : void
      {
         if (!this.game.player)
         {
            return;
         }
         var _loc2_save:* = SD.classSaves[this.game.player.unitInfo.num];
         if (!_loc2_save)
         {
            return;
         }
         var _loc3_:uint = 0;
         _loc2_save.funds += param1;
         if (_loc2_save.level != 50)
         {
            _loc2_save.exp += param1;
            this.expholder.bar_exp.width = _loc2_save.exp / Stats_Classes.getNextExp(_loc2_save.level) * 420;
            this.expholder.txt_exp.text = "Exp " + _loc2_save.exp + " / " + Stats_Classes.getNextExp(_loc2_save.level);
            if (_loc2_save.exp >= Stats_Classes.getNextExp(_loc2_save.level))
            {
               _loc2_save.exp = 0;
               _loc2_save.level = _loc2_save.level + 1;
               SH.playSound(S_Powerup, true);
               SH.playSound(S_rocketExplode);
               if (this.game.arena && this.game.arena.setShake)
               {
                  this.game.arena.setShake(10, 10);
               }
               _loc3_ = 0;
               while (_loc3_ < 20)
               {
                  this.game.createParticle(this.game.player.x + UT.rand(-10, 10), this.game.player.y + UT.rand(-40, 0), "spark", 20, {
                     "xSpd": UT.rand(-5, 5),
                     "ySpd": UT.rand(-8, -3)
                  }, "ember");
                  _loc3_++;
               }
               this.game.createEffect(this.game.player.x, this.game.player.y - 100, "levelup", "idle", true);
               this.game.createParticle(this.game.player.x, this.game.player.y - 60, "slowText", 0, null, "bigText", "levelup");
               this.addCustomFeed(this.game.player, "levelup");
               this.txt_level.text = "lvl: " + _loc2_save.level;
               if (this.game.player.txt_level)
               {
                  this.game.player.txt_level.text = _loc2_save.level;
               }
               this.game.hud.setRespawnText("Level up!" + Stats_Classes.getLevelUnlock(_loc2_save.level, this.game.player.unitInfo.num), 16776960);
               this.addExp(0);
            }
            return;
         }
         this.expholder.bar_exp.width = 420;
         this.expholder.txt_exp.text = "Level Maxed";
         Stats_Achievements.setAchievement("level50");
      }
      
      public function setAmmoImage(param1:uint, param2:uint, param3:String, param4:uint = 0) : void
      {
         var _loc5_:Number = NaN;
         var _loc6_:uint = 0;
         this.bulletCont.graphics.clear();
         var _loc7_:uint = 0;
         switch (param3)
         {
            case "pistol":
               _loc7_ = 0;
               break;
            case "magnum":
               _loc7_ = 1;
               break;
            case "arifle":
               _loc7_ = 2;
               break;
            case "sniper":
               _loc7_ = 3;
               break;
            case "shotgun":
               _loc7_ = 4;
               break;
            case "rocket":
               _loc7_ = 5;
               break;
            case "machine":
               _loc7_ = 6;
               break;
            default:
               _loc7_ = 7;
         }
         switch (_loc7_)
         {
            case 0:
               _loc6_ = 0;
               while (_loc6_ < param2)
               {
                  this.drawBox(_loc6_, 2, 2, 6, param1 > _loc6_);
                  _loc6_++;
               }
               break;
            case 1:
               _loc6_ = 0;
               while (_loc6_ < param2)
               {
                  this.drawBox(_loc6_, 3, 3, 7, param1 > _loc6_);
                  _loc6_++;
               }
               break;
            case 2:
               _loc6_ = 0;
               while (_loc6_ < param2)
               {
                  this.drawBox(_loc6_, 2, 2, 10, param1 > _loc6_);
                  _loc6_++;
               }
               break;
            case 3:
               _loc6_ = 0;
               while (_loc6_ < param2)
               {
                  this.drawBox(_loc6_, 3, 20, 5, param1 > _loc6_);
                  _loc6_++;
               }
               break;
            case 4:
               _loc6_ = 0;
               while (_loc6_ < param2)
               {
                  this.drawBox(_loc6_, 2, 5, 8, param1 > _loc6_);
                  _loc6_++;
               }
               break;
            case 5:
               _loc6_ = 0;
               while (_loc6_ < param2)
               {
                  this.drawBox(_loc6_, 3, 7, 12, param1 > _loc6_);
                  _loc6_++;
               }
               break;
            case 6:
               _loc5_ = param1 - param2 / 2;
               if (_loc5_ < 0)
               {
                  _loc5_ = 0;
               }
               param1 = (param1 - _loc5_);
               _loc6_ = 0;
               while (_loc6_ < param2 / 2)
               {
                  this.drawBox(_loc6_, 2, 2, 5, param1 > _loc6_);
                  _loc6_++;
               }
               _loc6_ = 0;
               while (_loc6_ < param2 / 2)
               {
                  this.drawBox(_loc6_, 2, 2, 5, _loc5_ > _loc6_, 7);
                  _loc6_++;
               }
               break;
         }
         this.txt_ammo.text = "" + param4;
      }
      
      public function drawBox(param1:Number, param2:Number, param3:Number, param4:Number, param5:Boolean, param6:Number = 0) : void
      {
         var _loc7_:Number = param1 * (param2 + param3);
         this.bulletCont.graphics.lineStyle(0.5, 16777215, !param5 ? 0.4 : 1);
         this.bulletCont.graphics.beginFill(16777215, !param5 ? 0.2 : 1);
         this.bulletCont.graphics.moveTo(_loc7_, param6);
         this.bulletCont.graphics.lineTo(_loc7_ + param3, param6);
         this.bulletCont.graphics.lineTo(_loc7_ + param3, param6 + param4);
         this.bulletCont.graphics.lineTo(_loc7_, param6 + param4);
         this.bulletCont.graphics.lineTo(_loc7_, param6);
         this.bulletCont.graphics.endFill();
      }
      
      private function setupPauseComponents() : void
      {
         this.rd_qualL.enabled = true;
         this.rd_qualL.groupName = "qualGroup";
         this.rd_qualL.label = "";
         this.rd_qualL.labelPlacement = "left";
         this.rd_qualL.selected = false;
         this.rd_qualL.value = "";
         this.rd_qualL.visible = true;
         
         this.rd_qualM.enabled = true;
         this.rd_qualM.groupName = "qualGroup";
         this.rd_qualM.label = "";
         this.rd_qualM.labelPlacement = "left";
         this.rd_qualM.selected = false;
         this.rd_qualM.value = "";
         this.rd_qualM.visible = true;
         
         this.rd_qualH.enabled = true;
         this.rd_qualH.groupName = "qualGroup";
         this.rd_qualH.label = "";
         this.rd_qualH.labelPlacement = "left";
         this.rd_qualH.selected = false;
         this.rd_qualH.value = "";
         this.rd_qualH.visible = true;
         
         this.rd_partL.enabled = true;
         this.rd_partL.groupName = "partGroup";
         this.rd_partL.label = "";
         this.rd_partL.labelPlacement = "left";
         this.rd_partL.selected = false;
         this.rd_partL.value = "";
         this.rd_partL.visible = true;
         
         this.rd_partM.enabled = true;
         this.rd_partM.groupName = "partGroup";
         this.rd_partM.label = "";
         this.rd_partM.labelPlacement = "left";
         this.rd_partM.selected = false;
         this.rd_partM.value = "";
         this.rd_partM.visible = true;
         
         this.rd_partH.enabled = true;
         this.rd_partH.groupName = "partGroup";
         this.rd_partH.label = "";
         this.rd_partH.labelPlacement = "left";
         this.rd_partH.selected = false;
         this.rd_partH.value = "";
         this.rd_partH.visible = true;
         
         this.rd_bloodL.enabled = true;
         this.rd_bloodL.groupName = "partBlood";
         this.rd_bloodL.label = "";
         this.rd_bloodL.labelPlacement = "left";
         this.rd_bloodL.selected = false;
         this.rd_bloodL.value = "";
         this.rd_bloodL.visible = true;
         
         this.rd_bloodM.enabled = true;
         this.rd_bloodM.groupName = "partBlood";
         this.rd_bloodM.label = "";
         this.rd_bloodM.labelPlacement = "left";
         this.rd_bloodM.selected = false;
         this.rd_bloodM.value = "";
         this.rd_bloodM.visible = true;
         
         this.rd_bloodH.enabled = true;
         this.rd_bloodH.groupName = "partBlood";
         this.rd_bloodH.label = "";
         this.rd_bloodH.labelPlacement = "left";
         this.rd_bloodH.selected = false;
         this.rd_bloodH.value = "";
         this.rd_bloodH.visible = true;
         
         this.cb_light.enabled = true;
         this.cb_light.label = "";
         this.cb_light.labelPlacement = "left";
         this.cb_light.selected = false;
         this.cb_light.visible = true;
         
         this.cb_music.enabled = true;
         this.cb_music.label = "";
         this.cb_music.labelPlacement = "left";
         this.cb_music.selected = false;
         this.cb_music.visible = true;
         
         this.cb_sound.enabled = true;
         this.cb_sound.label = "";
         this.cb_sound.labelPlacement = "left";
         this.cb_sound.selected = false;
         this.cb_sound.visible = true;
         
         this.cb_voices.enabled = true;
         this.cb_voices.label = "";
         this.cb_voices.labelPlacement = "left";
         this.cb_voices.selected = false;
         this.cb_voices.visible = true;
         
         this.cb_shake.enabled = true;
         this.cb_shake.label = "";
         this.cb_shake.labelPlacement = "left";
         this.cb_shake.selected = false;
         this.cb_shake.visible = true;
         
         this.cb_bloody.enabled = true;
         this.cb_bloody.label = "";
         this.cb_bloody.labelPlacement = "left";
         this.cb_bloody.selected = false;
         this.cb_bloody.visible = true;
      }
      
      public function InitPause() : void
      {
         this.pauseButs = [this.rd_qualL, this.rd_qualM, this.rd_qualH, this.rd_partL, this.rd_partM, this.rd_partH, this.cb_light, this.cb_music, this.cb_sound, this.cb_voices, this.cb_shake, this.cb_bloody, this.rd_bloodL, this.rd_bloodM, this.rd_bloodH];
         if (SD.graphQual == 0)
         {
            this.rd_qualL.selected = true;
         }
         if (SD.graphQual == 1)
         {
            this.rd_qualM.selected = true;
         }
         if (SD.graphQual == 2)
         {
            this.rd_qualH.selected = true;
         }
         if (SD.graphPart == 0)
         {
            this.rd_partL.selected = true;
         }
         if (SD.graphPart == 1)
         {
            this.rd_partM.selected = true;
         }
         if (SD.graphPart == 2)
         {
            this.rd_partH.selected = true;
         }
         this.cb_light.selected = SD.graphLights;
         this.cb_music.selected = SD.music;
         this.cb_sound.selected = SD.sound;
         this.cb_voices.selected = SD.voices;
         this.cb_shake.selected = SD.screenShake;
         this.cb_bloody.selected = SD.screenBlood;
         if (SD.blood == 0)
         {
            this.rd_bloodL.selected = true;
         }
         if (SD.blood == 1)
         {
            this.rd_bloodM.selected = true;
         }
         if (SD.blood == 2)
         {
            this.rd_bloodH.selected = true;
         }
         this.game.matchSettings.showScores(this.barCont);
      }
      
      public function InitEnd() : void
      {
         this.txt_respawn.text = "";
         this.txt_win.text = !this.won ? "Defeat" : "Victory";
         this.txt_win.textColor = !this.won ? 16764057 : 13434879;
         this.game.matchSettings.showScores(this.barCont);
         if (MatchSettings.isCampaign && this.won)
         {
            if (MatchSettings.caType == 0 && MatchSettings.caStage == SD.curCampaign && MatchSettings.caStage < 15)
            {
               var _loc1_ca:Number = Number(SD.curCampaign) + 1;
               SD.curCampaign = _loc1_ca;
            }
            if (MatchSettings.caType == 1 && MatchSettings.caStage == SD.curChallenge && MatchSettings.caStage < 15)
            {
               var _loc2_ch:Number = Number(SD.curChallenge) + 1;
               SD.curChallenge = _loc2_ch;
            }
         }
         SD.saveGame();
      }
      
      public function EnterFrame() : void
      {
         var _loc1_i:uint = 0;
         var _loc2_n:uint = 0;
         if (this.curSong)
         {
            this.txt_nextsong.alpha = !this.txt_nextsong.hitTestPoint(mouseX, mouseY, false) ? 0.5 : 1;
         }
         if (!this.game.paused)
         {
            if (this.classChange)
            {
               _loc1_i = 1;
               while (_loc1_i <= 4)
               {
                  if (_loc1_i != SD.selClass)
                  {
                     var _loc3_cc:MovieClip = this["cc" + _loc1_i];
                     if (_loc3_cc)
                     {
                        if (!_loc3_cc.hitTestPoint(this.game.mouseX, this.game.mouseY, false))
                        {
                           _loc3_cc.alpha = 0.3;
                        }
                        else
                        {
                           _loc3_cc.alpha = 0.6;
                        }
                     }
                  }
                  else
                  {
                     var _loc4_cc:MovieClip = this["cc" + _loc1_i];
                     if (_loc4_cc)
                     {
                        _loc4_cc.alpha = 1;
                     }
                  }
                  _loc1_i++;
               }
            }
            if (this.msgTimer == 1)
            {
               this.mc_speak.gotoAndPlay("close");
               this.msgForce = false;
            }
            if (this.msgTimer)
            {
               --this.msgTimer;
            }
            if (this.respawnTimer == 1)
            {
               this.txt_respawn.text = "";
            }
            if (this.respawnTimer)
            {
               --this.respawnTimer;
            }
            if (this.feeds)
            {
               var _loc5_removed:Boolean = false;
               var _loc6_idx:int = this.feeds.length - 1;
               while (_loc6_idx >= 0)
               {
                  --this.feeds[_loc6_idx].timer;
                  if (this.feeds[_loc6_idx].timer <= 0)
                  {
                     this.feeds.splice(_loc6_idx, 1);
                     _loc5_removed = true;
                  }
                  _loc6_idx--;
               }
               if (_loc5_removed)
               {
                  this.processFeed();
               }
            }
            if (MatchSettings.useMode == "dom" && this.game.arena && this.game.arena.holdpoints)
            {
               _loc2_n = 0;
               _loc1_i = 0;
               while (_loc1_i < this.game.arena.holdpoints.length)
               {
                  var _loc7_hp:* = this.game.arena.holdpoints[_loc1_i];
                  if (_loc7_hp.curTeam == 1)
                  {
                     _loc2_n++;
                  }
                  var _loc8_flag:MovieClip = this["flag" + (_loc1_i + 1)];
                  if (_loc8_flag)
                  {
                     _loc8_flag.gotoAndStop(_loc7_hp.curTeam + 1);
                  }
                  _loc1_i++;
               }
               this.txt_flags.text = _loc2_n + " point" + (_loc2_n == 1 ? "" : "s") + " per 3 sec";
            }
            else if (MatchSettings.useMode == "ctf" && this.game.arena)
            {
               this.txt_flags.text = "";
               var _loc9_f1:* = this.game.arena.flag1;
               if (_loc9_f1)
               {
                  if (!_loc9_f1.unitCaptured)
                  {
                     this.flag1.gotoAndStop(_loc9_f1.team * 5);
                     this.flag1.txt_letter.text = "";
                  }
                  else
                  {
                     this.flag1.gotoAndStop(_loc9_f1.team * 5 + 1);
                     this.flag1.txt_letter.text = _loc9_f1.team != 1 ? "!" : "?";
                     if (_loc9_f1.team == 1)
                     {
                        this.txt_flags.text = "Your flag is taken!";
                     }
                  }
               }
               var _loc10_f2:* = this.game.arena.flag2;
               if (_loc10_f2)
               {
                  if (!_loc10_f2.unitCaptured)
                  {
                     this.flag3.gotoAndStop(_loc10_f2.team * 5);
                     this.flag3.txt_letter.text = "";
                  }
                  else
                  {
                     this.flag3.gotoAndStop(_loc10_f2.team * 5 + 1);
                     this.flag3.txt_letter.text = _loc10_f2.team != 1 ? "!" : "?";
                     if (_loc10_f2.team == 1)
                     {
                        this.txt_flags.text = "Your flag is taken!";
                     }
                  }
               }
            }
            return;
         }
         this.txt_resume.alpha = !this.txt_resume.hitTestPoint(mouseX, mouseY, false) ? 0.5 : 1;
         this.txt_quit.alpha = !this.txt_quit.hitTestPoint(mouseX, mouseY, false) ? 0.5 : 1;
         SD.setLogos(this.logo1, this.logo2);
      }
      
      public function EndGame() : void
      {
         this.game.destroy();
      }
      
      public function MouseUp() : void
      {
         if (this.game.paused)
         {
            var _loc1_i:uint = 0;
            if (this.pauseButs)
            {
               while (_loc1_i < this.pauseButs.length)
               {
                  this.pauseButs[_loc1_i].enabled = true;
                  _loc1_i++;
               }
            }
            return;
         }
      }
      
      public function MouseDown() : void
      {
         var _loc1_i:uint = 0;
         if (!this.game.paused)
         {
            if (this.classChange)
            {
               _loc1_i = 1;
               while (_loc1_i <= 4)
               {
                  var _loc2_cc:MovieClip = this["cc" + _loc1_i];
                  if (_loc2_cc && _loc2_cc.hitTestPoint(this.game.mouseX, this.game.mouseY, false))
                  {
                     SD.selClass = _loc1_i;
                  }
                  _loc1_i++;
               }
            }
            if (Boolean(this.curSong) && this.txt_nextsong.hitTestPoint(mouseX, mouseY, false))
            {
               this.curSong = UT.getNextEl(this.curSong, true, SH.songList);
               SH.playMusic(this.curSong);
               this.txt_song.text = "Song: " + SH.songNames[SH.songList.indexOf(this.curSong)];
            }
            return;
         }
         if (this.pauseButs)
         {
            _loc1_i = 0;
            while (_loc1_i < this.pauseButs.length)
            {
               var _loc3_btn:* = this.pauseButs[_loc1_i];
               if (_loc3_btn.hitTestPoint(mouseX, mouseY, false))
               {
                  if (_loc3_btn.name.charAt(0) != "r")
                  {
                     _loc3_btn.enabled = false;
                     _loc3_btn.selected = !_loc3_btn.selected;
                  }
                  else
                  {
                     _loc3_btn.selected = true;
                  }
                  switch (_loc3_btn.name)
                  {
                     case "rd_qualL":
                        SD.graphQual = 0;
                        Main.STAGE.quality = "low";
                        break;
                     case "rd_qualM":
                        SD.graphQual = 1;
                        Main.STAGE.quality = "medium";
                        break;
                     case "rd_qualH":
                        SD.graphQual = 2;
                        Main.STAGE.quality = "high";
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
                        SD.graphLights = this.cb_light.selected;
                        if (this.game.arena && this.game.arena.toggleLights)
                        {
                           this.game.arena.toggleLights();
                        }
                        break;
                     case "cb_music":
                        SD.music = this.cb_music.selected;
                        break;
                     case "cb_sound":
                        SD.sound = this.cb_sound.selected;
                        break;
                     case "cb_voices":
                        SD.voices = this.cb_voices.selected;
                        break;
                     case "cb_shake":
                        SD.screenShake = this.cb_shake.selected;
                        break;
                     case "cb_bloody":
                        SD.screenBlood = this.cb_bloody.selected;
                        this.bloodyscreen.gotoAndStop(!SD.screenBlood ? 2 : 1);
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
               _loc1_i++;
            }
         }
         if (!this.txt_resume.hitTestPoint(this.game.mouseX, this.game.mouseY, false))
         {
            if (this.txt_quit.hitTestPoint(this.game.mouseX, this.game.mouseY, false))
            {
               if (this.txt_quit.text == "Quit")
               {
                  this.txt_resume.text = "Confirm Quit";
                  this.txt_quit.text = "Cancel";
               }
               else if (this.txt_quit.text == "Cancel")
               {
                  this.txt_resume.text = "Resume";
                  this.txt_quit.text = "Quit";
               }
            }
         }
         else if (this.txt_resume.text != "Resume")
         {
            if (this.txt_resume.text == "Confirm Quit")
            {
               this.game.destroy();
            }
         }
         else
         {
            this.game.togglePause();
         }
         SD.pressLogos(this, this.logo1, this.logo2);
      }
      
      public function setScoreBar(param1:int, param2:int, param3:int, param4:int) : void
      {
         this.scorebar.scorebar1.barfade.gotoAndStop(param1 + (param1 != 0 ? 2 : 1));
         this.scorebar.scorebar1.bar.gotoAndStop(param1 + (param1 != 0 ? 2 : 1));
         this.scorebar.scorebar2.barfade.gotoAndStop(param3 + 2);
         this.scorebar.scorebar2.bar.gotoAndStop(param3 + 2);
         this.scorebar.scorebar1.bar.width = param2 / MatchSettings.useScore * 125;
         this.scorebar.scorebar2.bar.width = param4 / MatchSettings.useScore * 125;
         this.scorebar.scorebar1.cap.x = this.scorebar.scorebar1.bar.x + this.scorebar.scorebar1.bar.width;
         this.scorebar.scorebar2.cap.x = this.scorebar.scorebar2.bar.x + this.scorebar.scorebar2.bar.width;
         this.scorebar.scoretxt1.text = "> " + param2;
         this.scorebar.scoretxt2.text = "" + param4;
      }
      
      public function startGame() : void
      {
         this.game.startGame();
      }
      
      public function setRespawnText(param1:String, param2:uint = 16777215) : void
      {
         this.txt_respawn.text = param1;
         this.txt_respawn.textColor = param2;
         this.respawnTimer = 3 * 30;
      }
      
      public function setMsg(param1:*, param2:String, param3:uint = 4, param4:Boolean = false, param5:* = null) : void
      {
         if (!(this.msgForce && !param4))
         {
            this.mc_speak.gotoAndPlay("open");
            this.mc_speak.head.gotoAndStop(param1.unitInfo.frame);
            this.mc_speak.txt_name.text = param1.name;
            this.mc_speak.txt_desc.text = param2;
            this.msgForce = param4;
            this.msgTimer = param3 * 30;
            if (param5)
            {
               SH.playVoice(param5);
            }
            return;
         }
      }
      
      public function setCharMsg(param1:String, param2:uint, param3:String, param4:String, param5:uint = 4, param6:Boolean = false, param7:* = null) : void
      {
         if (this.msgForce && !param6)
         {
            return;
         }
         this.mc_speak.gotoAndPlay("open");
         this.mc_speak.head.gotoAndStop(Stats_Classes.getClass(Stats_Classes.classNums.indexOf(param1)).startFrame + param2);
         this.mc_speak.txt_name.text = param3;
         this.mc_speak.txt_desc.text = param4;
         this.msgForce = param6;
         this.msgTimer = param5 * 30;
         if (param7)
         {
            SH.playVoice(param7);
         }
      }
      
      public function setMsgRandomTeammate(param1:uint, param2:String) : void
      {
         if (!this.game || !this.game.units || this.game.units.length == 0)
         {
            return;
         }
         var _loc3_pick:* = undefined;
         var _loc4_tries:uint = 0;
         do
         {
            _loc3_pick = UT.randEl(this.game.units);
            if (++_loc4_tries == 20)
            {
               _loc3_pick = this.game.player;
               break;
            }
         }
         while (_loc3_pick.team != param1 || _loc3_pick == this.game.player);
         this.setMsg(_loc3_pick, param2, 5);
      }
      
      public function addCustomFeed(param1:*, param2:String) : void
      {
         switch (param2)
         {
            case "levelup":
               this.feeds.unshift({
                  "txt": [param1.name, " has LEVELED UP"],
                  "col": [this.getUnitColour(param1), 16776960],
                  "timer": 90
               });
               break;
            case "flag":
               this.feeds.unshift({
                  "txt": [param1.name + " has captured " + (param1.team != 1 ? "your" : "the enemy") + " flag!"],
                  "col": [this.getUnitColour(param1)],
                  "timer": 90
               });
               break;
            case "jug":
               this.feeds.unshift({
                  "txt": [param1.name + " has become the Juggernaut!"],
                  "col": [this.getUnitColour(param1)],
                  "timer": 90
               });
               break;
            case "holdpoint":
               this.feeds.unshift({
                  "txt": [(param1.team != 1 ? "Your" : "An enemy") + " point has been captured!"],
                  "col": [this.getUnitColour(param1)],
                  "timer": 90
               });
               break;
         }
         this.processFeed();
      }
      
      public function addKillstreakFeed(param1:*, param2:Stats_Streaks) : void
      {
         this.feeds.unshift({
            "txt": [param1.name, " used killstreak ", param2.name],
            "col": [this.getUnitColour(param1), 13421772, 13434879],
            "timer": 90
         });
         this.processFeed();
      }
      
      public function addKillFeed(param1:*, param2:*, param3:Stats_Guns) : void
      {
         var _loc4_killerCol:uint = this.getUnitColour(param2);
         var _loc5_victimCol:uint = this.getUnitColour(param1);
         if (param1 != param2)
         {
            this.feeds.unshift({
               "txt": [param2.name, " [" + param3.name + "] ", param1.name],
               "col": [_loc4_killerCol, 13421772, _loc5_victimCol],
               "timer": 90
            });
            this.processFeed();
            return;
         }
         this.feeds.unshift({
            "txt": ["Suicide", " [" + param3.name + "] ", param2.name],
            "col": [16751103, 13421772, _loc4_killerCol],
            "timer": 90
         });
         this.processFeed();
      }
      
      public function processFeed() : void
      {
         if (this.feeds.length > 13)
         {
            this.feeds.pop();
         }
         this.txt_feed.text = "";
         var _loc1_i:uint = 0;
         while (_loc1_i < this.feeds.length)
         {
            this.txt_feed.text += this.feeds[_loc1_i].txt.join("") + "\n";
            _loc1_i++;
         }
         var _loc2_offset:uint = 0;
         _loc1_i = 0;
         while (_loc1_i < this.feeds.length)
         {
            var _loc3_j:uint = 0;
            while (_loc3_j < this.feeds[_loc1_i].txt.length)
            {
               this.txtFmt.color = this.feeds[_loc1_i].col[_loc3_j];
               this.txt_feed.setTextFormat(this.txtFmt, _loc2_offset, _loc2_offset + this.feeds[_loc1_i].txt[_loc3_j].length + 1);
               _loc2_offset += this.feeds[_loc1_i].txt[_loc3_j].length;
               _loc3_j++;
            }
            _loc2_offset += 1;
            _loc1_i++;
         }
      }
      
      public function getUnitColour(param1:*) : uint
      {
         if (!param1.human)
         {
            return param1.team != 1 ? 16737792 : 6724095;
         }
         return 10079487;
      }
      
      internal function frame15() : *
      {
         this.setupPauseComponents();
         this.InitPause();
      }
      
      internal function frame74() : *
      {
         this.startGame();
      }
      
      internal function frame104() : *
      {
         gotoAndStop("idle");
      }
      
      internal function frame105() : *
      {
         this.InitEnd();
      }
      
      internal function frame255() : *
      {
         this.EndGame();
      }
   }
}