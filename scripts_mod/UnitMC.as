package
{
   import flash.display.MovieClip;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol669")]
   public class UnitMC extends MovieClip
   {
      public var body:MovieClip;
      public var legup2:MovieClip;
      public var foot1:MovieClip;
      public var headhold:MovieClip;
      public var foot2:MovieClip;
      public var gun:MovieClip;
      public var arm1:MovieClip;
      public var arm2:MovieClip;
      public var head:MovieClip;
      public var arm1hold:MovieClip;
      public var leglow1:MovieClip;
      public var leglow2:MovieClip;
      public var legup1:MovieClip;
      
      private var unit:Unit;
      private var curAnim:String = "";
      public var curSkin:uint = 1;
      
      public function UnitMC(param1:Unit)
      {
         super();
         this.unit = param1;
         addFrameScript(
            0, this.frame1,
            19, this.frame20,
            37, this.frame38,
            56, this.frame57,
            74, this.frame75,
            93, this.frame94,
            117, this.frame118,
            141, this.frame142,
            165, this.frame166,
            189, this.frame190,
            207, this.frame208,
            263, this.frame264,
            278, this.frame279,
            289, this.frame290,
            300, this.frame301,
            304, this.frame305,
            320, this.frame321,
            353, this.frame354,
            386, this.frame387,
            390, this.frame391,
            395, this.frame396,
            407, this.frame408,
            448, this.frame449
         );
         if (this.headhold)
         {
            this.headhold.visible = false;
         }
         if (this.arm1hold)
         {
            this.arm1hold.visible = false;
         }
         this.onUnitMCInit();
      }
      
      protected function onUnitMCInit() : void
      {
      }
      
      protected function onUnitMCTick() : void
      {
      }
      
      protected function onSkinApplied(pSkin:uint) : void
      {
      }
      
      public function EnterFrame() : void
      {
         if (this.head && this.headhold)
         {
            this.head.x = this.headhold.x;
            this.head.y = this.headhold.y;
         }
         if (this.arm1hold)
         {
            if (this.arm1)
            {
               this.arm1.x = this.arm1hold.x;
               this.arm1.y = this.arm1hold.y;
            }
            if (this.arm2)
            {
               this.arm2.x = this.arm1hold.x;
               this.arm2.y = this.arm1hold.y;
            }
         }
         this.onUnitMCTick();
      }
      
      public function doneShoot() : void
      {
         if (this.unit && this.unit.gun && this.unit.gun.setFrame)
         {
            this.unit.gun.setFrame("idle");
         }
      }
      
      public function doneReload() : void
      {
         if (this.unit && this.unit.gun)
         {
            if (this.unit.gun.setFrame)
            {
               this.unit.gun.setFrame("idle");
            }
            if (this.unit.gun.reloaded)
            {
               this.unit.gun.reloaded();
            }
         }
      }
      
      public function reloadSound() : void
      {
         if (!this.unit || !this.unit.gun || !this.unit.gun.curGun || !this.unit.game || !this.unit.game.playScreenSound)
         {
            return;
         }
         var _loc1_reloadType:String = String(this.unit.gun.curGun.frameReload);
         var _loc2_ux:Number = Number(this.unit.x);
         var _loc3_uy:Number = Number(this.unit.y);
         switch (_loc1_reloadType)
         {
            case "pistol":
            case "mpistol":
            case "shield":
            case "shieldCrouch":
               this.unit.game.playScreenSound(S_PistolReload, _loc2_ux, _loc3_uy, true);
               break;
            case "magnum":
               this.unit.game.playScreenSound(S_MagnumReload, _loc2_ux, _loc3_uy, true);
               break;
            case "rifle":
               this.unit.game.playScreenSound(S_RifleReload, _loc2_ux, _loc3_uy, true);
               break;
            case "shotgun":
               this.unit.game.playScreenSound(S_ShotgunReload, _loc2_ux, _loc3_uy, true);
               break;
            case "heavy":
               this.unit.game.playScreenSound(S_HeavyReload, _loc2_ux, _loc3_uy, true);
               break;
            case "sniper":
               this.unit.game.playScreenSound(S_SniperReload, _loc2_ux, _loc3_uy, true);
               break;
            case "rocket":
               this.unit.game.playScreenSound(S_RocketReload, _loc2_ux, _loc3_uy, true);
               break;
            case "launcher":
               this.unit.game.playScreenSound(S_LauncherReload, _loc2_ux, _loc3_uy, true);
               break;
            case "bullpup":
               this.unit.game.playScreenSound(S_BulpupReload, _loc2_ux, _loc3_uy, true);
               break;
         }
      }
      
      public function setUnitVar(param1:String, param2:*) : void
      {
         if (this.unit && param1)
         {
            this.unit[param1] = param2;
         }
      }
      
      public function setUnitObVar(param1:String, param2:String, param3:*) : void
      {
         if (this.unit && param1 && param2 && this.unit[param1])
         {
            this.unit[param1][param2] = param3;
         }
      }
      
      public function setShield(param1:MovieClip) : void
      {
         if (this.unit && this.unit.gun && this.unit.gun.setShield)
         {
            this.unit.gun.setShield(param1);
         }
      }
      
      public function getWeaponID() : String
      {
         if (this.unit && this.unit.gun && this.unit.gun.curGun)
         {
            return String(this.unit.gun.curGun.sprite);
         }
         return "";
      }
      
      private function resolveTransition(pTargetAnim:String) : String
      {
         if (this.curAnim == pTargetAnim)
         {
            return null;
         }
         if (this.curAnim == "climbsmall" || this.curAnim == "climbbig" || this.curAnim == "landhard" || this.curAnim == "slide")
         {
            return null;
         }
         if ((this.curAnim == "jump" || this.curAnim == "tuck") && pTargetAnim == "fall")
         {
            return null;
         }
         if (this.curAnim == "land" && pTargetAnim == "idle")
         {
            return null;
         }
         var _loc1_runType:String = this.unit && this.unit.unitInfo ? String(this.unit.unitInfo.runType) : "";
         var _loc2_runAnim:String = "run" + _loc1_runType;
         var _loc3_runBackAnim:String = "runback" + _loc1_runType;
         var _loc4_landRunAnim:String = "landrun" + _loc1_runType;
         var _loc5_landRunBackAnim:String = "landrunback" + _loc1_runType;
         if (this.curAnim == _loc4_landRunAnim && pTargetAnim == _loc2_runAnim)
         {
            return null;
         }
         if (this.curAnim == _loc5_landRunBackAnim && pTargetAnim == _loc3_runBackAnim)
         {
            return null;
         }
         if (pTargetAnim == "duck")
         {
            if (this.curAnim == "duckloop")
            {
               return null;
            }
            if (this.curAnim == "duckrun" || this.curAnim == "duckrunback")
            {
               return "duckloop";
            }
            if (this.curAnim == _loc3_runBackAnim)
            {
               return "duck";
            }
         }
         if (this.curAnim == "duck" && pTargetAnim == "idle")
         {
            return "getup";
         }
         if (pTargetAnim == "duckrun")
         {
            if (this.curAnim == _loc2_runAnim || this.curAnim == _loc4_landRunAnim)
            {
               return "slide";
            }
            if (this.curAnim == "duck")
            {
               return null;
            }
         }
         if (pTargetAnim == "duckrunback")
         {
            if (this.curAnim == _loc3_runBackAnim)
            {
               return "duck";
            }
            if (this.curAnim == "duck")
            {
               return null;
            }
         }
         if (this.curAnim == "duckrun" && pTargetAnim == _loc2_runAnim)
         {
            return "getup";
         }
         if (this.curAnim == "duckrunback" && pTargetAnim == _loc3_runBackAnim)
         {
            return "getup";
         }
         if (this.curAnim == "getup" && (pTargetAnim == _loc2_runAnim || pTargetAnim == _loc3_runBackAnim))
         {
            return null;
         }
         if (this.curAnim == "duckloop" && pTargetAnim == "idle")
         {
            return "getup";
         }
         if (this.curAnim == "getup" && pTargetAnim == "idle")
         {
            return null;
         }
         return pTargetAnim;
      }
      
      public function goto(param1:String, param2:Boolean = false) : void
      {
         var _loc1_nextAnim:String = param1;
         if (!param2)
         {
            _loc1_nextAnim = this.resolveTransition(param1);
            if (!_loc1_nextAnim)
            {
               return;
            }
         }
         this.curAnim = _loc1_nextAnim;
         gotoAndPlay(this.curAnim);
      }
      
      public function setSkin(param1:uint) : void
      {
         this.curSkin = param1;
         this.setPart(this.head, this.curSkin);
         this.setPart(this.body, this.curSkin);
         if (this.arm1)
         {
            this.setPart(this.arm1.arm2up as MovieClip, this.curSkin);
            this.setPart(this.arm1.arm2low as MovieClip, this.curSkin);
            this.setPart(this.arm1.hand2 as MovieClip, this.curSkin);
         }
         if (this.arm2)
         {
            this.setPart(this.arm2.arm1up as MovieClip, this.curSkin);
            this.setPart(this.arm2.arm1low as MovieClip, this.curSkin);
            this.setPart(this.arm2.hand1 as MovieClip, this.curSkin);
         }
         this.setPart(this.legup1, this.curSkin);
         this.setPart(this.legup2, this.curSkin);
         if (this.legup2 && this.legup2.gun)
         {
            this.legup2.gun.visible = false;
         }
         this.setPart(this.leglow1, this.curSkin);
         this.setPart(this.leglow2, this.curSkin);
         this.setPart(this.foot1, this.curSkin);
         this.setPart(this.foot2, this.curSkin);
         this.onSkinApplied(this.curSkin);
      }
      
      public function setPart(param1:MovieClip, param2:uint) : void
      {
         if (param1 && param1.gotoAndStop)
         {
            param1.gotoAndStop(param2);
         }
      }
      
      internal function frame1() : *
      {
         this.goto("idle", true);
      }
      
      internal function frame20() : *
      {
         this.goto("idle", true);
      }
      
      internal function frame38() : *
      {
         this.goto("run1", true);
      }
      
      internal function frame57() : *
      {
         this.goto("run1", true);
      }
      
      internal function frame75() : *
      {
         this.goto("runback1", true);
      }
      
      internal function frame94() : *
      {
         this.goto("runback1", true);
      }
      
      internal function frame118() : *
      {
         this.goto("run2", true);
      }
      
      internal function frame142() : *
      {
         this.goto("run2", true);
      }
      
      internal function frame166() : *
      {
         this.goto("runback2", true);
      }
      
      internal function frame190() : *
      {
         this.goto("runback2", true);
      }
      
      internal function frame208() : *
      {
         this.goto("fall");
      }
      
      internal function frame264() : *
      {
         gotoAndPlay("fallloop");
      }
      
      internal function frame279() : *
      {
         this.goto("idle", true);
      }
      
      internal function frame290() : *
      {
         stop();
      }
      
      internal function frame301() : *
      {
         this.goto("duckloop", true);
      }
      
      internal function frame305() : *
      {
         this.goto("duckloop");
      }
      
      internal function frame321() : *
      {
         this.goto("duckloop", true);
      }
      
      internal function frame354() : *
      {
         this.goto("duckrun", true);
      }
      
      internal function frame387() : *
      {
         this.goto("duckrunback", true);
      }
      
      internal function frame391() : *
      {
         this.goto("idle", true);
      }
      
      internal function frame396() : *
      {
         this.setUnitObVar("mov", "climb", 0);
         this.goto("idle", true);
      }
      
      internal function frame408() : *
      {
         this.setUnitObVar("mov", "climb", 0);
         this.goto("idle", true);
      }
      
      internal function frame449() : *
      {
         this.setUnitObVar("mov", "landHard", false);
         this.goto("idle", true);
      }
   }
}