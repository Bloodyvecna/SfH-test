package
{
   import flash.events.KeyboardEvent;
   import flash.system.System;
   
   public class Player extends Unit
   {
      private static const AIM_FOLLOW_LERP:Number = 0.5;
      private static const SPAWN_AIM_OFFSET_X:Number = 200;
      private static const SPAWN_AIM_OFFSET_Y:Number = -50;
      private static const SPAWN_SHIELD_FRAMES:Number = 75;
      private static const RESPAWN_WARN_FRAMES:Number = 90;
      private static const FPS_BASE:Number = 30;
      private static const HIDDEN_AIM_COORD:Number = -1000;
      
      private var pressedUp:Boolean = false;
      private var sniperMode:Boolean = false;
      
      public function Player(param1:Game, param2:Object)
      {
         super(param1, true, param2);
         if (MC && MC.goto)
         {
            MC.goto("idle");
         }
         if (game && game.aimer && game.aimer.gotoAndStop)
         {
            game.aimer.gotoAndStop(!this.sniperMode ? 1 : 2);
         }
         this.onPlayerInit();
      }
      
      protected function onPlayerInit() : void
      {
      }
      
      protected function onPlayerTick() : void
      {
      }
      
      protected function onPlayerInputReset() : void
      {
      }
      
      override public function spawn(param1:Number = 0, param2:Number = 0, param3:String = "") : void
      {
         if (game && game.hud && game.hud.reset)
         {
            game.hud.reset();
         }
         unitSpawn(param1, param2, param3);
         aimX = x + SPAWN_AIM_OFFSET_X;
         aimY = y + SPAWN_AIM_OFFSET_Y;
         if (game)
         {
            if (game.aimer)
            {
               game.aimer.x = Number(game.mouseX);
               game.aimer.y = Number(game.mouseY);
            }
            if (game.hud && game.hud.setClassChange)
            {
               game.hud.setClassChange(false);
            }
         }
         if (status)
         {
            status.sSpawn = SPAWN_SHIELD_FRAMES;
         }
      }
      
      private function updateReticle() : void
      {
         if (!game || !game.aimer || !MC || !MC.arm1 || !gun)
         {
            return;
         }
         var _loc1_arenaX:Number = game.arena ? Number(game.arena.mouseX) : 0;
         var _loc2_arenaY:Number = game.arena ? Number(game.arena.mouseY) : 0;
         var _loc3_dist:Number = Number(UT.getDist(Number(x) + Number(MC.arm1.x), Number(y) + Number(MC.arm1.y), _loc1_arenaX, _loc2_arenaY));
         var _loc4_distSq:Number = _loc3_dist * _loc3_dist * 2;
         var _loc5_rad:Number = Number(gun.dynRecoilMod) * Math.PI / 180;
         var _loc6_spread:Number = Math.sqrt(Math.max(0, _loc4_distSq - _loc4_distSq * Math.cos(_loc5_rad)));
         if (!this.sniperMode)
         {
            if (game.aimer.line1)
            {
               game.aimer.line1.y = -_loc6_spread;
            }
            if (game.aimer.line2)
            {
               game.aimer.line2.x = _loc6_spread;
            }
            if (game.aimer.line3)
            {
               game.aimer.line3.y = _loc6_spread;
            }
            if (game.aimer.line4)
            {
               game.aimer.line4.x = -_loc6_spread;
            }
            if (game.aimer.circle)
            {
               game.aimer.circle.width = game.aimer.circle.height = _loc6_spread * 2;
            }
         }
         var _loc7_noAim:Boolean = Boolean(unitInfo && unitInfo.extra && unitInfo.extra.noAim);
         if (!_loc7_noAim)
         {
            game.aimer.x = Number(game.mouseX);
            game.aimer.y = Number(game.mouseY);
         }
         else
         {
            game.aimer.x = HIDDEN_AIM_COORD;
            game.aimer.y = HIDDEN_AIM_COORD;
         }
      }
      
      private function updateAliveFrame() : void
      {
         MCfilters = [];
         var _loc1_noAim:Boolean = Boolean(unitInfo && unitInfo.extra && unitInfo.extra.noAim);
         if (!_loc1_noAim && game && game.arena)
         {
            aimX += (Number(game.arena.mouseX) - aimX) * AIM_FOLLOW_LERP;
            aimY += (Number(game.arena.mouseY) - aimY) * AIM_FOLLOW_LERP;
         }
         if (mDown && gun && gun.shoot)
         {
            gun.shoot();
         }
         this.updateReticle();
         UnitEnterFrame();
         this.onPlayerTick();
      }
      
      public function EnterFrame() : void
      {
         if (!dead)
         {
            this.updateAliveFrame();
            return;
         }
         if (respawnTimer)
         {
            if (respawnTimer < RESPAWN_WARN_FRAMES && game && game.hud && game.hud.setRespawnText)
            {
               game.hud.setRespawnText("Respawn in " + Math.ceil(respawnTimer / FPS_BASE));
            }
            --respawnTimer;
         }
         else
         {
            this.spawn();
         }
      }
      
      public function MouseDown() : void
      {
         var _loc1_noShoot:Boolean = Boolean(unitInfo && unitInfo.extra && unitInfo.extra.noShoot);
         if (game && game.gameStarted && !_loc1_noShoot)
         {
            mDown = true;
         }
      }
      
      public function MouseUp() : void
      {
         mDown = false;
         if (gun && gun.releaseMouse)
         {
            gun.releaseMouse();
         }
      }
      
      private function setArenaDebugVisibility(pVisible:Boolean) : void
      {
         if (!game || !game.arena)
         {
            return;
         }
         if (game.arena.wallMC)
         {
            game.arena.wallMC.visible = pVisible;
         }
         var _loc1_i:uint = 0;
         if (game.arena.spawns)
         {
            _loc1_i = 0;
            while (_loc1_i < game.arena.spawns.length)
            {
               if (game.arena.spawns[_loc1_i])
               {
                  game.arena.spawns[_loc1_i].visible = pVisible;
               }
               _loc1_i++;
            }
         }
         if (game.arena.spawnsT1)
         {
            _loc1_i = 0;
            while (_loc1_i < game.arena.spawnsT1.length)
            {
               if (game.arena.spawnsT1[_loc1_i])
               {
                  game.arena.spawnsT1[_loc1_i].visible = pVisible;
               }
               _loc1_i++;
            }
         }
         if (game.arena.spawnsT2)
         {
            _loc1_i = 0;
            while (_loc1_i < game.arena.spawnsT2.length)
            {
               if (game.arena.spawnsT2[_loc1_i])
               {
                  game.arena.spawnsT2[_loc1_i].visible = pVisible;
               }
               _loc1_i++;
            }
         }
         if (game.arena.waypoints)
         {
            _loc1_i = 0;
            while (_loc1_i < game.arena.waypoints.length)
            {
               var _loc2_wp:* = game.arena.waypoints[_loc1_i];
               if (_loc2_wp)
               {
                  _loc2_wp.visible = pVisible;
                  if (_loc2_wp.showConnectors)
                  {
                     _loc2_wp.showConnectors(pVisible);
                  }
               }
               _loc1_i++;
            }
         }
         if (game.arena.aiactions)
         {
            _loc1_i = 0;
            while (_loc1_i < game.arena.aiactions.length)
            {
               if (game.arena.aiactions[_loc1_i])
               {
                  game.arena.aiactions[_loc1_i].visible = pVisible;
               }
               _loc1_i++;
            }
         }
         if (game.arena.physboxes)
         {
            _loc1_i = 0;
            while (_loc1_i < game.arena.physboxes.length)
            {
               if (game.arena.physboxes[_loc1_i])
               {
                  game.arena.physboxes[_loc1_i].visible = pVisible;
               }
               _loc1_i++;
            }
         }
      }
      
      private function handleDebugKey(pKeyCode:uint) : Boolean
      {
         if (!Main.DEBUGMODE)
         {
            return false;
         }
         switch (pKeyCode)
         {
            case 67:
               if (game && game.arena)
               {
                  System.setClipboard(Number(game.arena.mouseX) + ", " + Number(game.arena.mouseY));
               }
               return true;
            case 79:
               if (game && game.arena && game.arena.wallMC)
               {
                  this.setArenaDebugVisibility(!game.arena.wallMC.visible);
               }
               return true;
            case 76:
               SD.graphLights = !SD.graphLights;
               if (game && game.arena && game.arena.toggleLights)
               {
                  game.arena.toggleLights();
               }
               return true;
            case 48:
               if (game && game.createEffect)
               {
                  game.createEffect(x, y - 50, "bloodmist");
                  game.createEffect(x, y - 50, "bloodmist");
               }
               if (status && status.damage && Stats_Guns.gunOb)
               {
                  status.damage(50, this, Stats_Guns.gunOb["env"], {});
               }
               return true;
            case 49:
               if (game && game.hud && game.hud.addExp && SD.classSaves)
               {
                  var _loc1_save:* = SD.classSaves[SD.selClass];
                  if (_loc1_save)
                  {
                     game.hud.addExp(Stats_Classes.getNextExp(_loc1_save.level));
                  }
               }
               return true;
            case 50:
               if (game && game.hud && game.hud.addExp)
               {
                  game.hud.addExp(5);
               }
               return true;
            case 51:
               if (game && game.hud && game.hud.addExp)
               {
                  game.hud.addExp(9);
               }
               return true;
            case 52:
               canUseStreak = true;
               useKillstreak();
               return true;
            case 53:
               if (game && game.hud && game.hud.debug)
               {
                  game.hud.debug.y = 0;
               }
               return true;
            case 187:
               if (game && game.endGame)
               {
                  game.endGame(true);
               }
               return true;
         }
         return false;
      }
      
      public function KeyDown(param1:KeyboardEvent) : void
      {
         if (!param1)
         {
            return;
         }
         var _loc1_code:uint = uint(param1.keyCode);
         if (this.handleDebugKey(_loc1_code))
         {
            return;
         }
         switch (_loc1_code)
         {
            case 27:
            case 80:
               if (game && game.togglePause)
               {
                  game.togglePause();
               }
               break;
            case 69:
            case 17:
               if (game && !game.paused)
               {
                  useKillstreak();
               }
               break;
            case 82:
               if (game && !game.paused && gun && gun.manualReload)
               {
                  gun.manualReload();
               }
               break;
            case 16:
            case 81:
               if (!dead && (!game || !game.paused))
               {
                  if (gun && gun.swapGuns)
                  {
                     gun.swapGuns();
                  }
                  if (Stats_Campaign.sn == 12 && game && game.arena)
                  {
                     if (game.hud && game.hud.gotoAndStop)
                     {
                        game.hud.gotoAndStop("idle");
                     }
                     var _loc2_i:uint = 0;
                     if (game.arena.downarrows)
                     {
                        while (_loc2_i < game.arena.downarrows.length)
                        {
                           var _loc3_arr:* = game.arena.downarrows[_loc2_i];
                           if (_loc3_arr && _loc3_arr.name)
                           {
                              var _loc4_num:Number = Number(_loc3_arr.name.substring(9));
                              _loc3_arr.visible = _loc4_num == Number(Stats_Campaign.sn);
                           }
                           _loc2_i++;
                        }
                     }
                     Stats_Campaign.sn = Number(Stats_Campaign.sn) + 1;
                     if (game.arena.changeWallFrame)
                     {
                        game.arena.changeWallFrame(Stats_Campaign.sn);
                     }
                     if (game.arena.door && game.arena.door.gotoAndPlay)
                     {
                        game.arena.door.gotoAndPlay("open");
                     }
                  }
               }
               break;
            case 40:
            case 83:
               keys |= DOWN;
               break;
            case 37:
            case 65:
               keys |= LEFT;
               break;
            case 39:
            case 68:
               keys |= RIGHT;
               break;
            case 38:
            case 87:
            case 32:
               if (!this.pressedUp && (!game || !game.paused))
               {
                  keys |= UP;
                  if (mov && mov.doJump)
                  {
                     mov.doJump();
                  }
                  this.pressedUp = true;
               }
               break;
         }
      }
      
      public function KeyUp(param1:KeyboardEvent) : void
      {
         if (!param1)
         {
            return;
         }
         switch (uint(param1.keyCode))
         {
            case 38:
            case 87:
            case 32:
               if (keys & UP)
               {
                  keys ^= UP;
                  this.pressedUp = false;
               }
               break;
            case 40:
            case 83:
               if (keys & DOWN)
               {
                  keys ^= DOWN;
               }
               break;
            case 37:
            case 65:
               if (keys & LEFT)
               {
                  keys ^= LEFT;
               }
               break;
            case 39:
            case 68:
               if (keys & RIGHT)
               {
                  keys ^= RIGHT;
               }
               break;
         }
      }
      
      public function releaseKeys() : void
      {
         if (keys & DOWN)
         {
            keys ^= DOWN;
         }
         if (keys & LEFT)
         {
            keys ^= LEFT;
         }
         if (keys & RIGHT)
         {
            keys ^= RIGHT;
         }
         this.onPlayerInputReset();
      }
   }
}