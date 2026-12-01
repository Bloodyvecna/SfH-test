package
{
   public class Stats_Classes
   {
      private static const MAX_STAT_LEVEL:uint = 50;
      private static const DIFF_NAMES:Array = [
         "-TEST-",
         "Very Easy",
         "Very Easy",
         "Easy",
         "Easy",
         "Normal",
         "Normal",
         "Hard",
         "Hard",
         "Insane",
         "Insane",
         "Unreal",
         "Unreal",
         "Nightmare",
         "Nightmare",
         "Impossible"
      ];

      public static var classNums:Array;

      public function Stats_Classes()
      {
         super();
      }

      public static function Init() : void
      {
         classNums = ["rand", "medic", "sniper", "soldier", "tank"];
      }

      private static function createClassProfile(
         pNum:uint,
         pName:String,
         pId:String,
         pStartFrame:uint,
         pHpMin:Number,
         pHpMax:Number,
         pCritMin:Number,
         pCritMax:Number,
         pAimMin:Number,
         pAimMax:Number,
         pAmmMin:Number,
         pAmmMax:Number,
         pRunType:uint,
         pLevel:uint
      ) : Object
      {
         var _loc1_:Object = {};
         var _loc2_:uint = (pLevel < 1) ? 1 : ((pLevel > MAX_STAT_LEVEL) ? MAX_STAT_LEVEL : pLevel);
         var _loc3_:Number = (_loc2_ - 1) / (MAX_STAT_LEVEL - 1);

         _loc1_.num = pNum;
         _loc1_.name = pName;
         _loc1_.id = pId;
         _loc1_.icon = pId;
         _loc1_.startFrame = pStartFrame;
         _loc1_.hpMin = pHpMin;
         _loc1_.hpMax = pHpMax;
         _loc1_.critMin = pCritMin;
         _loc1_.critMax = pCritMax;
         _loc1_.aimMin = pAimMin;
         _loc1_.aimMax = pAimMax;
         _loc1_.ammMin = pAmmMin;
         _loc1_.ammMax = pAmmMax;
         _loc1_.runType = pRunType;

         _loc1_.hp = pHpMin + (pHpMax - pHpMin) * _loc3_;
         _loc1_.crit = pCritMin + (pCritMax - pCritMin) * _loc3_;
         _loc1_.aim = pAimMin + (pAimMax - pAimMin) * _loc3_;
         _loc1_.amm = pAmmMin + (pAmmMax - pAmmMin) * _loc3_;

         applyModClassTuning(_loc1_, _loc2_);
         return _loc1_;
      }

      public static function applyModClassTuning(pClassOb:Object, pLevel:uint) : void
      {
      }

      protected static function onLevelUnlockEvaluated(pLevel:uint, pClassIndex:uint, pUnlockText:String) : void
      {
      }

      public static function getClass(param1:uint, param2:uint = 1) : Object
      {
         switch(param1)
         {
            case 1:
               return createClassProfile(1, "Medic", "medic", 50, 85, 190, 6, 30, 70, 110, 90, 190, 1, param2);
            case 2:
               return createClassProfile(2, "Assassin", "sniper", 0, 70, 140, 10, 50, 80, 130, 65, 130, 1, param2);
            case 3:
               return createClassProfile(3, "Commando", "soldier", 150, 100, 230, 4, 20, 60, 90, 130, 300, 2, param2);
            case 4:
               return createClassProfile(4, "Tank", "tank", 100, 130, 300, 2, 10, 55, 80, 100, 230, 2, param2);
            case 0:
            default:
               return {
                  "num": 0,
                  "name": "Random",
                  "id": "rand",
                  "icon": "rand"
               };
         }
      }

      public static function getClassCount() : uint
      {
         return classNums ? uint(classNums.length) : 5;
      }

      public static function getClassIdByIndex(param1:uint) : String
      {
         if(!classNums || param1 >= classNums.length)
         {
            return "rand";
         }
         return String(classNums[param1]);
      }

      public static function getNextExp(param1:uint) : uint
      {
         return param1 * param1 * 3 + 40;
      }

      public static function getUnitExp(param1:uint) : uint
      {
         return uint(4 + param1 * 1.4);
      }

      public static function getAiLevel(param1:int) : int
      {
         var _loc1_jitter:int = (UT && UT.irand != null) ? int(UT.irand(-3, 4)) : 0;
         var _loc2_:int = param1 * 3 + _loc1_jitter;
         return (_loc2_ <= 0) ? 1 : _loc2_;
      }

      public static function getReccLevel(param1:int) : String
      {
         var _loc2_:int = (param1 - 1) * 3;
         if(_loc2_ <= 1)
         {
            _loc2_ = 1;
         }
         var _loc3_:int = (param1 + 1) * 3;
         return _loc2_ + "-" + _loc3_;
      }

      public static function getItemCost(param1:uint, param2:String = "") : uint
      {
         var _loc3_:Number = param1 * param1 * 3.5 + param1 * 18;
         if(param2 == "skill")
         {
            _loc3_ *= 0.9;
         }
         if(param2 == "streak")
         {
            _loc3_ = _loc3_ * 1.1 + 50;
         }
         return uint(Math.round(_loc3_ / 25) * 25);
      }

      public static function getDiffName(param1:uint) : String
      {
         if(!UT || UT.getEl == null)
         {
            return "";
         }
         return String(UT.getEl(param1, DIFF_NAMES));
      }

      public static function getLevelUnlock(param1:uint, param2:uint) : String
      {
         var _loc3_:String = "";
         var _loc4_:uint = 0;
         var _loc4_len:uint = 0;

         if(Stats_Guns && Stats_Guns.classAr && param2 < Stats_Guns.classAr.length && Stats_Guns.classAr[param2])
         {
            var _loc4_guns:Array = Stats_Guns.classAr[param2];
            _loc4_ = 0;
            _loc4_len = _loc4_guns.length;
            while(_loc4_ < _loc4_len)
            {
               var _loc5_:* = _loc4_guns[_loc4_];
               if(_loc5_ && _loc5_.lvlReq == param1)
               {
                  if(_loc5_.typeName != "Melee")
                  {
                     _loc3_ += "\n" + _loc5_.typeName + " Unlocked!";
                  }
                  else
                  {
                     _loc3_ += "\nMelee Weapon Unlocked!";
                  }
                  break;
               }
               _loc4_++;
            }
         }

         if(Stats_Guns && Stats_Guns.classAr && Stats_Guns.classAr[0])
         {
            var _loc4_sec:Array = Stats_Guns.classAr[0];
            _loc4_ = 0;
            _loc4_len = _loc4_sec.length;
            while(_loc4_ < _loc4_len)
            {
               var _loc6_:* = _loc4_sec[_loc4_];
               if(_loc6_ && _loc6_.lvlReq == param1)
               {
                  _loc3_ += "\n" + _loc6_.typeName + " Unlocked!";
                  break;
               }
               _loc4_++;
            }
         }

         if(Stats_Skills && Stats_Skills.classAr && param2 < Stats_Skills.classAr.length && Stats_Skills.classAr[param2])
         {
            var _loc4_skills:Array = Stats_Skills.classAr[param2];
            _loc4_ = 0;
            _loc4_len = _loc4_skills.length;
            while(_loc4_ < _loc4_len)
            {
               var _loc7_:* = _loc4_skills[_loc4_];
               if(_loc7_ && _loc7_.lvlReq == param1)
               {
                  _loc3_ += "\nSkill Unlocked!";
                  break;
               }
               _loc4_++;
            }
         }

         if(Stats_Streaks && Stats_Streaks.classAr && param2 < Stats_Streaks.classAr.length && Stats_Streaks.classAr[param2])
         {
            var _loc4_streaks:Array = Stats_Streaks.classAr[param2];
            _loc4_ = 0;
            _loc4_len = _loc4_streaks.length;
            while(_loc4_ < _loc4_len)
            {
               var _loc8_:* = _loc4_streaks[_loc4_];
               if(_loc8_ && _loc8_.lvlReq == param1)
               {
                  _loc3_ += "\nKillstreak Unlocked!";
                  break;
               }
               _loc4_++;
            }
         }

         onLevelUnlockEvaluated(param1, param2, _loc3_);
         return _loc3_;
      }
   }
}