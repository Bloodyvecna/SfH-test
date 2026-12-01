package
{
   public class Stats_Misc
   {
      public static var gameModes:Array;
      public static var mods:Array;

      public function Stats_Misc()
      {
      }

      protected static function onMiscInit() : void
      {
      }

      protected static function onModsBuilt(pMods:Array) : void
      {
      }

      protected static function onGameModeResolved(pModeObj:Object) : void
      {
      }

      public static function Init() : void
      {
         gameModes = ["dm", "jug", "tdm", "ctf", "dom"];
         onMiscInit();
      }

      private static function hasAchievementUnlocked(pAchId:String) : Boolean
      {
         if(!SD || !SD.achievements)
         {
            return false;
         }
         if(!Stats_Achievements || !Stats_Achievements.achOrder)
         {
            return false;
         }
         var _loc1_idx:int = Stats_Achievements.achOrder.indexOf(pAchId);
         if(_loc1_idx < 0)
         {
            return false;
         }
         return SD.achievements.indexOf(uint(_loc1_idx)) != -1;
      }

      public static function buildModList() : void
      {
         mods = ["none", "clips"];

         if(hasAchievementUnlocked("drown"))
         {
            mods.push("ammo");
         }
         if(hasAchievementUnlocked("lava"))
         {
            mods.push("party");
         }
         if(hasAchievementUnlocked("plug"))
         {
            mods.push("sky9");
         }
         if(hasAchievementUnlocked("tutbody"))
         {
            mods.push("bodypop");
         }

         onModsBuilt(mods);
      }

      public static function getMod(param1:String) : Object
      {
         var _loc1_id:String = (param1 != null) ? String(param1) : "";
         var _loc2_mod:Object = {"id": _loc1_id};

         switch(_loc1_id)
         {
            case "none":
               _loc2_mod.name = "None";
               _loc2_mod.desc = "No mod selected.";
               _loc2_mod.expmod = 1;
               break;

            case "sky9":
               _loc2_mod.name = "Sky9";
               _loc2_mod.desc = "Physics are exaggerated.";
               _loc2_mod.expmod = 1;
               break;

            case "clips":
               _loc2_mod.name = "Pack Mule";
               _loc2_mod.desc = "Infinite spare ammo.";
               _loc2_mod.expmod = 0.3;
               break;

            case "ammo":
               _loc2_mod.name = "Bottomless Clip";
               _loc2_mod.desc = "Infinite ammo, no reloads.";
               _loc2_mod.expmod = 0.1;
               break;

            case "party":
               _loc2_mod.name = "Party Time";
               _loc2_mod.desc = "Random weapons, every spawn.";
               _loc2_mod.expmod = 0.4;
               break;

            case "bodypop":
               _loc2_mod.name = "Tin Man";
               _loc2_mod.desc = "Joints are held on with glue.";
               _loc2_mod.expmod = 1;
               break;
         }

         var _loc3_expMod:Number = (_loc2_mod.expmod != null) ? Number(_loc2_mod.expmod) : 1;
         if(_loc3_expMod != 1)
         {
            _loc2_mod.exp = "This modifier gives -" + (100 - _loc3_expMod * 100) + "% Exp";
         }
         else
         {
            _loc2_mod.exp = "";
         }

         return _loc2_mod;
      }

      public static function getGameMode(param1:String) : Object
      {
         var _loc1_id:String = (param1 != null) ? String(param1) : "";
         var _loc2_mode:Object = {
            "id": _loc1_id,
            "sprite": _loc1_id
         };

         switch(_loc1_id)
         {
            case "dm":
               _loc2_mode.name = "Deathmatch";
               _loc2_mode.desc = "Kill enough enemies to reach the score limit.";
               _loc2_mode.scoretype = "Kills to win";
               _loc2_mode.startscore = 10;
               _loc2_mode.scorelist = [5, 10, 15, 25, 50];
               _loc2_mode.teams = 1;
               break;

            case "tdm":
               _loc2_mode.name = "Team Deathmatch";
               _loc2_mode.desc = "Kill enough enemies with your team to reach the score limit.";
               _loc2_mode.scoretype = "Kills to win";
               _loc2_mode.startscore = 25;
               _loc2_mode.scorelist = [10, 15, 25, 50, 100];
               _loc2_mode.teams = 2;
               break;

            case "ctf":
               _loc2_mode.name = "Capture the Flag";
               _loc2_mode.desc = "Capture the enemy's flag and bring it to your base.";
               _loc2_mode.scoretype = "Flags to win";
               _loc2_mode.startscore = 3;
               _loc2_mode.scorelist = [3, 5, 7, 15];
               _loc2_mode.teams = 2;
               break;

            case "dom":
               _loc2_mode.name = "Domination";
               _loc2_mode.desc = "Capture enemy zones and hold them to gain points.";
               _loc2_mode.scoretype = "Points to win";
               _loc2_mode.startscore = 50;
               _loc2_mode.scorelist = [50, 75, 100, 150, 200];
               _loc2_mode.teams = 2;
               break;

            case "jug":
               _loc2_mode.name = "Juggernaut";
               _loc2_mode.desc = "Work as a team to kill the Juggernaut. Kill him: become him.";
               _loc2_mode.scoretype = "Kills to win";
               _loc2_mode.startscore = 10;
               _loc2_mode.scorelist = [5, 10, 25, 50, 100];
               _loc2_mode.teams = 1;
               break;

            case "zom":
               _loc2_mode.name = "Outbreak";
               _loc2_mode.desc = "Survive the zombies. Get killed by one, and become one.";
               _loc2_mode.scoretype = "Survivals";
               _loc2_mode.startscore = 10;
               _loc2_mode.scorelist = [5, 10, 25, 50, 100];
               _loc2_mode.teams = 1;
               break;
         }

         onGameModeResolved(_loc2_mode);
         return _loc2_mode;
      }
   }
}