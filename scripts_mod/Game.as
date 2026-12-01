package
{
   import flash.display.MovieClip;
   import flash.display.Shape;
   import flash.display.Sprite;
   import flash.events.KeyboardEvent;
   import flash.events.MouseEvent;

   public class Game extends Sprite
   {
      private static const RANDOM_TEAM_SHUFFLES:uint = 20;
      private static const TRAIN_SHAKE_INTERVAL:uint = 60;
      private static const PLANE_SHAKE_INTERVAL:uint = 15;
      private static const EFFECT_CULL_MARGIN:uint = 80;
      private static const PARTICLE_CULL_MARGIN:uint = 300;

      private var main:Main;
      public var bg2:Bg;
      public var bg1:Bg;
      public var bgSky:BgSky;
      public var arena:Arena;
      private var mapParticles:Stats_MapParticles;
      public var physWorld:PhysWorld;
      public var hud:Hud;
      public var player:Player;
      public var units:Array;
      public var unitCont:Sprite;
      public var lineCont:Shape;
      public var killstreaks:Array;
      public var effects:Array;
      public var bullets:Array;
      public var matchSettings:MatchSettings;
      public var bitscreen:BitScreen;
      private var fc:uint = 0;
      public var aimer:Aimer;
      public var radar:Radar;
      public var water:Water;
      public var gameStarted:Boolean = false;
      public var gameEnded:Boolean = false;
      public var paused:Boolean = false;

      public function Game(param1:Main, param2:Object = null)
      {
         super();
         this.main = param1;
         this.bgSky = new BgSky();
         addChild(this.bgSky);
         this.bg2 = new Bg();
         addChild(this.bg2);
         this.bg1 = new Bg();
         addChild(this.bg1);
         this.matchSettings = new MatchSettings(this);
         var _loc1_mapObj:Object = MatchSettings.useMap;
         var _loc2_particles:String = (_loc1_mapObj && _loc1_mapObj.particles != null) ? String(_loc1_mapObj.particles) : "";
         this.mapParticles = new Stats_MapParticles(this, _loc2_particles);
         this.physWorld = new PhysWorld(this);
         this.water = new Water(this);
         this.arena = new Arena(this);
         if(_loc1_mapObj && _loc1_mapObj.song && SH && SH.playMusic != null)
         {
            SH.playMusic(_loc1_mapObj.song);
         }
      }

      protected function onGameInit() : void
      {
      }

      protected function onGameStart() : void
      {
      }

      protected function onGameEnd(pWon:Boolean) : void
      {
      }

      protected function onGameFrame() : void
      {
      }

      protected function onGamePauseChanged(pPaused:Boolean) : void
      {
      }

      protected function onGameDestroy() : void
      {
      }

      public function InitGame(param1:*) : void
      {
         if(param1 is Arena)
         {
            this.arena = Arena(param1);
         }
         else if(!this.arena)
         {
            this.arena = new Arena(this);
         }
         if(this.arena && !contains(this.arena))
         {
            addChild(this.arena);
         }
         this.aimer = new Aimer();
         this.bitscreen = new BitScreen(this);
         addChild(this.bitscreen);
         this.unitCont = new Sprite();
         this.lineCont = new Shape();
         if(this.arena && this.arena.midCont)
         {
            this.arena.midCont.addChild(this.unitCont);
            this.arena.midCont.addChild(this.lineCont);
            if(this.physWorld)
            {
               this.arena.midCont.addChild(this.physWorld);
            }
            if(this.water)
            {
               this.arena.midCont.addChild(this.water);
            }
         }
         this.effects = [];
         this.bullets = [];
         this.units = [];
         this.killstreaks = [];
         var _loc1_wallMC:MovieClip = (this.arena && this.arena.wallMC) ? this.arena.wallMC : null;
         this.radar = new Radar(this, _loc1_wallMC);
         this.hud = new Hud(this);
         addChild(this.hud);
         if(this.radar)
         {
            this.hud.addChild(this.radar);
         }
         this.player = new Player(this, MatchSettings.usePlayer);
         this.createUnit(this.player);
         var _loc2_i:uint = 0;
         if(MatchSettings.useBots)
         {
            while(_loc2_i < MatchSettings.useBots.length)
            {
               this.createUnit(new AI(this, MatchSettings.useBots[_loc2_i]));
               _loc2_i++;
            }
         }
         if(this.hud && this.hud.addExp)
         {
            this.hud.addExp();
         }
         if(MatchSettings.useMode == "jug" && this.units.length > 0)
         {
            var _loc3_jugUnit:* = UT.randEl(this.units);
            if(_loc3_jugUnit && _loc3_jugUnit.setJug)
            {
               _loc3_jugUnit.setJug();
            }
         }
         addChild(this.aimer);
         if(this.matchSettings && this.matchSettings.Init)
         {
            this.matchSettings.Init();
         }
         if(this.mapParticles && this.mapParticles.mapInit)
         {
            this.mapParticles.mapInit();
         }
         this.onGameInit();
      }

      public function startGame() : void
      {
         this.gameStarted = true;
         this.paused = false;
         this.onGameStart();
      }

      public function endGame(param1:Boolean) : void
      {
         if(this.gameEnded)
         {
            return;
         }
         this.gameEnded = true;
         if(this.hud)
         {
            this.hud.won = param1;
            if(this.hud.gotoAndPlay != null)
            {
               this.hud.gotoAndPlay("end");
            }
         }
         if(Log && Log.CustomMetric != null)
         {
            if(!MatchSettings.isCampaign)
            {
               Log.CustomMetric("Quickmatches Played", "Matches");
            }
            else
            {
               Log.CustomMetric((MatchSettings.caType != 0 ? "Challenges" : "Campaigns") + " Played", "Matches");
            }
         }
         if(this.player && this.player.unitInfo)
         {
            var _loc2_cls:* = Stats_Classes.getClass(this.player.unitInfo.num);
            if(_loc2_cls && _loc2_cls.name && Log && Log.CustomMetric != null)
            {
               Log.CustomMetric(_loc2_cls.name + " Matches", "Soldiers");
            }
         }
         this.onGameEnd(param1);
      }

      private function handleRandomTeamShuffle() : void
      {
         if(!this.units || this.units.length <= 2)
         {
            return;
         }
         var _loc1_i:uint = 0;
         var _loc2_maxIdx:int = this.units.length - 1;
         while(_loc1_i < RANDOM_TEAM_SHUFFLES)
         {
            var _loc3_a:uint = uint(UT.irand(1, _loc2_maxIdx));
            var _loc4_b:uint = uint(UT.irand(1, _loc2_maxIdx));
            var _loc5_tmp:* = this.units[_loc3_a];
            this.units[_loc3_a] = this.units[_loc4_b];
            this.units[_loc4_b] = _loc5_tmp;
            _loc1_i++;
         }
         var _loc6_mid:uint = uint(this.units.length * 0.5);
         var _loc7_:uint = 1;
         while(_loc7_ < _loc6_mid)
         {
            if(this.units[_loc7_] && this.units[_loc7_].changeTeam)
            {
               this.units[_loc7_].changeTeam(1);
            }
            _loc7_++;
         }
         var _loc8_:uint = _loc6_mid;
         var _loc9_uLen:uint = this.units.length;
         while(_loc8_ < _loc9_uLen)
         {
            if(this.units[_loc8_] && this.units[_loc8_].changeTeam)
            {
               this.units[_loc8_].changeTeam(2);
            }
            _loc8_++;
         }
         if(this.hud && this.hud.setMsg)
         {
            this.hud.setMsg(this.player, "Teams have been changed!");
         }
      }

      private function handleMapExtra() : void
      {
         if(!MatchSettings.useMap || !this.arena || !this.arena.setShake)
         {
            return;
         }
         switch(MatchSettings.useMap.extra)
         {
            case "train":
               if(this.fc % TRAIN_SHAKE_INTERVAL == 0)
               {
                  this.arena.setShake(0, 3);
               }
               break;
            case "plane":
               if(this.fc % PLANE_SHAKE_INTERVAL == 0)
               {
                  this.arena.setShake(0, 2);
               }
               break;
         }
      }

      private function updateRemovableArray(pArr:Array) : void
      {
         if(!pArr)
         {
            return;
         }
         var _loc1_i:int = 0;
         var _loc2_len:int = pArr.length;
         while(_loc1_i < _loc2_len)
         {
            if(pArr[_loc1_i] && pArr[_loc1_i].EnterFrame)
            {
               pArr[_loc1_i].EnterFrame();
            }
            _loc1_i++;
         }
         var _loc3_idx:int = pArr.length - 1;
         while(_loc3_idx >= 0)
         {
            var _loc4_item:* = pArr[_loc3_idx];
            if(!_loc4_item || _loc4_item.remove)
            {
               var _loc5_found:int = pArr.indexOf(_loc4_item);
               if(_loc5_found != -1)
               {
                  pArr.splice(_loc5_found, 1);
               }
               else
               {
                  pArr.splice(_loc3_idx, 1);
               }
            }
            _loc3_idx--;
         }
      }

      public function EnterFrame() : void
      {
         if(this.paused)
         {
            if(this.hud && this.hud.EnterFrame)
            {
               this.hud.EnterFrame();
            }
            return;
         }
         ++this.fc;
         if(MatchSettings.useExtra && Boolean(MatchSettings.useExtra.randomTeam) && this.fc % MatchSettings.useExtra.randomTeam == 0)
         {
            this.handleRandomTeamShuffle();
         }
         if(MatchSettings.isCampaign && Stats_Campaign && Stats_Campaign.runScripts != null)
         {
            Stats_Campaign.runScripts(this);
         }
         this.handleMapExtra();
         if(this.mapParticles && this.mapParticles.EnterFrame)
         {
            this.mapParticles.EnterFrame();
         }
         if(this.arena && this.arena.EnterFrame)
         {
            this.arena.EnterFrame();
         }
         if(this.physWorld && this.physWorld.EnterFrame)
         {
            this.physWorld.EnterFrame();
         }
         if(this.lineCont && this.lineCont.graphics)
         {
            this.lineCont.graphics.clear();
         }
         if(this.bitscreen && this.bitscreen.EnterFrame)
         {
            this.bitscreen.EnterFrame();
         }
         if(this.killstreaks)
         {
            var _loc1_k:uint = 0;
            var _loc1_kLen:uint = this.killstreaks.length;
            while(_loc1_k < _loc1_kLen)
            {
               if(this.killstreaks[_loc1_k] && this.killstreaks[_loc1_k].EnterFrame)
               {
                  this.killstreaks[_loc1_k].EnterFrame();
               }
               _loc1_k++;
            }
         }
         if(this.hud && this.hud.EnterFrame)
         {
            this.hud.EnterFrame();
         }
         if(this.units)
         {
            var _loc2_u:uint = 0;
            var _loc2_uLen:uint = this.units.length;
            while(_loc2_u < _loc2_uLen)
            {
               if(this.units[_loc2_u] && this.units[_loc2_u].EnterFrame)
               {
                  this.units[_loc2_u].EnterFrame();
               }
               _loc2_u++;
            }
         }
         if(this.arena && this.arena.pickups)
         {
            var _loc3_p:uint = 0;
            var _loc3_pLen:uint = this.arena.pickups.length;
            while(_loc3_p < _loc3_pLen)
            {
               if(this.arena.pickups[_loc3_p] && this.arena.pickups[_loc3_p].EnterFrame)
               {
                  this.arena.pickups[_loc3_p].EnterFrame();
               }
               _loc3_p++;
            }
         }
         this.updateRemovableArray(this.bullets);
         this.updateRemovableArray(this.effects);
         if(this.matchSettings && this.matchSettings.EnterFrame)
         {
            this.matchSettings.EnterFrame();
         }
         if(this.radar && this.radar.EnterFrame)
         {
            this.radar.EnterFrame();
         }
         if(this.water && this.water.EnterFrame)
         {
            this.water.EnterFrame();
         }
         this.onGameFrame();
      }

      public function onScreen(param1:Number, param2:Number, param3:uint = 0) : Boolean
      {
         var _loc4_ax:Number = this.arena ? Number(this.arena.x) : 0;
         var _loc5_ay:Number = this.arena ? Number(this.arena.y) : 0;
         var _loc6_sx:Number = param1 + _loc4_ax;
         var _loc7_sy:Number = param2 + _loc5_ay;
         return _loc6_sx > -param3 && _loc6_sx < Main.WIDTH + param3 && _loc7_sy > -param3 && _loc7_sy < Main.HEIGHT + param3;
      }

      public function playScreenSound(param1:*, param2:Number, param3:Number, param4:Boolean = false) : void
      {
         if(this.onScreen(param2, param3) && SH && SH.playSound != null)
         {
            SH.playSound(param1, param4);
         }
      }

      public function createEffect(param1:Number, param2:Number, param3:String, param4:String = "idle", param5:Boolean = false) : void
      {
         if(!this.effects)
         {
            return;
         }
         if(param5 || this.onScreen(param1, param2, EFFECT_CULL_MARGIN))
         {
            this.effects.push(new Effect(this, param1, param2, param3, param4, 1));
         }
      }

      public function createEffectAtFrame(param1:Number, param2:Number, param3:String, param4:String = "idle", param5:uint = 1, param6:Boolean = false) : void
      {
         if(!this.effects)
         {
            return;
         }
         if(param6 || this.onScreen(param1, param2, EFFECT_CULL_MARGIN))
         {
            this.effects.push(new Effect(this, param1, param2, param3, param4, param5));
         }
      }

      public function createParticle(param1:Number, param2:Number, param3:String, param4:uint, param5:Object, param6:String, param7:String = "idle", param8:uint = 0, param9:Boolean = false) : void
      {
         if(!this.effects)
         {
            return;
         }
         if(param9 || this.onScreen(param1, param2, PARTICLE_CULL_MARGIN))
         {
            this.effects.push(new Particle(this, param1, param2, param3, param4, param5, param6, param7, param8));
         }
      }

      public function createUnit(param1:*, param2:Number = 0, param3:Number = 0) : void
      {
         if(!param1)
         {
            return;
         }
         if(param2 != 0)
         {
            param1.x = param2;
         }
         if(param3 != 0)
         {
            param1.y = param3;
         }
         if(this.unitCont)
         {
            this.unitCont.addChild(param1);
         }
         if(this.units)
         {
            this.units.push(param1);
         }
      }

      public function createKillstreak(param1:*, param2:String) : void
      {
         if(!this.killstreaks)
         {
            return;
         }
         switch(param2)
         {
            case "chopper":
               this.killstreaks.push(new Killstreak_Helicopter(this, param1));
               if(SH && SH.playSound != null)
               {
                  SH.playSound(S_Heli, true);
               }
               break;
            case "airstrike":
               this.killstreaks.push(new Killstreak_Airstrike(this, param1));
               if(SH && SH.playSound != null)
               {
                  SH.playSound(S_Jet, true);
               }
               break;
            case "radar":
               this.killstreaks.push(new Killstreak_Radar(this, param1));
               if(SH && SH.playSound != null)
               {
                  SH.playSound(S_Radar, true);
               }
               break;
            case "gas":
               this.killstreaks.push(new Killstreak_Gas(this, param1));
               if(SH && SH.playSound != null)
               {
                  SH.playSound(S_Smoke, true);
               }
               break;
         }
      }

      public function MouseDown() : void
      {
         if(this.player && this.player.MouseDown)
         {
            this.player.MouseDown();
         }
         if(this.hud && this.hud.MouseDown)
         {
            this.hud.MouseDown();
         }
      }

      public function MouseUp() : void
      {
         if(this.player && this.player.MouseUp)
         {
            this.player.MouseUp();
         }
         if(this.hud && this.hud.MouseUp)
         {
            this.hud.MouseUp();
         }
      }

      public function KeyDown(param1:KeyboardEvent) : void
      {
         if(this.player && this.player.KeyDown)
         {
            this.player.KeyDown(param1);
         }
      }

      public function KeyUp(param1:KeyboardEvent) : void
      {
         if(this.player && this.player.KeyUp)
         {
            this.player.KeyUp(param1);
         }
      }

      public function flashActivate() : void
      {
      }

      public function flashDeactivate() : void
      {
         if(!this.paused)
         {
            this.togglePause();
         }
         if(this.player && this.player.releaseKeys)
         {
            this.player.releaseKeys();
         }
      }

      private function setUnitsPlaybackState(pPlay:Boolean) : void
      {
         if(!this.units)
         {
            return;
         }
         var _loc1_i:uint = 0;
         var _loc1_len:uint = this.units.length;
         while(_loc1_i < _loc1_len)
         {
            var _loc2_u:* = this.units[_loc1_i];
            if(_loc2_u && _loc2_u.MC)
            {
               if(pPlay)
               {
                  _loc2_u.MC.play();
                  var _loc3_hasActiveGun:Boolean = Boolean(_loc2_u.gun && _loc2_u.gun.curFrame != "idle");
                  if(_loc3_hasActiveGun)
                  {
                     if(_loc2_u.MC.arm1 && _loc2_u.MC.arm1.play)
                     {
                        _loc2_u.MC.arm1.play();
                     }
                     if(_loc2_u.MC.arm2 && _loc2_u.MC.arm2.play)
                     {
                        _loc2_u.MC.arm2.play();
                     }
                  }
               }
               else
               {
                  _loc2_u.MC.stop();
                  if(_loc2_u.MC.arm1 && _loc2_u.MC.arm1.stop)
                  {
                     _loc2_u.MC.arm1.stop();
                  }
                  if(_loc2_u.MC.arm2 && _loc2_u.MC.arm2.stop)
                  {
                     _loc2_u.MC.arm2.stop();
                  }
               }
            }
            _loc1_i++;
         }
      }

      public function togglePause() : void
      {
         if(!this.gameStarted || this.gameEnded)
         {
            return;
         }
         if(this.paused)
         {
            if(Main.STAGE)
            {
               Main.STAGE.focus = Main.STAGE;
            }
            this.paused = false;
            if(this.aimer)
            {
               this.aimer.visible = true;
            }
            this.setUnitsPlaybackState(true);
            if(this.hud && this.hud.gotoAndStop)
            {
               this.hud.gotoAndStop("idle");
            }
         }
         else
         {
            this.paused = true;
            if(this.aimer)
            {
               this.aimer.visible = false;
            }
            this.setUnitsPlaybackState(false);
            if(this.hud && this.hud.gotoAndStop)
            {
               this.hud.gotoAndStop("pause");
            }
         }
         if(SD && SD.saveGame != null)
         {
            SD.saveGame();
         }
         this.onGamePauseChanged(this.paused);
      }

      public function MouseWheel(param1:MouseEvent) : void
      {
         if(this.player && this.player.gun && this.player.gun.swapGuns)
         {
            this.player.gun.swapGuns();
         }
      }

      public function destroy() : void
      {
         if(this.radar && this.radar.dispose)
         {
            this.radar.dispose();
         }
         if(this.arena && this.arena.destroy)
         {
            this.arena.destroy();
         }
         if(this.physWorld && this.physWorld.destroy)
         {
            this.physWorld.destroy();
         }
         if(this.bitscreen && this.bitscreen.destroy)
         {
            this.bitscreen.destroy();
         }
         var _loc1_won:Boolean = Boolean(this.hud && this.hud.won);
         if(_loc1_won && MatchSettings.isCampaign && MatchSettings.caType == 1 && MatchSettings.caStage == 15 && Stats_Achievements && Stats_Achievements.setAchievement != null)
         {
            Stats_Achievements.setAchievement("challenges");
         }
         this.onGameDestroy();
         var _loc2_hasPostCut:Boolean = Boolean(_loc1_won && MatchSettings.postCutFrames && MatchSettings.postCutFrames.length);
         if(this.main && this.main.startClass)
         {
            if(!_loc2_hasPostCut)
            {
               this.main.startClass(Menu);
            }
            else
            {
               this.main.startClass(Cutscene, {"type": "post"});
            }
         }
      }
   }
}