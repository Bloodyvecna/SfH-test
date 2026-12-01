package
{
   import flash.display.MovieClip;
   import flash.text.TextField;

   [Embed(source="/_assets/assets.swf", symbol="symbol729")]
   public class Holder_Gun extends MovieClip
   {
      private static const BAR_MAX_WIDTH:Number = 80;
      private static const DEFAULT_LERP_SPEED:Number = 0.3;

      public var mc_gun:MovieClip;
      public var txt_name:TextField;
      public var txt_status:TextField;
      public var gun:Stats_Guns;
      private var _parent:MovieClip;
      private var mSpd:Number;

      public function Holder_Gun(param1:Stats_Guns = null)
      {
         super();
         addFrameScript(0, this.frame1);
         this.mSpd = DEFAULT_LERP_SPEED;
         this._parent = parent as MovieClip;
         if(param1)
         {
            this.setGun(param1);
         }
      }

      protected function onGunHolderSet(pGun:Stats_Guns) : void
      {
      }

      protected function onGunStatsUpdated(pTypeName:String) : void
      {
      }

      public function setGun(param1:Stats_Guns, param2:* = "", param3:MovieClip = null) : void
      {
         if(!this._parent && parent)
         {
            this._parent = parent as MovieClip;
         }

         this.gun = param1;
         if(!this.gun)
         {
            return;
         }

         if(this.mc_gun && this.mc_gun.gotoAndStop)
         {
            this.mc_gun.gotoAndStop(this.gun.sprite);
         }
         if(this.txt_status)
         {
            this.txt_status.text = "";
         }

         var _loc4_parentTarget:MovieClip = this._parent ? this._parent : param3;

         if(Boolean(param2) && param2 != "Soldiers")
         {
            if(!param3)
            {
               if(this.txt_name)
               {
                  this.txt_name.text = String(this.gun.name || "");
               }
               this.setStatus();
            }
            else
            {
               this.setText(param3);
               if(_loc4_parentTarget)
               {
                  if(_loc4_parentTarget.txt_name) { _loc4_parentTarget.txt_name.text = String(this.gun.name || ""); }
                  if(_loc4_parentTarget.txt_type) { _loc4_parentTarget.txt_type.text = String(this.gun.typeName || ""); }
               }
               if(this.txt_name)
               {
                  this.txt_name.text = "";
               }
            }
         }
         else
         {
            if(_loc4_parentTarget)
            {
               if(_loc4_parentTarget.txt_name) { _loc4_parentTarget.txt_name.text = String(param2 || ""); }
               if(_loc4_parentTarget.txt_type) { _loc4_parentTarget.txt_type.text = ""; }
            }
            if(this.txt_name)
            {
               this.txt_name.text = String(this.gun.name || "");
            }
         }

         this.onGunHolderSet(this.gun);
      }

      public function setStatus() : void
      {
         if(!this.gun || !this.txt_status)
         {
            return;
         }

         var _loc1_save:Object = (SD && SD.classSaves) ? SD.classSaves[SD.selClass] : null;
         var _loc2_unlocks:Array = (SD && SD.unlocks) ? SD.unlocks : [];

         if(_loc1_save && (_loc1_save.primary == this.gun.id || _loc1_save.secondary == this.gun.id))
         {
            this.txt_status.textColor = 13421772;
            this.txt_status.text = "Equipped";
            return;
         }

         if(_loc1_save && Number(_loc1_save.level) >= Number(this.gun.lvlReq))
         {
            if(_loc2_unlocks.indexOf(this.gun.id) == -1)
            {
               this.txt_status.textColor = 16764006;
               var _loc3_costStr:String = (UT && UT.addNumCommas != null) ? String(UT.addNumCommas(this.gun.cost)) : String(this.gun.cost);
               this.txt_status.text = "$" + _loc3_costStr;
            }
            else
            {
               this.txt_status.text = "";
            }
         }
         else
         {
            this.txt_status.textColor = 16750899;
            this.txt_status.text = "Req lvl " + this.gun.lvlReq;
         }
      }

      public function modStats(param1:Boolean = false) : void
      {
         if(!this._parent && parent)
         {
            this._parent = parent as MovieClip;
         }
         if(!this.gun || !this._parent)
         {
            return;
         }

         this.mSpd = !param1 ? DEFAULT_LERP_SPEED : 1;

         var _loc2_delay:Number = Number(this.gun.shootDelay);
         var _loc3_:Number = (_loc2_delay != 0 && !isNaN(_loc2_delay)) ? Math.ceil(1 / _loc2_delay) : 0;
         var _loc4_:String = String(this.gun.typeName || "");
         var _loc5_extra:Object = this.gun.extra ? this.gun.extra : {};

         switch(_loc4_)
         {
            case "Shield":
               if(this._parent.txtn_dmg) { this._parent.txtn_dmg.text = "Reduce"; }
               if(this._parent.txtn_acc) { this._parent.txtn_acc.text = "Reflect"; }
               if(this._parent.txtn_rng) { this._parent.txtn_rng.text = "N/A"; }
               if(this._parent.txtn_spd) { this._parent.txtn_spd.text = "N/A"; }
               if(this._parent.txtn_amm) { this._parent.txtn_amm.text = "N/A"; }

               var _loc6_red:Number = Number(_loc5_extra.reduce ? _loc5_extra.reduce : 0);
               var _loc7_ref:Number = Number(_loc5_extra.reflect ? _loc5_extra.reflect : 0);

               if(this._parent.txt_dmg) { this._parent.txt_dmg.text = (_loc6_red * 100) + "%"; }
               if(this._parent.txt_acc) { this._parent.txt_acc.text = (_loc7_ref * 100) + "%"; }
               if(this._parent.txt_rng) { this._parent.txt_rng.text = ""; }
               if(this._parent.txt_spd) { this._parent.txt_spd.text = ""; }
               if(this._parent.txt_amm) { this._parent.txt_amm.text = ""; }

               if(this._parent.bar_dmg) { this._parent.bar_dmg.width += (_loc6_red * BAR_MAX_WIDTH - this._parent.bar_dmg.width) * this.mSpd; }
               if(this._parent.bar_acc) { this._parent.bar_acc.width += (_loc7_ref * BAR_MAX_WIDTH - this._parent.bar_acc.width) * this.mSpd; }
               if(this._parent.bar_rng) { this._parent.bar_rng.width += (0 - this._parent.bar_rng.width) * this.mSpd; }
               if(this._parent.bar_spd) { this._parent.bar_spd.width += (0 - this._parent.bar_spd.width) * this.mSpd; }
               if(this._parent.bar_amm) { this._parent.bar_amm.width += (0 - this._parent.bar_amm.width) * this.mSpd; }
               break;

            case "Melee":
               if(this._parent.txtn_dmg) { this._parent.txtn_dmg.text = "Damage"; }
               if(this._parent.txtn_acc) { this._parent.txtn_acc.text = "Critical"; }
               if(this._parent.txtn_rng) { this._parent.txtn_rng.text = "Crit Dmg"; }
               if(this._parent.txtn_spd) { this._parent.txtn_spd.text = "Fire Rate"; }
               if(this._parent.txtn_amm) { this._parent.txtn_amm.text = "N/A"; }

               var _loc8_mCrit:Number = Number(_loc5_extra.critical ? _loc5_extra.critical : 0);
               var _loc9_mCritDmg:Number = Number(_loc5_extra.criticalDmg ? _loc5_extra.criticalDmg : 0);

               if(this._parent.txt_dmg) { this._parent.txt_dmg.text = String(this.gun.dmg); }
               if(this._parent.txt_acc) { this._parent.txt_acc.text = "+" + (_loc8_mCrit * 100) + "%"; }
               if(this._parent.txt_rng) { this._parent.txt_rng.text = "+" + (_loc9_mCritDmg * 100) + "%"; }
               if(this._parent.txt_spd) { this._parent.txt_spd.text = String(_loc3_); }
               if(this._parent.txt_amm) { this._parent.txt_amm.text = ""; }

               if(this._parent.bar_dmg) { this._parent.bar_dmg.width += (Number(this.gun.dmg) / 250 * BAR_MAX_WIDTH - this._parent.bar_dmg.width) * this.mSpd; }
               if(this._parent.bar_acc) { this._parent.bar_acc.width += (_loc8_mCrit * BAR_MAX_WIDTH - this._parent.bar_acc.width) * this.mSpd; }
               if(this._parent.bar_rng) { this._parent.bar_rng.width += (_loc9_mCritDmg * BAR_MAX_WIDTH - this._parent.bar_rng.width) * this.mSpd; }
               if(this._parent.bar_spd) { this._parent.bar_spd.width += (_loc3_ / 15 * BAR_MAX_WIDTH - this._parent.bar_spd.width) * this.mSpd; }
               if(this._parent.bar_amm) { this._parent.bar_amm.width += (0 - this._parent.bar_amm.width) * this.mSpd; }
               break;

            case "Sniper":
               if(this._parent.txtn_dmg) { this._parent.txtn_dmg.text = "Damage"; }
               if(this._parent.txtn_acc) { this._parent.txtn_acc.text = "Accuracy"; }
               if(this._parent.txtn_rng) { this._parent.txtn_rng.text = "Head Dmg"; }
               if(this._parent.txtn_spd) { this._parent.txtn_spd.text = "Fire Rate"; }
               if(this._parent.txtn_amm) { this._parent.txtn_amm.text = "Ammo"; }

               var _loc10_sHead:Number = Number(_loc5_extra.headDmg ? _loc5_extra.headDmg : 0);
               var _loc11_sRec:Number = Number(this.gun.recoil);
               var _loc12_sClip:Number = Number(this.gun.clipSize);
               var _loc13_sSpare:Number = Number(this.gun.clipSpare);

               if(this._parent.txt_dmg) { this._parent.txt_dmg.text = String(this.gun.dmg); }
               if(this._parent.txt_acc) { this._parent.txt_acc.text = ((10 - _loc11_sRec) * 10) + "%"; }
               if(this._parent.txt_rng) { this._parent.txt_rng.text = "+" + (_loc10_sHead * 100) + "%"; }
               if(this._parent.txt_spd) { this._parent.txt_spd.text = _loc3_ + " rps"; }
               if(this._parent.txt_amm) { this._parent.txt_amm.text = _loc12_sClip + "x" + (_loc13_sSpare + 1); }

               if(this._parent.bar_dmg) { this._parent.bar_dmg.width += (Number(this.gun.dmg) / 250 * BAR_MAX_WIDTH - this._parent.bar_dmg.width) * this.mSpd; }
               if(this._parent.bar_acc) { this._parent.bar_acc.width += ((10 - _loc11_sRec) / 10 * BAR_MAX_WIDTH - this._parent.bar_acc.width) * this.mSpd; }
               if(this._parent.bar_rng) { this._parent.bar_rng.width += (_loc10_sHead * 100 / 150 * BAR_MAX_WIDTH - this._parent.bar_rng.width) * this.mSpd; }
               if(this._parent.bar_spd) { this._parent.bar_spd.width += (_loc3_ / 15 * BAR_MAX_WIDTH - this._parent.bar_spd.width) * this.mSpd; }
               if(this._parent.bar_amm) { this._parent.bar_amm.width += ((_loc12_sClip * (_loc13_sSpare + 1) / 200) * BAR_MAX_WIDTH - this._parent.bar_amm.width) * this.mSpd; }
               break;

            default:
               if(this._parent.txtn_dmg) { this._parent.txtn_dmg.text = "Damage"; }
               if(this._parent.txtn_acc) { this._parent.txtn_acc.text = "Accuracy"; }
               if(this._parent.txtn_rng) { this._parent.txtn_rng.text = "Range"; }
               if(this._parent.txtn_spd) { this._parent.txtn_spd.text = "Fire Rate"; }
               if(this._parent.txtn_amm) { this._parent.txtn_amm.text = "Ammo"; }

               var _loc14_dExtra:Number = Number(_loc5_extra.extraShots ? _loc5_extra.extraShots : 0);
               var _loc15_dDmg:Number = Number(this.gun.dmg);
               var _loc16_dRec:Number = Number(this.gun.recoil);
               var _loc17_dRng:Number = Number(this.gun.range);
               var _loc18_dClip:Number = Number(this.gun.clipSize);
               var _loc19_dSpare:Number = Number(this.gun.clipSpare);

               if(this._parent.txt_dmg)
               {
                  this._parent.txt_dmg.text = !_loc14_dExtra ? String(_loc15_dDmg) : (_loc15_dDmg + "x" + (_loc14_dExtra + 1));
               }
               if(this._parent.txt_acc) { this._parent.txt_acc.text = ((10 - _loc16_dRec) * 10) + "%"; }
               if(this._parent.txt_rng) { this._parent.txt_rng.text = (_loc17_dRng * 0.5) + " ft"; }
               if(this._parent.txt_spd) { this._parent.txt_spd.text = _loc3_ + " rps"; }
               if(this._parent.txt_amm) { this._parent.txt_amm.text = _loc18_dClip + "x" + (_loc19_dSpare + 1); }

               var _loc20_effDmg:Number = !_loc14_dExtra ? _loc15_dDmg : (_loc15_dDmg * (_loc14_dExtra + 1));
               if(this._parent.bar_dmg) { this._parent.bar_dmg.width += ((_loc20_effDmg / 250) * BAR_MAX_WIDTH - this._parent.bar_dmg.width) * this.mSpd; }
               if(this._parent.bar_acc) { this._parent.bar_acc.width += ((10 - _loc16_dRec) / 10 * BAR_MAX_WIDTH - this._parent.bar_acc.width) * this.mSpd; }
               if(this._parent.bar_rng) { this._parent.bar_rng.width += ((_loc17_dRng / 250 * BAR_MAX_WIDTH) - this._parent.bar_rng.width) * this.mSpd; }
               if(this._parent.bar_spd) { this._parent.bar_spd.width += (_loc3_ / 15 * BAR_MAX_WIDTH - this._parent.bar_spd.width) * this.mSpd; }
               if(this._parent.bar_amm) { this._parent.bar_amm.width += (_loc18_dClip * (_loc19_dSpare + 1) / 200 * BAR_MAX_WIDTH - this._parent.bar_amm.width) * this.mSpd; }
         }

         this.onGunStatsUpdated(_loc4_);
      }

      public function setText(param1:MovieClip) : void
      {
         if(!this.gun || !param1 || !param1.txt_desc)
         {
            return;
         }

         if(this.txt_status)
         {
            this.txt_status.text = "";
         }
         param1.txt_desc.text = "";

         var _loc2_extra:Object = this.gun.extra ? this.gun.extra : {};

         if(_loc2_extra.vision)
         {
            var _loc3_vis:Number = Number(_loc2_extra.vision);
            param1.txt_desc.text += "Vision " + (_loc3_vis <= 0.5 ? "" : "+") + ((_loc3_vis - 0.5) * 100) + "%\n";
         }
         if(this.gun.typeName == "Assault Rifle" && !this.gun.autoFire)
         {
            param1.txt_desc.text += "Single Fire\n";
         }
         if(this.gun.typeName == "Shotgun" && this.gun.autoFire)
         {
            param1.txt_desc.text += "Auto Fire\n";
         }
         if(this.gun.typeName == "Explosive" && this.gun.cls == Bullet_Proj_Follow)
         {
            param1.txt_desc.text += "Fires homing missiles\n";
         }
         if(this.gun.typeName == "Explosive" && this.gun.cls == Bullet_Proj_Bounce)
         {
            param1.txt_desc.text += "Fires grenades\n";
         }
         if(this.gun.typeName != "Melee")
         {
            if(_loc2_extra.critical)
            {
               param1.txt_desc.text += "+" + (Number(_loc2_extra.critical) * 100) + "% critical chance\n";
            }
            if(_loc2_extra.criticalDmg)
            {
               param1.txt_desc.text += "+" + (Number(_loc2_extra.criticalDmg) * 100) + "% critical damage\n";
            }
         }
         else
         {
            param1.txt_desc.text += "Increased critical chance\n";
            param1.txt_desc.text += "Increased critical damage\n";
         }
         if(this.gun.typeName == "Shield")
         {
            if(_loc2_extra.resist)
            {
               param1.txt_desc.text += (Number(_loc2_extra.resist) * 100) + "% resistance to explosives\n";
            }
            param1.txt_desc.text += "Used with the secondary weapon\n";
            if(_loc2_extra.halfAim)
            {
               param1.txt_desc.text += "Reduces accuracy while blocking\n";
            }
            param1.txt_desc.text += "\n";
            param1.txt_desc.text += "Reduce damage when blocking \n";
            param1.txt_desc.text += "Chance to reflect bullets when blocking\n";
            param1.txt_desc.text += "(Crouch to block)\n";
         }
         if(param1.txt_desc.text != "")
         {
            param1.txt_desc.text += "\n";
         }
         if(this.gun.desc)
         {
            param1.txt_desc.text += "\"" + this.gun.desc + "\"";
         }
         if(param1.txt_desc.text == "")
         {
            param1.txt_desc.text = "None";
         }
      }

      internal function frame1() : *
      {
         stop();
      }
   }
}