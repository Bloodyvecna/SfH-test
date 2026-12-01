package
{
   import flash.display.MovieClip;
   import flash.text.TextField;

   [Embed(source="/_assets/assets.swf", symbol="symbol716")]
   public class Stats_Achievements extends MovieClip
   {
      public static var achOrder:Array;
      public static var ach:Stats_Achievements;

      public var icon:MovieClip;
      public var txt_desc:TextField;
      public var txt_name:TextField;
      public var txt_unlock:TextField;

      public function Stats_Achievements()
      {
         super();
         addFrameScript(0, this.frame1);
         stop();
         Stats_Achievements.ach = this;
         if(!achOrder)
         {
            Init();
         }
         this.onAchievementsInit();
      }

      protected function onAchievementsInit() : void
      {
      }

      protected static function onAchievementUnlocked(pAchObj:Object) : void
      {
      }

      protected static function onAchievementPopupShown(pAchObj:Object) : void
      {
      }

      public static function Init() : void
      {
         achOrder = ["campaign", "challenges", "level50", "allguns", "allstreaks", "allskills", "plug", "lava", "drown", "tutbody"];
      }

      public static function getAchievementNum(param1:*) : Object
      {
         if(!achOrder)
         {
            Init();
         }
         var _loc1_idx:int = int(param1);
         if(_loc1_idx < 0 || _loc1_idx >= achOrder.length)
         {
            return null;
         }
         return getAchievement(String(achOrder[_loc1_idx]));
      }

      private static function buildAchievementData(pId:String) : Object
      {
         switch(pId)
         {
            case "campaign":
               return {
                  "id": pId,
                  "sprite": pId,
                  "name": "The End?",
                  "desc": "Complete the Campaign."
               };
            case "challenges":
               return {
                  "id": pId,
                  "sprite": pId,
                  "name": "Strike Force Hero",
                  "desc": "Defeat the creators of the game."
               };
            case "level50":
               return {
                  "id": pId,
                  "sprite": pId,
                  "name": "Maxed",
                  "desc": "Reach level 50 with any soldier."
               };
            case "allguns":
               return {
                  "id": pId,
                  "sprite": pId,
                  "name": "Guns and Ammo",
                  "desc": "Buy all primary guns with any soldier."
               };
            case "allstreaks":
               return {
                  "id": pId,
                  "sprite": pId,
                  "name": "Streaking",
                  "desc": "Buy all killstreaks with any soldier."
               };
            case "allskills":
               return {
                  "id": pId,
                  "sprite": pId,
                  "name": "Skilled",
                  "desc": "Buy all skills with any soldier."
               };
            case "plug":
               return {
                  "id": pId,
                  "sprite": pId,
                  "name": "Human Plug",
                  "desc": "Hold the flow.",
                  "unlock": "sky9",
                  "secret": true
               };
            case "lava":
               return {
                  "id": pId,
                  "sprite": pId,
                  "name": "Embarassing!",
                  "desc": "Die by falling lava during your killstreak.",
                  "unlock": "party",
                  "secret": true
               };
            case "drown":
               return {
                  "id": pId,
                  "sprite": pId,
                  "name": "Waterwings",
                  "desc": "Drown in the dirty water.",
                  "unlock": "ammo",
                  "secret": true
               };
            case "tutbody":
               return {
                  "id": pId,
                  "sprite": pId,
                  "name": "Detective",
                  "desc": "Investigate the facility.",
                  "unlock": "bodypop",
                  "secret": true
               };
            default:
               return {
                  "id": pId,
                  "sprite": pId
               };
         }
      }

      public static function getAchievement(param1:String) : Object
      {
         return buildAchievementData(param1);
      }

      private static function idToNumIndex(param1:String) : int
      {
         if(!achOrder)
         {
            Init();
         }
         return achOrder.indexOf(param1);
      }

      public static function setAchievement(param1:*) : void
      {
         if(param1 == null)
         {
            return;
         }
         var _loc1_id:String = String(param1);
         var _loc2_idx:int = idToNumIndex(_loc1_id);
         if(_loc2_idx < 0)
         {
            return;
         }

         if(!SD)
         {
            return;
         }

         var _loc3_num:uint = uint(_loc2_idx);
         if(!SD.achievements)
         {
            SD.achievements = [];
         }

         if(SD.achievements.indexOf(_loc3_num) == -1)
         {
            var _loc4_achObj:Object = getAchievement(_loc1_id);
            SD.achievements.push(_loc3_num);
            if(SH && SH.playSound)
            {
               SH.playSound(S_Medal, true);
            }
            if(SD.saveGame != null)
            {
               SD.saveGame();
            }
            trace("Got achievement", _loc4_achObj.name);
            if(Log && Log.CustomMetric != null)
            {
               Log.CustomMetric(_loc4_achObj.name, "Achievemens");
            }

            if(ach)
            {
               if(ach.icon && ach.icon.gotoAndStop != null)
               {
                  ach.icon.gotoAndStop(_loc4_achObj.sprite);
               }
               if(ach.txt_name)
               {
                  ach.txt_name.text = (_loc4_achObj.name != null) ? String(_loc4_achObj.name) : "";
               }
               if(ach.txt_desc)
               {
                  ach.txt_desc.text = (_loc4_achObj.desc != null) ? String(_loc4_achObj.desc) : "";
               }
               if(ach.txt_unlock)
               {
                  var _loc5_mod:Object = _loc4_achObj.unlock ? Stats_Misc.getMod(String(_loc4_achObj.unlock)) : null;
                  ach.txt_unlock.text = (!_loc4_achObj.unlock || !_loc5_mod) ? "" : (String(_loc5_mod.name) + " mod unlocked!");
               }
               if(ach.gotoAndPlay != null)
               {
                  ach.gotoAndPlay(2);
               }
               onAchievementPopupShown(_loc4_achObj);
            }

            onAchievementUnlocked(_loc4_achObj);
         }
      }

      internal function frame1() : *
      {
         stop();
      }
   }
}