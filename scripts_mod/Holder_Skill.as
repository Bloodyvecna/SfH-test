package
{
   import flash.display.MovieClip;
   import flash.text.TextField;

   [Embed(source="/_assets/assets.swf", symbol="symbol763")]
   public class Holder_Skill extends MovieClip
   {
      public var txt_kills:TextField;
      public var txt_name:TextField;
      public var mc_skill:MovieClip;
      public var txt_status:TextField;
      public var skill:Stats_Skills;
      public var streak:Stats_Streaks;
      private var _parent:MovieClip;

      public function Holder_Skill(param1:* = null)
      {
         super();
         addFrameScript(0, this.frame1);
         this._parent = parent as MovieClip;
         if(param1 && param1 is Stats_Skills)
         {
            this.setSkill(param1, true);
         }
         if(param1 && param1 is Stats_Streaks)
         {
            this.setStreak(param1, true);
         }
      }

      protected function onSkillHolderUpdated(pMode:String) : void
      {
      }

      public function setSkill(param1:Stats_Skills, param2:Boolean = false) : void
      {
         if(!this._parent && parent)
         {
            this._parent = parent as MovieClip;
         }

         this.skill = param1;
         this.streak = null;
         if(this.txt_name)
         {
            this.txt_name.text = this.skill ? String(this.skill.name || "") : "";
         }
         if(this.mc_skill && this.mc_skill.gotoAndStop && this.skill)
         {
            this.mc_skill.gotoAndStop(this.skill.sprite);
         }
         if(this.txt_kills)
         {
            this.txt_kills.text = "";
         }
         if(this.txt_status)
         {
            if(!param2)
            {
               this.txt_status.text = "";
            }
            else
            {
               this.setStatus();
            }
         }
         this.onSkillHolderUpdated("skill");
      }

      public function setStreak(param1:Stats_Streaks, param2:Boolean = false) : void
      {
         if(!this._parent && parent)
         {
            this._parent = parent as MovieClip;
         }

         this.streak = param1;
         this.skill = null;
         if(this.txt_name)
         {
            this.txt_name.text = this.streak ? String(this.streak.name || "") : "";
         }
         if(this.mc_skill && this.mc_skill.gotoAndStop && this.streak)
         {
            this.mc_skill.gotoAndStop(this.streak.sprite);
         }
         if(this.txt_kills)
         {
            if(!this.streak || !this.streak.kills)
            {
               this.txt_kills.text = "";
            }
            else
            {
               this.txt_kills.text = this.streak.kills + " kills";
            }
         }
         if(this.txt_status)
         {
            if(!param2)
            {
               this.txt_status.text = "";
            }
            else
            {
               this.setStatus();
            }
         }
         this.onSkillHolderUpdated("streak");
      }

      private function applyItemStatus(pItem:Object, pEquippedId:String) : void
      {
         if(!pItem || !this.txt_status)
         {
            return;
         }

         var _loc1_save:Object = (SD && SD.classSaves) ? SD.classSaves[SD.selClass] : null;
         var _loc2_unlocks:Array = (SD && SD.unlocks) ? SD.unlocks : [];

         if(!_loc1_save)
         {
            return;
         }

         if(pEquippedId != pItem.id)
         {
            if(Number(_loc1_save.level) >= Number(pItem.lvlReq))
            {
               if(_loc2_unlocks.indexOf(pItem.id) == -1)
               {
                  this.txt_status.textColor = 16764006;
                  var _loc3_costStr:String = (UT && UT.addNumCommas != null) ? String(UT.addNumCommas(pItem.cost)) : String(pItem.cost);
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
               this.txt_status.text = "Req lvl " + pItem.lvlReq;
            }
         }
         else
         {
            this.txt_status.textColor = 13421772;
            this.txt_status.text = "Equipped";
         }
      }

      public function setStatus() : void
      {
         if(!this.txt_status)
         {
            return;
         }

         var _loc1_save:Object = (SD && SD.classSaves) ? SD.classSaves[SD.selClass] : null;
         if(!_loc1_save)
         {
            return;
         }

         if(!this.skill)
         {
            if(this.streak)
            {
               this.applyItemStatus(this.streak, String(_loc1_save.streak || ""));
            }
            return;
         }

         this.applyItemStatus(this.skill, String(_loc1_save.skill || ""));
      }

      public function setText(param1:MovieClip) : void
      {
         if(!this._parent && parent)
         {
            this._parent = parent as MovieClip;
         }

         var _loc2_target:MovieClip = this._parent ? this._parent : param1;

         if(this.skill)
         {
            if(_loc2_target && _loc2_target.txt_special)
            {
               _loc2_target.txt_special.text = String(this.skill.special || "");
            }
            if(param1 && param1.txt_desc)
            {
               param1.txt_desc.text = String(this.skill.desc || "");
            }
            if(this.txt_name)
            {
               this.txt_name.text = "";
            }
            if(_loc2_target && _loc2_target.txt_name)
            {
               _loc2_target.txt_name.text = String(this.skill.name || "");
            }
            if(_loc2_target && _loc2_target.txt_type)
            {
               _loc2_target.txt_type.text = "";
            }
         }

         if(this.streak)
         {
            if(_loc2_target && _loc2_target.txt_special)
            {
               if(this.streak.id == "none")
               {
                  _loc2_target.txt_special.text = "";
               }
               else
               {
                  _loc2_target.txt_special.text = this.streak.kills + " kills\nPress E or Ctrl to activate\n" + String(this.streak.special || "");
               }
            }
            if(param1 && param1.txt_desc)
            {
               param1.txt_desc.text = String(this.streak.desc || "");
            }
            if(this.txt_name)
            {
               this.txt_name.text = "";
            }
            if(this.txt_kills)
            {
               this.txt_kills.text = "";
            }
            if(_loc2_target && _loc2_target.txt_name)
            {
               _loc2_target.txt_name.text = String(this.streak.name || "");
            }
            if(_loc2_target && _loc2_target.txt_type)
            {
               _loc2_target.txt_type.text = "";
            }
         }
      }

      internal function frame1() : *
      {
         stop();
      }
   }
}