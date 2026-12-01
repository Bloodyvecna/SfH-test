package
{
   import flash.display.MovieClip;
   
   public class Guns
   {
      private static const RECOIL_RECOVERY_PER_FRAME:Number = 0.05;
      private static const RECOIL_KICK_STEP:Number = 0.3;
      private static const RECOIL_MAX_MULT:Number = 1.7;
      private static const SWAP_COOLDOWN_FRAMES:uint = 8;
      
      private var unit:Unit;
      private var hud:Hud;
      private var shootDelay:uint;
      private var shotPressed:Boolean;
      private var swapCooldown:uint;
      
      public var reloading:Boolean;
      public var reflecting:Number = 0;
      public var curFrame:String;
      public var dynRecoil:Number = 0;
      public var dynRecoilMod:Number = 0;
      public var primary:Stats_Guns;
      private var secondary:Stats_Guns;
      public var curGun:Stats_Guns;
      private var primaryAmmo:Object;
      private var secondaryAmmo:Object;
      public var curAmmo:Object;
      private var soundFrames:uint = 0;
      
      public function Guns(param1:Unit)
      {
         super();
         this.unit = param1;
         if (this.unit && this.unit.human && this.unit.game)
         {
            this.hud = this.unit.game.hud;
         }
         this.primaryAmmo = this.createEmptyAmmoState();
         this.secondaryAmmo = this.createEmptyAmmoState();
         this.curAmmo = this.primaryAmmo;
      }
      
      private function createEmptyAmmoState() : Object
      {
         return {
            "total": 0,
            "clipCur": 0,
            "clipMax": 1,
            "spareCur": 0,
            "spareMax": 0
         };
      }
      
      private function resolveGun(param1:String) : Stats_Guns
      {
         if (!Stats_Guns.gunOb)
         {
            return null;
         }
         if (param1 && Stats_Guns.gunOb[param1])
         {
            return Stats_Guns.gunOb[param1] as Stats_Guns;
         }
         return (Stats_Guns.gunOb["none"] as Stats_Guns) || null;
      }
      
      private function buildAmmoForGun(param1:Stats_Guns, param2:Boolean) : Object
      {
         var _loc3_:Object = this.createEmptyAmmoState();
         if (!param1 || !this.unit || !this.unit.unitInfo)
         {
            return _loc3_;
         }
         var _loc4_:Number = this.unit.unitInfo.amm != null ? Number(this.unit.unitInfo.amm) : 1;
         var _loc5_:uint = param1.clipSize ? uint(param1.clipSize) : 1;
         var _loc6_:Number = param1.clipSpare != null ? Number(param1.clipSpare) : 0;
         _loc3_.total = Math.max(0, Math.ceil(_loc5_ * (_loc6_ + 1) * _loc4_));
         var _loc7_:Boolean = Boolean(param2 && this.unit.unitInfo.skill && this.unit.unitInfo.skill.id == "clip" && param1.typeName == "Machine Gun");
         if (_loc7_)
         {
            _loc3_.clipMax = Math.min(2, Math.max(1, _loc5_));
            _loc3_.clipCur = _loc3_.clipMax;
            _loc3_.spareMax = _loc3_.total;
            _loc3_.spareCur = _loc3_.spareMax;
         }
         else
         {
            _loc3_.clipMax = _loc5_;
            _loc3_.clipCur = _loc3_.clipMax;
            _loc3_.spareMax = Math.max(0, int(_loc3_.total) - int(_loc3_.clipMax));
            _loc3_.spareCur = _loc3_.spareMax;
         }
         return _loc3_;
      }
      
      public function setGuns(param1:String, param2:String) : void
      {
         if (!this.unit)
         {
            return;
         }
         this.primary = this.resolveGun(param1);
         this.secondary = this.resolveGun(param2);
         this.primaryAmmo = this.buildAmmoForGun(this.primary, true);
         this.secondaryAmmo = this.buildAmmoForGun(this.secondary, false);
         if (!this.unit.human)
         {
            if (this.primary && this.primary.typeName == "Shield" || this.secondary && this.secondary.type == 0)
            {
               this.secondaryAmmo.spareMax = 999999;
               this.secondaryAmmo.spareCur = 999999;
            }
         }
         if (this.unit.MC)
         {
            if (this.primary && this.unit.MC.gun)
            {
               this.unit.MC.gun.gotoAndStop(this.primary.sprite);
            }
            if (this.secondary && this.unit.MC.legup1 && this.unit.MC.legup1.gun)
            {
               this.unit.MC.legup1.gun.gotoAndStop(this.secondary.sprite);
            }
         }
         this.reset();
      }
      
      public function setShield(param1:MovieClip) : void
      {
         if (!param1 || !this.unit)
         {
            return;
         }
         if (this.primary && this.primary.typeName == "Shield")
         {
            param1.gotoAndStop(this.primary.sprite + (!this.reflecting ? "" : "b"));
         }
         if (this.unit.hasFlag)
         {
            param1.gotoAndStop("flag" + this.unit.hasFlag.team);
         }
      }
      
      public function setShieldPos() : void
      {
         if (!this.primary || this.primary.typeName != "Shield" || this.reloading || this.shootDelay)
         {
            return;
         }
         this.setFrame("idle");
      }
      
      public function reset() : void
      {
         this.reflecting = 0;
         this.shootDelay = 0;
         this.swapCooldown = 0;
         this.reloading = false;
         this.curGun = null;
         this.swapGuns();
         if (this.unit && this.unit.unitInfo && this.unit.unitInfo.extra && this.unit.unitInfo.extra.forcePistol)
         {
            this.swapGuns();
         }
      }
      
      private function syncHudAmmo() : void
      {
         if (this.hud && this.curGun && this.curAmmo)
         {
            this.hud.setAmmoImage(
               this.curAmmo.clipCur,
               this.curAmmo.clipMax,
               this.curGun.effHudBullet,
               this.curAmmo.spareCur
            );
         }
      }
      
      public function swapGuns() : void
      {
         if (!this.unit)
         {
            return;
         }
         if (this.swapCooldown > 0 && this.curGun != null)
         {
            return;
         }
         var _loc1_:Boolean = Boolean(this.unit.hasFlag) || this.primary && this.primary.typeName == "Shield";
         if (_loc1_)
         {
            this.curGun = this.primary || this.secondary;
            this.curAmmo = this.curGun == this.secondary ? this.secondaryAmmo : this.primaryAmmo;
         }
         else if (this.curGun == this.primary && this.secondary)
         {
            this.curGun = this.secondary;
            this.curAmmo = this.secondaryAmmo;
         }
         else if (this.primary)
         {
            this.curGun = this.primary;
            this.curAmmo = this.primaryAmmo;
         }
         else
         {
            this.curGun = this.secondary;
            this.curAmmo = this.secondaryAmmo;
         }
         if (!this.curGun)
         {
            return;
         }
         if (this.unit.MC)
         {
            if (this.unit.MC.gun)
            {
               this.unit.MC.gun.visible = Boolean(this.unit.hasFlag) || !this.primary || this.primary.typeName != "Shield";
            }
            if (this.unit.MC.legup1 && this.unit.MC.legup1.gun)
            {
               this.unit.MC.legup1.gun.visible = false;
            }
            if (this.unit.MC.arm1 && this.unit.MC.arm1.gun)
            {
               this.unit.MC.arm1.gun.gotoAndStop(this.curGun.sprite);
            }
         }
         this.dynRecoil = Number(this.curGun.recoil) || 0;
         this.setFrame("idle");
         if (this.unit.mDown)
         {
            this.shotPressed = true;
         }
         if (this.hud)
         {
            if (this.hud.setGuns)
            {
               this.hud.setGuns(this.curGun, this.curGun == this.primary ? this.secondary : this.primary);
            }
            if (this.unit.game && this.unit.game.arena)
            {
               var _loc2_:* = this.curGun.extra ? this.curGun.extra.vision : null;
               if (!_loc2_)
               {
                  this.unit.game.arena.setFocus(this.unit, true);
               }
               else
               {
                  this.unit.game.arena.setFocus(this.unit, true, _loc2_);
               }
            }
            this.syncHudAmmo();
         }
         this.swapCooldown = SWAP_COOLDOWN_FRAMES;
         this.reloading = false;
         this.checkReload();
      }
      
      public function addAmmo(param1:Number, param2:Boolean = true) : void
      {
         if (this.primaryAmmo)
         {
            this.primaryAmmo.spareCur = Math.min(
               this.primaryAmmo.spareMax,
               this.primaryAmmo.spareCur + int(this.primaryAmmo.spareMax * param1)
            );
         }
         if (this.secondaryAmmo)
         {
            this.secondaryAmmo.spareCur = Math.min(
               this.secondaryAmmo.spareMax,
               this.secondaryAmmo.spareCur + int(this.secondaryAmmo.spareMax * param1)
            );
         }
         this.syncHudAmmo();
         if (param2 && this.unit && this.unit.game)
         {
            this.unit.game.createEffect(this.unit.x, this.unit.y - 40, "ammoPickup");
         }
         this.checkReload();
      }
      
      private function updateRecoil() : void
      {
         if (!this.curGun || !this.unit)
         {
            return;
         }
         var _loc1_:Number = Number(this.curGun.recoil) || 0;
         if (this.dynRecoil > _loc1_)
         {
            this.dynRecoil = Math.max(_loc1_, this.dynRecoil - RECOIL_RECOVERY_PER_FRAME);
         }
         if (!this.reflecting)
         {
            if (!this.unit.mov || !this.unit.mov.crouching)
            {
               if (!this.unit.mov || !this.unit.mov.jumping)
               {
                  this.dynRecoilMod = !this.unit.mov || !this.unit.mov.xVel ? this.dynRecoil : this.dynRecoil * 1.1;
               }
               else
               {
                  this.dynRecoilMod = this.dynRecoil * 1.2;
               }
            }
            else
            {
               this.dynRecoilMod = this.dynRecoil * 0.6;
            }
         }
         else
         {
            this.dynRecoilMod = this.dynRecoil * 2;
         }
         var _loc2_:Number = this.unit.unitInfo && this.unit.unitInfo.aim != null ? Number(this.unit.unitInfo.aim) : 1;
         if (!this.reflecting)
         {
            this.dynRecoilMod *= 2 - _loc2_;
         }
         else
         {
            this.dynRecoilMod *= 2 - _loc2_ * 0.5;
         }
      }
      
      public function EnterFrame() : void
      {
         if (this.shootDelay > 0)
         {
            --this.shootDelay;
         }
         if (this.swapCooldown > 0)
         {
            --this.swapCooldown;
         }
         if (this.soundFrames > 0)
         {
            --this.soundFrames;
         }
         this.updateRecoil();
      }
      
      public function resetFrame() : void
      {
         if (!this.curGun || !this.unit || !this.unit.MC)
         {
            return;
         }
         if (this.unit.MC.arm1)
         {
            this.unit.MC.arm1.gotoAndStop(this.curGun.frameIdle);
         }
         if (this.unit.MC.arm2)
         {
            this.unit.MC.arm2.gotoAndStop(this.curGun.frameIdle);
         }
      }
      
      public function setFrame(param1:String) : void
      {
         if (!this.curGun || !this.unit || !this.unit.MC)
         {
            return;
         }
         this.curFrame = param1;
         var _loc2_:String = String(this.curGun.frameIdle || "idle");
         switch (param1)
         {
            case "idle":
               _loc2_ = String(this.curGun.frameIdle || "idle");
               break;
            case "fire":
               _loc2_ = String(this.curGun.frameFire || _loc2_);
               break;
            case "reload":
               _loc2_ = String(this.curGun.frameReload || _loc2_);
               break;
         }
         if (!this.unit.hasFlag)
         {
            if (this.primary && this.primary.typeName == "Shield")
            {
               if (!this.unit.mov || !this.unit.mov.crouching)
               {
                  _loc2_ = "shield";
                  this.reflecting = 0;
               }
               else
               {
                  _loc2_ = "shieldCrouch";
                  this.reflecting = Number(this.primary.extra ? this.primary.extra.reflect : 0) || 0;
               }
            }
         }
         else
         {
            _loc2_ = "shield";
            this.reflecting = 0;
         }
         switch (param1)
         {
            case "idle":
               if (this.unit.MC.arm1)
               {
                  this.unit.MC.arm1.gotoAndStop(_loc2_);
               }
               if (this.unit.MC.arm2)
               {
                  this.unit.MC.arm2.gotoAndStop(_loc2_);
               }
               break;
            case "fire":
            case "reload":
               var _loc3_:String = _loc2_ + "_" + param1;
               if (this.unit.MC.arm1)
               {
                  this.unit.MC.arm1.gotoAndPlay(_loc3_);
               }
               if (this.unit.MC.arm2)
               {
                  this.unit.MC.arm2.gotoAndPlay(_loc3_);
               }
               break;
         }
      }
      
      public function changeGun(param1:String) : void
      {
         var _loc2_:Stats_Guns = this.resolveGun(param1);
         if (!_loc2_ || !this.unit)
         {
            return;
         }
         this.curGun = _loc2_;
         if (this.unit.MC)
         {
            if (this.unit.MC.arm1)
            {
               this.unit.MC.arm1.gotoAndStop(this.curGun.frameIdle);
               if (this.unit.MC.arm1.gun)
               {
                  this.unit.MC.arm1.gun.gotoAndStop(this.curGun.id);
               }
            }
            if (this.unit.MC.arm2)
            {
               this.unit.MC.arm2.gotoAndStop(this.curGun.frameIdle);
            }
         }
         if (this.unit.mDown)
         {
            this.shotPressed = true;
         }
         this.dynRecoil = Number(this.curGun.recoil) || 0;
         this.reloading = false;
         this.checkReload();
      }
      
      public function releaseMouse() : void
      {
         this.shotPressed = false;
      }
      
      private function consumeAmmo() : void
      {
         var _loc1_:Boolean = Boolean(this.curGun && this.curGun.extra && this.curGun.extra.noAmmo) || MatchSettings.useMod == "ammo";
         if (_loc1_ || !this.curAmmo)
         {
            return;
         }
         var _loc2_:Boolean = Boolean(this.unit && this.unit.unitInfo && this.unit.unitInfo.skill && this.unit.unitInfo.skill.id == "clip" && this.curGun && this.curGun.typeName == "Machine Gun");
         if (!_loc2_)
         {
            if (this.curAmmo.clipCur > 0)
            {
               --this.curAmmo.clipCur;
            }
         }
         else if (this.curAmmo.spareCur > 0)
         {
            --this.curAmmo.spareCur;
         }
      }
      
      public function shoot() : void
      {
         if (!this.unit || !this.curGun || !this.curAmmo)
         {
            return;
         }
         if (this.shootDelay || this.shotPressed || this.reloading)
         {
            return;
         }
         var _loc1_:Boolean = Boolean(this.unit.unitInfo && this.unit.unitInfo.skill && this.unit.unitInfo.skill.id == "clip" && this.curGun.typeName == "Machine Gun" && !this.curAmmo.spareCur);
         if (!this.curAmmo.clipCur || _loc1_)
         {
            if (this.unit.game)
            {
               this.unit.game.playScreenSound(S_GunClick, this.unit.x, this.unit.y);
            }
            this.checkReload();
            return;
         }
         if (this.curGun.extra && this.curGun.extra.noShoot)
         {
            return;
         }
         if (this.unit.status)
         {
            this.unit.status.setStealthDelay();
         }
         if (!this.curGun.autoFire && this.unit.human)
         {
            this.shotPressed = true;
         }
         this.setFrame("fire");
         this.makeBullet(this.curGun);
         if (this.curGun.extra && this.curGun.extra.extraShots)
         {
            var _loc2_:uint = 0;
            var _loc3_:uint = uint(this.curGun.extra.extraShots);
            while (_loc2_ < _loc3_)
            {
               this.makeBullet(this.curGun);
               _loc2_++;
            }
         }
         if (this.curGun.shotSound && this.unit.game)
         {
            var _loc4_:uint = this.curGun.extra && this.curGun.extra.soundFrames ? uint(this.curGun.extra.soundFrames) : 0;
            if (!_loc4_)
            {
               this.unit.game.playScreenSound(this.curGun.shotSound, this.unit.x, this.unit.y);
            }
            else if (!this.soundFrames)
            {
               this.unit.game.playScreenSound(this.curGun.shotSound, this.unit.x, this.unit.y);
               this.soundFrames = _loc4_;
            }
         }
         if (this.curGun.effShell && SD.graphPart && this.unit.game && this.unit.MC && this.unit.MC.arm1)
         {
            this.unit.game.createParticle(
               this.unit.x + UT.xMoveToRot(this.unit.aimRoation, 28),
               this.unit.y + this.unit.MC.arm1.y + UT.yMoveToRot(this.unit.aimRoation, 28),
               "shell",
               0,
               {
                  "rot": this.unit.aimRoation,
                  "flip": this.unit.MC.scaleX
               },
               "shell",
               this.curGun.effShell
            );
         }
         var _loc5_:Boolean = SD.graphPart == 2 || SD.graphPart == 1 && Boolean(this.unit.human);
         if (_loc5_ && this.unit.MCfilters)
         {
            this.unit.MCfilters.push(
               new BevelFilter(7, this.unit.aimRoation + 90, Math.random() >= 0.5 ? 16777113 : 16777164, 1, 0, 0.5, 10, 10, 1, 1)
            );
         }
         this.shootDelay = Math.max(1, uint(Number(this.curGun.shootDelay) * 30));
         this.consumeAmmo();
         var _loc6_:Number = Number(this.curGun.recoil) || 0;
         if (this.hud)
         {
            this.syncHudAmmo();
            if (this.unit.game && this.unit.game.arena)
            {
               this.unit.game.arena.setShake(2, 2);
            }
            if (this.dynRecoil < _loc6_ * RECOIL_MAX_MULT)
            {
               this.dynRecoil += RECOIL_KICK_STEP;
            }
         }
         this.checkReload();
      }
      
      public function makeBullet(param1:Stats_Guns) : void
      {
         if (!param1 || !param1.cls || !this.unit || !this.unit.game || !this.unit.game.bullets || !this.unit.MC || !this.unit.MC.arm1)
         {
            return;
         }
         var _loc2_:Number = Number(this.unit.aimRoation) + UT.rand(-this.dynRecoil, this.dynRecoilMod);
         var _loc3_:Number = this.unit.x + this.unit.MC.rotation * 1.2;
         var _loc4_:Number = this.unit.y + this.unit.MC.arm1.y;
         this.unit.game.bullets.push(new param1.cls(this.unit.game, this.unit, _loc2_, _loc3_, _loc4_, param1.xOff, param1.id));
      }
      
      public function reloaded() : void
      {
         this.reloading = false;
         this.setFrame("idle");
         if (!this.curAmmo)
         {
            return;
         }
         var _loc1_:int = int(this.curAmmo.clipMax) - int(this.curAmmo.clipCur);
         if (_loc1_ > 0)
         {
            if (int(this.curAmmo.spareCur) >= _loc1_)
            {
               this.curAmmo.clipCur = this.curAmmo.clipMax;
               if (MatchSettings.useMod != "clips")
               {
                  this.curAmmo.spareCur = Math.max(0, int(this.curAmmo.spareCur) - _loc1_);
               }
            }
            else
            {
               this.curAmmo.clipCur = int(this.curAmmo.clipCur) + Math.max(0, int(this.curAmmo.spareCur));
               if (MatchSettings.useMod != "clips")
               {
                  this.curAmmo.spareCur = 0;
               }
            }
         }
         this.syncHudAmmo();
      }
      
      public function manualReload() : void
      {
         if (!this.curAmmo || !this.curGun)
         {
            return;
         }
         if (this.curAmmo.clipCur == this.curAmmo.clipMax || !this.curAmmo.spareCur)
         {
            return;
         }
         if (this.reloading || this.shootDelay)
         {
            return;
         }
         if (this.curGun.extra && this.curGun.extra.noShoot)
         {
            return;
         }
         this.checkReload(true);
      }
      
      public function checkReload(param1:Boolean = false) : void
      {
         if (!this.curGun || !this.curAmmo || !this.unit)
         {
            return;
         }
         if (this.curGun.extra && this.curGun.extra.noShoot)
         {
            return;
         }
         if (!this.unit.human && !this.curAmmo.clipCur && !this.curAmmo.spareCur)
         {
            this.swapGuns();
            return;
         }
         var _loc2_:Boolean = !param1 && (Boolean(this.curAmmo.clipCur) || !this.curAmmo.spareCur);
         if (!_loc2_)
         {
            this.setFrame("reload");
            this.reloading = true;
         }
      }
   }
}