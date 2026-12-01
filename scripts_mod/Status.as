package
{
   import flash.filters.BlurFilter;
   import flash.filters.GlowFilter;
   
   public class Status
   {
      private static const DEFAULT_STEALTH_DELAY:uint = 60;
      private static const SHADOW2_STEALTH_DELAY:uint = 10;
      private static const DEFAULT_REGEN_DELAY:uint = 90;
      private static const PERMA_SURGE_DURATION:Number = 99;
      private static const LOW_HP_BLUR_RATIO:Number = 0.3;
      private static const LOW_HP_SCREEN_RATIO:Number = 0.5;
      
      private var unit:Unit;
      public var hpCur:Number = 0;
      public var hpMax:Number = 0;
      public var shCur:Number = 0;
      private var bar_width:Number = 40;
      private var regenDelay:uint = 0;
      public var stealthDelay:uint = 60;
      public var sSpawn:uint = 0;
      public var sInvis:Number = 0;
      public var sSurge:Number = 0;
      public var sRapidHeal:Number = 0;
      public var sReflect:Number = 0;
      public var sFire:Number = 0;
      public var sBlur:Number = 0;
      private var fc:uint = 0;
      private var bigSkillCooldown:Number = 0;
      
      public function Status(param1:Unit)
      {
         super();
         this.unit = param1;
         if (this.unit && this.unit.bar_hurt)
         {
            this.unit.bar_hurt.width = 0;
         }
         this.stealthDelay = DEFAULT_STEALTH_DELAY;
      }
      
      protected function applyCustomDamageModifiers(pAmount:Number, pAttacker:Unit, pGun:Stats_Guns, pExtra:Object) : Number
      {
         return pAmount;
      }
      
      protected function applyCustomStatusTick() : void
      {
      }
      
      public function reset() : void
      {
         if (!this.unit || !this.unit.unitInfo)
         {
            return;
         }
         this.hpCur = this.hpMax = Number(this.unit.unitInfo.hp) || 100;
         this.shCur = 0;
         this.sInvis = 0;
         this.sSurge = 0;
         this.sRapidHeal = 0;
         this.sReflect = 0;
         this.sFire = 0;
         this.sBlur = 0;
         this.bigSkillCooldown = 0;
         this.regenDelay = 0;
         this.bar_width = 40 + this.hpMax / 10;
         this.heal(this.hpMax, false, true);
         if (this.unit.human && this.unit.game && this.unit.game.hud && this.unit.game.hud.bloodyscreen)
         {
            this.unit.game.hud.bloodyscreen.alpha = 0;
            this.unit.game.hud.bloodyscreen.scaleX = UT.coinFlip(1, -1);
            this.unit.game.hud.bloodyscreen.scaleY = UT.coinFlip(1, -1);
            this.unit.game.hud.bloodyscreen.gotoAndStop(!SD.screenBlood ? 2 : 1);
         }
      }
      
      public function heal(param1:Number, param2:Boolean = true, param3:Boolean = false) : void
      {
         if (!this.unit)
         {
            return;
         }
         if (this.unit.dead && !param3)
         {
            return;
         }
         this.hpCur += Number(param1) || 0;
         if (this.hpCur > this.hpMax)
         {
            this.hpCur = this.hpMax;
         }
         if (this.hpCur < 0)
         {
            this.hpCur = 0;
         }
         if (param2 && this.unit.game)
         {
            this.unit.game.createEffect(this.unit.x, this.unit.y - 40, "heal");
         }
         this.setBars();
      }
      
      public function damage(param1:Number, param2:Unit, param3:Stats_Guns, param4:Object, param5:Boolean = false) : void
      {
         if (!this.unit || this.unit.dead)
         {
            return;
         }
         if ((this.sSpawn || this.sReflect) && !param5)
         {
            return;
         }
         var _loc1_dmg:Number = Number(param1) || 0;
         var _loc2_extra:Object = param4 ? param4 : {};
         var _loc3_gunExtra:Object = param3 && param3.extra ? param3.extra : {};
         var _loc4_gunType:String = param3 ? String(param3.typeName || "") : "";
         var _loc5_skillId:String = this.unit.unitInfo && this.unit.unitInfo.skill ? String(this.unit.unitInfo.skill.id || "") : "";
         var _loc6_skillVal:Number = this.unit.unitInfo && this.unit.unitInfo.skill ? Number(this.unit.unitInfo.skill.value) : 0;
         var _loc7_diff:Number = param2 && param2.diff != null ? Number(param2.diff) : 0;
         
         if (this.unit == param2)
         {
            if (_loc3_gunExtra.noAllyDmg)
            {
               _loc1_dmg *= 0.4;
            }
         }
         else if (!this.unit.human)
         {
            if (MatchSettings.isCampaign && param2 && !param2.human)
            {
               _loc1_dmg *= 0.4 + _loc7_diff * 0.03;
            }
            else if (param2 && !param2.human)
            {
               _loc1_dmg *= 0.6 + _loc7_diff * 0.04;
            }
         }
         else
         {
            _loc1_dmg *= 0.3 + _loc7_diff * 0.07;
         }
         
         if (this.unit.isJug)
         {
            _loc1_dmg *= 0.7;
         }
         
         if (_loc5_skillId == "will" && this.bigSkillCooldown == 0)
         {
            _loc1_dmg *= 0.3;
            this.bigSkillCooldown = _loc6_skillVal * 20;
            if (this.unit.game)
            {
               this.unit.game.createParticle(this.unit.x + UT.rand(-5, 5), this.unit.y - UT.rand(40, 65), "text", 0, null, "bigText", "ironwill");
            }
         }
         
         if (this.sSurge)
         {
            _loc1_dmg *= 0.7;
         }
         if (param2 && param2.status && param2.status.sSurge)
         {
            _loc1_dmg *= 1.3;
         }
         
         if (this.unit.team && param2 && this.unit.team == param2.team && this.unit != param2)
         {
            _loc1_dmg *= 0.3;
            _loc2_extra.teamkill = true;
            if (_loc3_gunExtra.noAllyDmg)
            {
               return;
            }
         }
         
         if (param2 && param2.unitInfo)
         {
            var _loc8_critChance:Number = Number(param2.unitInfo.crit) || 0;
            var _loc9_attSkillId:String = param2.unitInfo.skill ? String(param2.unitInfo.skill.id || "") : "";
            var _loc10_attSkillVal:Number = param2.unitInfo.skill ? Number(param2.unitInfo.skill.value) : 0;
            var _loc11_curGun:Stats_Guns = param2.gun && param2.gun.curGun ? param2.gun.curGun as Stats_Guns : null;
            var _loc12_curGunExtra:Object = _loc11_curGun && _loc11_curGun.extra ? _loc11_curGun.extra : {};
            var _loc13_curGunType:String = _loc11_curGun ? String(_loc11_curGun.typeName || "") : "";
            
            if (_loc9_attSkillId == "shadow" && param2.status && param2.status.sInvis == 1 && _loc13_curGunType == "Melee")
            {
               _loc8_critChance += _loc10_attSkillVal;
            }
            if (_loc12_curGunExtra.critical)
            {
               _loc8_critChance += Number(_loc12_curGunExtra.critical);
            }
            
            if (_loc2_extra.headMult && _loc4_gunType != "Explosive" && _loc4_gunType != "Melee" && this.unit != param2)
            {
               var _loc14_headBonus:Number = Number(param2.unitInfo.headBonus) || 1;
               if (_loc12_curGunExtra.headDmg)
               {
                  _loc14_headBonus += Number(_loc12_curGunExtra.headDmg);
               }
               _loc1_dmg *= _loc14_headBonus;
               if (this.unit.game)
               {
                  this.unit.game.createParticle(this.unit.x + UT.rand(-5, 5), this.unit.y - UT.rand(50, 55), "text", 0, null, "bigText", "headshot");
               }
            }
            else if (Math.random() <= _loc8_critChance && this.unit != param2)
            {
               _loc2_extra.critMult = true;
               var _loc15_critBonus:Number = Number(param2.unitInfo.critBonus) || 1;
               if (_loc12_curGunExtra.criticalDmg)
               {
                  _loc15_critBonus += Number(_loc12_curGunExtra.criticalDmg);
               }
               _loc1_dmg *= _loc15_critBonus;
               if (this.unit.game)
               {
                  this.unit.game.createParticle(this.unit.x + UT.rand(-5, 5), this.unit.y - UT.rand(25, 50), "text", 0, null, "bigText", "critical");
               }
            }
            
            if (_loc2_extra.splashMult)
            {
               _loc1_dmg *= Number(_loc2_extra.splashMult);
            }
            
            if (_loc13_curGunType == "Explosive" && _loc5_skillId == "resist")
            {
               _loc1_dmg *= _loc6_skillVal;
            }
            
            if (_loc13_curGunType == "Explosive" && this.unit.gun && this.unit.gun.primary && this.unit.gun.primary.extra && this.unit.gun.primary.extra.resist)
            {
               _loc1_dmg *= Number(this.unit.gun.primary.extra.resist);
            }
         }
         
         if (!_loc2_extra.shielded)
         {
            if (this.unit.gun && this.unit.gun.primary && this.unit.gun.primary.typeName == "Shield" && _loc5_skillId == "iron")
            {
               _loc1_dmg *= _loc6_skillVal;
            }
         }
         else if (this.unit.gun && this.unit.gun.primary && this.unit.gun.primary.extra && this.unit.gun.primary.extra.reduce != null)
         {
            _loc1_dmg *= 1 - Number(this.unit.gun.primary.extra.reduce);
         }
         
         _loc1_dmg = this.applyCustomDamageModifiers(_loc1_dmg, param2, param3, _loc2_extra);
         
         if (this.shCur > 0 && !param5)
         {
            this.shCur -= _loc1_dmg;
            if (this.shCur > 0)
            {
               _loc1_dmg = 0;
            }
            else
            {
               _loc1_dmg = -this.shCur;
               this.shCur = 0;
            }
         }
         
         this.hpCur -= _loc1_dmg;
         
         if (!param5 && this.hpCur <= 0 && _loc5_skillId == "operation" && this.bigSkillCooldown == 0)
         {
            this.bigSkillCooldown = _loc6_skillVal * 30;
            this.heal(this.hpMax * 0.5);
         }
         
         if (this.hpCur > 0)
         {
            if ((_loc5_skillId == "blur" || _loc5_skillId == "blur2") && this.bigSkillCooldown == 0 && this.hpCur < this.hpMax * LOW_HP_BLUR_RATIO)
            {
               this.bigSkillCooldown = _loc6_skillVal * 30;
               this.sBlur = 2 * 30;
            }
         }
         else
         {
            this.hpCur = 0;
            this.unit.die(param2, param3, _loc2_extra);
            if (this.unit.human && this.unit.game && this.unit.game.hud && this.unit.game.hud.bloodyscreen)
            {
               this.unit.game.hud.bloodyscreen.alpha = 1;
            }
            if (_loc5_skillId == "bomb" && this.bigSkillCooldown == 0 && this.unit.gun && Stats_Guns.gunOb && Stats_Guns.gunOb["bomb"])
            {
               this.bigSkillCooldown = _loc6_skillVal * 30;
               this.unit.gun.makeBullet(Stats_Guns.gunOb["bomb"]);
            }
         }
         
         this.setStealthDelay();
         if (_loc5_skillId != "regen")
         {
            this.regenDelay = DEFAULT_REGEN_DELAY;
         }
         this.setBars();
      }
      
      public function setBars() : void
      {
         if (!this.unit)
         {
            return;
         }
         var _loc1_prevWidth:Number = this.unit.bar_hp ? Number(this.unit.bar_hp.width) : 0;
         if (this.unit.bar_hp && this.hpMax > 0)
         {
            this.unit.bar_hp.width = this.hpCur / this.hpMax * this.bar_width;
         }
         if (this.unit.bar_hurt)
         {
            var _loc2_curHpWidth:Number = this.unit.bar_hp ? Number(this.unit.bar_hp.width) : 0;
            if (_loc1_prevWidth - _loc2_curHpWidth > 0)
            {
               this.unit.bar_hurt.width += _loc1_prevWidth - _loc2_curHpWidth;
            }
            else
            {
               this.unit.bar_hurt.width = 0;
            }
            if (this.unit.bar_hp)
            {
               this.unit.bar_hurt.x = this.unit.bar_hp.x + this.unit.bar_hp.width;
            }
         }
         if (this.unit.human && this.unit.game && this.unit.game.hud && this.unit.game.hud.txt_hp)
         {
            this.unit.game.hud.txt_hp.text = Math.ceil(this.hpCur) + " Hp";
         }
      }
      
      public function setStealthDelay() : void
      {
         var _loc1_skillId:String = this.unit && this.unit.unitInfo && this.unit.unitInfo.skill ? String(this.unit.unitInfo.skill.id || "") : "";
         this.stealthDelay = _loc1_skillId != "shadow2" ? DEFAULT_STEALTH_DELAY : SHADOW2_STEALTH_DELAY;
      }
      
      public function EnterFrame() : void
      {
         if (!this.unit || !this.unit.unitInfo)
         {
            return;
         }
         ++this.fc;
         if (this.bigSkillCooldown > 0)
         {
            this.bigSkillCooldown = Math.max(0, this.bigSkillCooldown - 1);
         }
         if (this.unit.unitInfo.extra && this.unit.unitInfo.extra.permaSurge)
         {
            this.sSurge = PERMA_SURGE_DURATION;
         }
         var _loc1_filters:Array = this.unit.MCfilters;
         var _loc2_skillId:String = this.unit.unitInfo.skill ? String(this.unit.unitInfo.skill.id || "") : "";
         var _loc3_streakId:String = this.unit.unitInfo.streak ? String(this.unit.unitInfo.streak.id || "") : "";
         
         if (this.sSurge > 0)
         {
            if (_loc1_filters && (this.sSurge > 10 || this.sSurge % 2 != 0))
            {
               if (!SD.graphGlow)
               {
                  _loc1_filters.push(new GlowFilter(16711680, 1, 10, 10, 1.5));
               }
               else
               {
                  _loc1_filters.push(
                     new GlowFilter(16711680, 1, 20, 20, 1.5, 1, true, false),
                     new GlowFilter(16711680, 1, 5, 5, 1)
                  );
               }
            }
            if (this.sSurge == 1)
            {
               this.unit.endKillstreak();
            }
            --this.sSurge;
         }
         
         if (this.sReflect > 0)
         {
            if (this.sReflect > 10 || this.sReflect % 2 != 0)
            {
               if (_loc1_filters)
               {
                  _loc1_filters.push(new GlowFilter(10092543, 1, 20, 20, 1.5, 1, true));
               }
               if (this.unit.game && this.unit.game.bitscreen && this.unit.game.arena)
               {
                  this.unit.game.bitscreen.paint(
                     this.unit.x + this.unit.game.arena.x,
                     this.unit.y + this.unit.game.arena.y - 30,
                     true,
                     "mirror0",
                     "ball"
                  );
               }
            }
            if (this.sReflect == 1)
            {
               this.unit.endKillstreak();
            }
            --this.sReflect;
         }
         
         if (this.sBlur > 0)
         {
            if (_loc1_filters && (this.sBlur > 10 || this.sBlur % 2 != 0))
            {
               _loc1_filters.push(new BlurFilter(10, 0, 1));
            }
            this.sBlur = Math.max(0, this.sBlur - 1);
         }
         
         if (this.sFire > 0)
         {
            if (this.sFire % 17 == 0 && this.unit.game)
            {
               this.unit.game.playScreenSound(S_Fire, this.unit.x, this.unit.y);
            }
            if (this.sFire > 10 || this.sFire % 2 != 0)
            {
               if (_loc1_filters)
               {
                  if (SD.graphGlow)
                  {
                     _loc1_filters.push(
                        new GlowFilter(16758272, 1, 20, 20, 1.5, 1, true, false),
                        new GlowFilter(16758272, 1, 5, 5, 1)
                     );
                  }
                  else
                  {
                     _loc1_filters.push(new GlowFilter(16758272, 1, 10, 10, 1.5));
                  }
               }
               if (this.unit.game)
               {
                  this.unit.game.createEffect(this.unit.x + UT.rand(-10, 10), this.unit.y + UT.rand(-55, -10), "flame");
               }
            }
            if (this.fc % 10 == 0 && this.unit.gun && Stats_Guns.gunOb && Stats_Guns.gunOb["fire"])
            {
               this.unit.gun.makeBullet(Stats_Guns.gunOb["fire"]);
            }
            if (_loc3_streakId == "fire" && this.unit.streakInProgress && this.sFire == 1)
            {
               this.unit.endKillstreak();
            }
            --this.sFire;
         }
         
         if (this.sSpawn > 0)
         {
            if (_loc1_filters && (this.sSpawn > 10 || this.sSpawn % 2 != 0))
            {
               if (SD.graphGlow)
               {
                  _loc1_filters.push(
                     new GlowFilter(10092543, 1, 10, 10, 1.5, 1, true, false),
                     new GlowFilter(16777215, 1, 5, 5, 1)
                  );
               }
               else
               {
                  _loc1_filters.push(new GlowFilter(13434879, 1, 10, 10, 1.5));
               }
            }
            this.sSpawn = Math.max(0, this.sSpawn - 1);
         }
         
         if (this.shCur > 0 && _loc1_filters)
         {
            var _loc4_shAlpha:Number = this.shCur / 120 + 0.5;
            if (!SD.graphGlow)
            {
               _loc1_filters.push(new GlowFilter(16777164, _loc4_shAlpha, 10, 10, 1.5));
            }
            else
            {
               _loc1_filters.push(
                  new GlowFilter(16777164, this.shCur / 120 + 0.2, 15, 15, 1, 1, true, false),
                  new GlowFilter(16777164, _loc4_shAlpha, 4, 4, 1)
               );
            }
         }
         
         if (this.unit.isJug && _loc1_filters)
         {
            _loc1_filters.push(new GlowFilter(16724736, 1, 8, 8, 2));
         }
         
         var _loc5_isAllyOrHuman:Boolean = Boolean(this.unit.human || this.unit.team == 1);
         if (this.sInvis <= 0)
         {
            this.unit.alpha = 1;
            if (this.unit.MC)
            {
               this.unit.MC.alpha = 1;
            }
         }
         else if (!_loc5_isAllyOrHuman)
         {
            this.unit.alpha = Math.max(0, 1 - this.sInvis);
         }
         else if (this.unit.MC)
         {
            this.unit.MC.alpha = Math.max(0, 1 - this.sInvis * 0.8);
         }
         
         if (this.unit.bar_hurt)
         {
            if (this.unit.bar_hurt.width <= 0)
            {
               this.unit.bar_hurt.width = 0;
            }
            else
            {
               this.unit.bar_hurt.width += (0 - this.unit.bar_hurt.width) * 0.1;
            }
         }
         
         var _loc6_crouching:Boolean = Boolean(this.unit.mov && this.unit.mov.crouching);
         if (_loc2_skillId == "shadow")
         {
            if (!_loc6_crouching || this.unit.hasFlag)
            {
               this.stealthDelay = DEFAULT_STEALTH_DELAY;
            }
            if (this.stealthDelay == 0)
            {
               this.sInvis = Math.min(1, this.sInvis + 0.05);
            }
            else
            {
               this.stealthDelay--;
               this.sInvis = Math.max(0, this.sInvis - 0.1);
            }
         }
         else if (_loc2_skillId == "shadow2")
         {
            if (this.unit.hasFlag)
            {
               this.stealthDelay = DEFAULT_STEALTH_DELAY;
            }
            if (this.stealthDelay == 0)
            {
               this.sInvis = Math.min(1, this.sInvis + 0.1);
            }
            else
            {
               this.stealthDelay--;
               this.sInvis = Math.max(0, this.sInvis - 0.1);
            }
         }
         
         if (this.sRapidHeal <= 0)
         {
            if (this.regenDelay == 0)
            {
               this.heal(Number(this.unit.unitInfo.regen) || 0, false);
               if (this.hpCur < this.hpMax && this.unit.game)
               {
                  if (_loc2_skillId != "adren")
                  {
                     if (this.fc % 10 == 0)
                     {
                        this.unit.game.createEffect(this.unit.x + UT.rand(-10, 10), this.unit.y + UT.rand(-45, -10), "healthRegen");
                     }
                  }
                  else if (this.fc % 3 == 0)
                  {
                     this.unit.game.createEffect(this.unit.x + UT.rand(-10, 10), this.unit.y + UT.rand(-45, -10), "healthRegenRed");
                  }
               }
            }
            else
            {
               this.regenDelay--;
            }
         }
         else
         {
            this.heal(this.hpMax * 0.003, false);
            if (this.fc % 3 == 0 && this.unit.game)
            {
               this.unit.game.createEffect(this.unit.x + UT.rand(-10, 10), this.unit.y + UT.rand(-45, -10), "healthRegen");
            }
            if (_loc1_filters && (this.sRapidHeal > 10 || this.sRapidHeal % 2 != 0))
            {
               _loc1_filters.push(new GlowFilter(65280, 0.8, 10, 10, 1, 1, true));
            }
            if (_loc3_streakId == "rapid" && this.unit.streakInProgress && this.sRapidHeal == 1)
            {
               this.unit.endKillstreak();
            }
            this.sRapidHeal = Math.max(0, this.sRapidHeal - 1);
         }
         
         if (this.unit.human && this.unit.game && this.unit.game.hud && this.unit.game.hud.bloodyscreen && this.hpMax > 0)
         {
            var _loc7_hpRatio:Number = this.hpCur / this.hpMax;
            if (_loc7_hpRatio <= LOW_HP_SCREEN_RATIO)
            {
               this.unit.game.hud.bloodyscreen.alpha = Math.max(0, 1 - _loc7_hpRatio * 1.8);
            }
            else
            {
               this.unit.game.hud.bloodyscreen.alpha = 0;
            }
         }
         
         this.applyCustomStatusTick();
      }
   }
}