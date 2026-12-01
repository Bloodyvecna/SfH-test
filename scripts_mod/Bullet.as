package
{
   public class Bullet
   {
      private static const BASE_STEP_SPEED:Number = 10;
      private static const BOUNCE_LOOKBACK_MULT:Number = 10;
      private static const SPLASH_DIRECT_THRESHOLD:Number = 80;
      private static const CORPSE_HIT_RADIUS:Number = 30;
      private static const ELEVATOR_CAMPAIGN_STAGE:uint = 9;

      protected var game:Game;
      protected var unit:Unit;
      protected var stats:Stats_Guns;

      public var remove:Boolean = false;

      protected var rotation:Number = 0;
      protected var x:Number = 0;
      protected var y:Number = 0;
      protected var ox:Number = 0;
      protected var oy:Number = 0;
      protected var xVel:Number = 0;
      protected var yVel:Number = 0;

      private var isProjectile:Boolean = false;

      protected var hitType:String = "";
      protected var hitObject:*;

      protected var curDist:Number = 0;
      protected var maxDist:Number = 0;
      protected var dmgMod:Number = 1;
      protected var extra:Object;

      public function Bullet(
         param1:Game,
         param2:Unit,
         param3:Number,
         param4:Number,
         param5:Number,
         param6:uint,
         param7:String,
         param8:Boolean,
         param9:Object = null
      )
      {
         super();
         this.game = param1;
         this.unit = param2;
         this.extra = param9 ? param9 : {};
         this.dmgMod = (this.extra.dmgMod != null) ? Number(this.extra.dmgMod) : 1;

         this.stats = (Stats_Guns && Stats_Guns.gunOb && param7 && Stats_Guns.gunOb[param7])
            ? (Stats_Guns.gunOb[param7] as Stats_Guns)
            : null;
         this.isProjectile = param8;
         this.curDist = 0;

         var _loc1_range:Number = (this.extra.range != null && this.extra.range)
            ? Number(this.extra.range)
            : (this.stats ? Number(this.stats.range) : 0);
         var _loc1_jitter:Number = (UT && UT.irand != null) ? Number(UT.irand(-3, 3)) : 0;
         this.maxDist = (_loc1_range + _loc1_jitter) * 10;

         this.x = param4;
         this.y = param5;
         this.rotation = param3;

         if(!this.extra.noMove)
         {
            var _loc2_scale:Number = (this.unit && this.unit.MC) ? Number(this.unit.MC.scaleX) : 1;
            var _loc3_yOff:Number = this.stats ? Number(this.stats.yOff) : 0;
            var _loc4_xOff:Number = (UT && UT.xMoveToRot != null) ? Number(UT.xMoveToRot(this.rotation + 90 * _loc2_scale, _loc3_yOff)) : 0;
            var _loc5_yOffMove:Number = (UT && UT.yMoveToRot != null) ? Number(UT.yMoveToRot(this.rotation + 90 * _loc2_scale, _loc3_yOff)) : 0;

            this.x = param4 + _loc4_xOff;
            this.y = param5 + _loc5_yOffMove;
            this.xVel = (UT && UT.xMoveToRot != null) ? Number(UT.xMoveToRot(this.rotation, BASE_STEP_SPEED)) : 0;
            this.yVel = (UT && UT.yMoveToRot != null) ? Number(UT.yMoveToRot(this.rotation, BASE_STEP_SPEED)) : 0;

            var _loc10_:uint = 0;
            while(_loc10_ <= param6)
            {
               this.x += this.xVel * 0.5;
               this.y += this.yVel * 0.5;
               this.hitObject = this.hitTestAll();
               if(this.hitObject)
               {
                  break;
               }
               _loc10_++;
            }
         }
         else
         {
            this.xVel = 0;
            this.yVel = 0;
         }

         this.ox = this.x;
         this.oy = this.y;

         if(this.stats && this.stats.effShoot && this.game)
         {
            this.game.createEffect(this.ox, this.oy, this.stats.effShoot);
         }
      }

      protected function applyCustomHitEffect() : void
      {
      }

      protected function applyCustomSplashCheck(pSplashRadius:Number) : void
      {
      }

      private function tryReflectAgainstUnit(pTarget:Unit) : Boolean
      {
         if(!pTarget || !this.stats || !this.stats.cls || !this.unit || !this.unit.game || !this.unit.game.bullets || !UT)
         {
            return false;
         }

         if(pTarget.status && pTarget.status.sReflect)
         {
            if(this.extra.reflect)
            {
               return true;
            }
            var _loc1_angle:Number = Number(UT.rotBounceOff(
               this.rotation,
               this.x - this.xVel * BOUNCE_LOOKBACK_MULT,
               this.y - this.yVel * BOUNCE_LOOKBACK_MULT,
               pTarget.x,
               pTarget.y - 20
            ));
            this.unit.game.bullets.push(new this.stats.cls(
               this.unit.game,
               pTarget,
               _loc1_angle + Number(UT.rand(-10, 10)),
               this.x,
               this.y,
               0,
               this.stats.id,
               {"reflect": this.unit}
            ));
            if(this.isProjectile)
            {
               this.removeMe();
            }
            return true;
         }

         if(pTarget.gun && pTarget.gun.reflecting)
         {
            var _loc2_diff:Number = Number(pTarget.aimRoation) - Number(UT.getRotation(pTarget.x, pTarget.y, this.x, this.y));
            if(Math.abs(_loc2_diff) < 80)
            {
               var _loc3_canReflect:Boolean =
                  Math.random() < Number(pTarget.gun.reflecting) &&
                  this.stats.typeName != "Melee" &&
                  (this.stats.typeName != "Explosive" || this.stats.id == "Thumper" || this.stats.id == "Lawnchair");

               if(_loc3_canReflect)
               {
                  if(this.extra.reflect)
                  {
                     return true;
                  }
                  var _loc4_angle:Number = Number(UT.rotBounceOff(
                     this.rotation,
                     this.x - this.xVel * BOUNCE_LOOKBACK_MULT,
                     this.y - this.yVel * BOUNCE_LOOKBACK_MULT,
                     pTarget.x,
                     pTarget.y - 20
                  ));
                  this.unit.game.bullets.push(new this.stats.cls(
                     this.unit.game,
                     pTarget,
                     _loc4_angle + Number(UT.rand(-10, 10)),
                     this.x,
                     this.y,
                     0,
                     this.stats.id,
                     {"reflect": this.unit}
                  ));
                  if(this.isProjectile)
                  {
                     this.removeMe();
                  }
                  if(this.game)
                  {
                     this.game.playScreenSound(UT.randEl([S_Reflect1, S_Reflect2, S_Reflect3]), this.x, this.y);
                     this.game.createEffect(this.x, this.y, "bulletspark");
                  }
                  return true;
               }
               this.extra.shielded = true;
            }
         }

         return false;
      }

      private function handleWallSurfaceEffect() : void
      {
         var _loc2_:uint = 0;
         var _loc2_len:uint = 0;
         var _loc1_color:String = String(this.hitObject || "");

         if(_loc1_color == "9900ff")
         {
            if(Stats_Campaign && Stats_Campaign.sn == ELEVATOR_CAMPAIGN_STAGE && this.game && this.game.hud && this.game.player && this.game.arena)
            {
               this.game.hud.gotoAndStop("idle");
               this.game.hud.setMsg(this.game.player, "It looks like the elevator's out.. I'll have to jump.", 5, true, V_Ca1_7);
               Stats_Campaign.sn = Stats_Campaign.sn + 1;
               if(this.game.player.gun && this.game.player.gun.curAmmo)
               {
                  this.game.player.gun.curAmmo.clipCur = 0;
                  this.game.player.gun.curAmmo.spareCur = 0;
               }
               this.game.arena.changeWallFrame(Stats_Campaign.sn);
               if(this.game.arena.elevator)
               {
                  this.game.arena.elevator.play();
               }
               if(this.game.arena.downarrows)
               {
                  _loc2_ = 0;
                  _loc2_len = this.game.arena.downarrows.length;
                  while(_loc2_ < _loc2_len)
                  {
                     if(this.game.arena.downarrows[_loc2_])
                     {
                        this.game.arena.downarrows[_loc2_].visible = false;
                     }
                     _loc2_++;
                  }
               }
            }
            return;
         }

         var _loc3_partCount:uint = (SD && SD.graphPart) ? uint(SD.graphPart) : 0;

         switch(_loc1_color)
         {
            case "993300":
               if(_loc3_partCount && this.game)
               {
                  this.game.createEffect(this.x, this.y, "mud_splash");
               }
               break;
            case "ffffff":
               if(_loc3_partCount && this.game)
               {
                  this.game.createEffect(this.x, this.y, "snow_splash");
               }
               break;
            case "006600":
               if(this.game)
               {
                  this.game.createEffect(this.x, this.y, "leaf_splash");
                  _loc2_ = 0;
                  while(_loc2_ < _loc3_partCount)
                  {
                     this.game.createParticle(
                        this.x + Number(UT.rand(-10, 10)),
                        this.y,
                        "leaf",
                        null,
                        "leaves",
                        "leaf" + UT.irand(1, 4)
                     );
                     _loc2_++;
                  }
               }
               break;
            default:
               break;
         }
      }

      protected function doHitEffect(param1:Boolean = false) : void
      {
         var _loc2_:uint = 0;
         if(!this.hitType)
         {
            if(!param1)
            {
               return;
            }
            this.hitType = "wall";
         }
         if(!this.stats)
         {
            return;
         }

         if(!this.extra)
         {
            this.extra = {};
         }

         var _loc1_extra:Object = this.stats.extra ? this.stats.extra : {};
         var _loc2_dmg:Number = Number(this.stats.dmg) * this.dmgMod;

         if(_loc1_extra.bounceShots)
         {
            if(this.hitType == "unit" && this.hitObject && this.hitObject.status)
            {
               this.hitObject.status.damage(_loc2_dmg, this.unit, this.stats, this.extra);
            }
            this.x -= this.xVel * 3;
            this.y -= this.yVel * 3;

            var _loc1_bouncer:Stats_Guns = (Stats_Guns && Stats_Guns.gunOb && Stats_Guns.gunOb["bouncer"])
               ? (Stats_Guns.gunOb["bouncer"] as Stats_Guns)
               : null;
            if(_loc1_bouncer && _loc1_bouncer.cls && this.unit && this.unit.game && this.unit.game.bullets && UT)
            {
               _loc2_ = 0;
               var _loc2_bounces:uint = uint(_loc1_extra.bounceShots);
               while(_loc2_ < _loc2_bounces)
               {
                  this.unit.game.bullets.push(new _loc1_bouncer.cls(
                     this.unit.game,
                     this.unit,
                     Number(UT.rand(0, 360)),
                     this.x,
                     this.y,
                     0,
                     "bouncer"
                  ));
                  _loc2_++;
               }
            }
            if(this.isProjectile)
            {
               this.removeMe();
            }
            this.applyCustomHitEffect();
            return;
         }

         var _loc3_bloodEnabled:Boolean = Boolean(SD && SD.blood);

         if(this.hitType == "unit" && this.hitObject)
         {
            var _loc3_unit:Unit = this.hitObject as Unit;
            if(_loc3_unit && this.tryReflectAgainstUnit(_loc3_unit))
            {
               return;
            }

            if(_loc3_unit && _loc3_unit.status && !_loc3_unit.status.sSpawn && this.game)
            {
               if(!this.extra.shielded && !_loc3_unit.status.shCur)
               {
                  if(_loc3_bloodEnabled)
                  {
                     this.game.createEffect(this.x, this.y, "bloodmist");
                  }
               }
               else
               {
                  this.game.createEffect(this.x, this.y, "bulletspark");
               }
            }

            if(!this.isProjectile)
            {
               this.x -= this.xVel * 0.5;
               this.y -= this.yVel * 0.5;
            }
            else
            {
               this.x -= this.xVel;
               this.y -= this.yVel;
               if(!_loc1_extra.pierce)
               {
                  this.removeMe();
               }
            }

            if(this.stats.effHit && this.game)
            {
               this.game.createEffect(this.x, this.y, this.stats.effHit);
            }
            if(this.stats.splash)
            {
               this.extra.hitX = this.x;
               this.extra.hitY = this.y;
            }
            if(_loc3_unit && _loc3_unit.status)
            {
               _loc3_unit.status.damage(_loc2_dmg, this.unit, this.stats, this.extra);
            }
         }
         else if(this.hitType == "corpse")
         {
            if(_loc3_bloodEnabled && this.game)
            {
               this.game.createEffect(this.x, this.y, "bloodmist");
            }
            if(this.isProjectile)
            {
               this.x -= this.xVel;
               this.y -= this.yVel;
               if(!_loc1_extra.pierce)
               {
                  this.removeMe();
               }
            }
            if(this.stats.effHit && this.game)
            {
               this.game.createEffect(this.x, this.y, this.stats.effHit);
            }
            if(this.stats.splash)
            {
               this.extra.hitX = this.x;
               this.extra.hitY = this.y;
            }
            if(this.game && this.game.physWorld)
            {
               this.game.physWorld.hitCorpse(this.hitObject, this.unit, this.stats, this.extra);
            }
         }
         else if(this.hitType == "wall")
         {
            if(this.isProjectile)
            {
               this.x -= this.xVel;
               this.y -= this.yVel;
               if(_loc1_extra.burrow)
               {
                  this.extra.burrowMult = 2;
                  if(this.stats.params && this.stats.params.length > 2)
                  {
                     this.yVel -= Number(this.stats.params[2]) * 0.1;
                  }
               }
               else
               {
                  this.removeMe();
               }
            }

            if(this.game)
            {
               if(_loc1_extra.burrow)
               {
                  this.game.createEffect(this.x, this.y, "mud_splash");
               }
               else if(this.stats.effHit)
               {
                  this.game.createEffect(this.x, this.y, this.stats.effHit);
               }
            }

            this.handleWallSurfaceEffect();
         }

         if(this.stats.hitSound && this.unit && this.unit.game)
         {
            this.unit.game.playScreenSound(this.stats.hitSound, this.x, this.y);
         }

         this.checkSplash();
         this.applyCustomHitEffect();
      }

      protected function hitTestAll(param1:Number = 0, param2:Number = 0, param3:Boolean = false) : *
      {
         var _loc5_:uint = 0;
         var _loc5_len:uint = 0;
         var _loc6_:uint = 0;

         if(!this.game || !this.game.arena || !this.game.arena.wall || !UT)
         {
            this.hitType = "";
            return null;
         }

         var _loc4_:uint = uint(this.game.arena.wall.getPixel32(this.x + param1, this.y + param2));
         if(!(this.extra && this.extra.ignoreAll) && !param3 && _loc4_)
         {
            var _loc1_hex:String = _loc4_.toString(16);
            if(_loc1_hex.substring(0, 2) == "ff")
            {
               this.hitType = "wall";
               return _loc1_hex.substring(2);
            }
         }

         if(this.game.units)
         {
            var _loc2_splashVal:Number = this.stats ? Number(this.stats.splash) : 0;
            var _loc3_srcX:Number = this.unit ? Number(this.unit.x) : this.x;
            var _loc4_srcTeam:* = this.unit ? this.unit.team : null;

            _loc5_ = 0;
            _loc5_len = this.game.units.length;
            while(_loc5_ < _loc5_len)
            {
               var _loc1_u:Unit = this.game.units[_loc5_] as Unit;
               if(_loc1_u && _loc1_u != this.unit && !_loc1_u.dead && (!_loc1_u.status || !_loc1_u.status.sBlur))
               {
                  if(!(_loc4_srcTeam && _loc4_srcTeam == _loc1_u.team))
                  {
                     _loc6_ = 0;
                     var _loc5_isCrouch:Boolean = Boolean(_loc1_u.mov && _loc1_u.mov.crouching);

                     if(_loc5_isCrouch)
                     {
                        if(!UT.inBox(this.x, this.y, _loc1_u.x - 13, _loc1_u.y - 44, 26, 44))
                        {
                           _loc5_++;
                           continue;
                        }
                        _loc6_ = !UT.inBox(this.x, this.y, _loc1_u.x - 13, _loc1_u.y - 28, 26, 28) ? 2 : 1;
                     }
                     else
                     {
                        if(!UT.inBox(this.x, this.y, _loc1_u.x - 13, _loc1_u.y - 66, 26, 66))
                        {
                           _loc5_++;
                           continue;
                        }
                        _loc6_ = !UT.inBox(this.x, this.y, _loc1_u.x - 13, _loc1_u.y - 44, 26, 44) ? 2 : 1;
                     }

                     if(_loc6_ == 1)
                     {
                        this.hitType = "unit";
                        if(_loc2_splashVal >= SPLASH_DIRECT_THRESHOLD && this.extra)
                        {
                           this.extra.splashDirect = true;
                        }
                        return _loc1_u;
                     }

                     if(_loc6_ == 2)
                     {
                        var _loc6_dirSign:Number = Number(UT.getPosNegSign(_loc3_srcX - _loc1_u.x));
                        var _loc7_scaleX:Number = _loc1_u.MC ? Number(_loc1_u.MC.scaleX) : 1;
                        if(this.extra)
                        {
                           if(_loc6_dirSign != _loc7_scaleX)
                           {
                              this.extra.assassin = 1.5;
                           }
                           this.extra.headMult = 1.5;
                           if(_loc2_splashVal >= SPLASH_DIRECT_THRESHOLD)
                           {
                              this.extra.splashDirect = true;
                           }
                        }
                        this.hitType = "unit";
                        return _loc1_u;
                     }
                  }
               }
               _loc5_++;
            }
         }

         if(this.game.physWorld && this.game.physWorld.actors)
         {
            _loc5_ = 0;
            _loc5_len = this.game.physWorld.actors.length;
            while(_loc5_ < _loc5_len)
            {
               var _loc1_actor:* = this.game.physWorld.actors[_loc5_];
               if(_loc1_actor && _loc1_actor.rdBody && _loc1_actor.rdBody.GetDefinition)
               {
                  var _loc2_def:* = _loc1_actor.rdBody.GetDefinition();
                  if(_loc2_def && _loc2_def.userData)
                  {
                     if(Number(UT.getDist(this.x, this.y, _loc2_def.userData.x, _loc2_def.userData.y)) < CORPSE_HIT_RADIUS)
                     {
                        this.hitType = "corpse";
                        return _loc1_actor;
                     }
                  }
               }
               _loc5_++;
            }
         }

         this.hitType = "";
         return null;
      }

      protected function hitTestWall(param1:Number = 0, param2:Number = 0) : Boolean
      {
         if(!this.game || !this.game.arena || !this.game.arena.wall)
         {
            return false;
         }
         var _loc3_:uint = uint(this.game.arena.wall.getPixel32(this.x + param1, this.y + param2));
         return Boolean(_loc3_) && _loc3_.toString(16).substring(0, 2) == "ff";
      }

      protected function checkSplash() : void
      {
         if(!this.stats || !this.stats.splash || !this.game || !this.game.units || !this.game.arena || !this.game.arena.wall || !UT)
         {
            return;
         }

         var _loc1_splashRadius:Number = Number(this.stats.splash);
         var _loc2_:Number = NaN;
         var _loc3_:uint = 0;
         var _loc1_:uint = 0;
         var _loc1_len:uint = this.game.units.length;

         while(_loc1_ < _loc1_len)
         {
            var _loc2_u:Unit = this.game.units[_loc1_] as Unit;
            if(_loc2_u && !_loc2_u.dead && !(this.hitType == "unit" && this.hitObject == _loc2_u))
            {
               if(Number(UT.getDist(this.x, this.y, _loc2_u.x, _loc2_u.y - 45)) < _loc1_splashRadius)
               {
                  _loc2_ = Number(UT.getRotation(this.x, this.y, _loc2_u.x, _loc2_u.y - 45));
                  var _loc3_testX:Number = this.x + Number(UT.xMoveToRot(_loc2_, 10));
                  var _loc4_testY:Number = this.y + Number(UT.yMoveToRot(_loc2_, 10));
                  _loc3_ = uint(this.game.arena.wall.getPixel32(_loc3_testX, _loc4_testY));

                  if(!(Boolean(_loc3_) && _loc3_.toString(16).substring(0, 2) == "ff"))
                  {
                     var _loc5_splashExtra:Object = this.buildSplashExtra(_loc1_splashRadius);
                     if(_loc2_u.status)
                     {
                        _loc2_u.status.damage(Number(this.stats.dmg), this.unit, this.stats, _loc5_splashExtra);
                     }
                  }
               }
            }
            _loc1_++;
         }

         this.applyCustomSplashCheck(_loc1_splashRadius);
      }

      private function buildSplashExtra(pSplashRadius:Number) : Object
      {
         var _loc1_:Object = {};
         if(this.extra)
         {
            _loc1_.corpseStick = this.extra.corpseStick;
            _loc1_.reflect = this.extra.reflect;
         }
         if(pSplashRadius > 0 && pSplashRadius < SPLASH_DIRECT_THRESHOLD)
         {
            _loc1_.splashIndirect = true;
         }
         _loc1_.hitX = this.x;
         _loc1_.hitY = this.y;
         _loc1_.splashMult = this.stats ? this.stats.splashMult : 1;
         return _loc1_;
      }

      protected function removeMe() : void
      {
         this.remove = true;
      }

      protected function cleanExtra() : void
      {
         var _loc1_:Object = {};
         if(this.extra)
         {
            _loc1_.corpseStick = this.extra.corpseStick;
            _loc1_.reflect = this.extra.reflect;
         }
         this.extra = _loc1_;
      }
   }
}