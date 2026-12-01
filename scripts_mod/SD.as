package
{
   import flash.display.MovieClip;
   import flash.net.SharedObject;
   import flash.net.URLRequest;
   import flash.net.navigateToURL;

   public class SD
   {
      private static const SAVE_SLOT_NAME:String = "SFH_SFFJJRrj4qrjq";

      public static var warnQuickmatch:Boolean;
      public static var warnChallenges:Boolean;
      public static var sound:Boolean;
      public static var music:Boolean;
      public static var voices:Boolean;
      public static var graphQual:uint;
      public static var graphPart:uint;
      public static var graphLights:Boolean;
      public static var graphGlow:Boolean;
      public static var screenShake:Boolean;
      public static var screenBlood:Boolean;
      public static var blood:uint;
      public static var selClass:uint;
      public static var classSaves:Array;
      public static var curCampaign:uint;
      public static var curChallenge:uint;
      public static var unlocks:Array;
      public static var achievements:Array;
      public static var name:String;
      public static var saveList:Array;

      public function SD()
      {
         super();
      }

      protected static function onSaveLoaded() : void
      {
      }

      protected static function onSaveSaved() : void
      {
      }

      private static function openLocalSave() : SharedObject
      {
         try
         {
            return SharedObject.getLocal(SAVE_SLOT_NAME);
         }
         catch(e:Error)
         {
            return null;
         }
      }

      public static function Init() : void
      {
         warnQuickmatch = false;
         warnChallenges = false;
         saveList = ["name", "selClass", "sound", "music", "voices", "graphQual", "graphLights", "graphGlow", "graphPart", "screenShake", "screenBlood", "blood", "curCampaign", "curChallenge", "classSaves", "unlocks", "achievements"];
         name = "Player";
         selClass = 1;
         sound = true;
         music = true;
         voices = true;
         graphQual = 1;
         graphLights = true;
         graphGlow = true;
         graphPart = 2;
         screenShake = true;
         screenBlood = false;
         blood = 2;
         curCampaign = 1;
         curChallenge = 1;
         classSaves = [
            0,
            {
               "skin": 1,
               "primary": "Scout",
               "secondary": "USP",
               "skill": "none",
               "streak": "none",
               "level": 1,
               "exp": 0,
               "funds": 0
            },
            {
               "skin": 1,
               "primary": "M3",
               "secondary": "USP",
               "skill": "none",
               "streak": "none",
               "level": 1,
               "exp": 0,
               "funds": 0
            }
         ];
         unlocks = ["M4", "Scout", "Saw", "M3", "USP", "none"];
         achievements = [];
         if(checkSave())
         {
            loadGame();
         }
      }

      public static function eraseGame() : void
      {
         var _loc1_:SharedObject = openLocalSave();
         if(!_loc1_)
         {
            return;
         }
         try
         {
            if(_loc1_.data)
            {
               _loc1_.data.savedBefore = false;
               _loc1_.flush();
            }
            _loc1_.close();
         }
         catch(e:Error)
         {
         }
      }

      public static function checkSave() : Boolean
      {
         var _loc1_:Boolean = false;
         var _loc2_:SharedObject = openLocalSave();
         if(!_loc2_)
         {
            return false;
         }
         try
         {
            _loc1_ = Boolean(_loc2_.data && _loc2_.data.savedBefore);
            _loc2_.close();
         }
         catch(e:Error)
         {
            _loc1_ = false;
         }
         return _loc1_;
      }

      public static function saveGame() : void
      {
         trace("saving game");
         var _loc1_:SharedObject = openLocalSave();
         if(!_loc1_)
         {
            return;
         }
         try
         {
            if(_loc1_.data && saveList)
            {
               var _loc2_:uint = 0;
               var _loc2_len:uint = saveList.length;
               while(_loc2_ < _loc2_len)
               {
                  var _loc3_key:String = String(saveList[_loc2_]);
                  _loc1_.data[_loc3_key] = SD[_loc3_key];
                  _loc2_++;
               }
               _loc1_.data.savedBefore = true;
               _loc1_.flush();
            }
            _loc1_.close();
         }
         catch(e:Error)
         {
         }
         onSaveSaved();
      }

      public static function loadGame() : void
      {
         trace("loading game");
         var _loc1_:SharedObject = openLocalSave();
         if(!_loc1_)
         {
            return;
         }
         try
         {
            if(_loc1_.data && saveList)
            {
               var _loc2_:uint = 0;
               var _loc2_len:uint = saveList.length;
               while(_loc2_ < _loc2_len)
               {
                  var _loc3_key:String = String(saveList[_loc2_]);
                  if(_loc1_.data[_loc3_key] !== undefined)
                  {
                     SD[_loc3_key] = _loc1_.data[_loc3_key];
                  }
                  _loc2_++;
               }
               _loc1_.flush();
            }
            _loc1_.close();
            trace("[SD]", "Unlocks", unlocks);
         }
         catch(e:Error)
         {
         }
         onSaveLoaded();
      }

      public static function setLogos(param1:MovieClip, param2:MovieClip) : void
      {
         var _loc3_f1:int = (!Main.ARMORFIRST) ? 2 : 1;
         var _loc4_f2:int = (!Main.ARMORFIRST) ? 1 : 2;
         if(param1 && param1.gotoAndStop != null)
         {
            param1.gotoAndStop(_loc3_f1);
         }
         if(param2 && param2.gotoAndStop != null)
         {
            param2.gotoAndStop(_loc4_f2);
         }
      }

      public static function pressLogos(param1:*, param2:MovieClip, param3:MovieClip) : void
      {
         if(!param1)
         {
            return;
         }
         if(param2 && param2.hitTestPoint && param2.hitTestPoint(param1.mouseX, param1.mouseY, false))
         {
            if(Main.ARMORFIRST)
            {
               urlArmor();
            }
            else
            {
               urlNotDoppler();
            }
         }
         if(param3 && param3.hitTestPoint && param3.hitTestPoint(param1.mouseX, param1.mouseY, false))
         {
            if(Main.ARMORFIRST)
            {
               urlNotDoppler();
            }
            else
            {
               urlArmor();
            }
         }
      }

      public static function urlSky9Games(param1:Boolean = false) : void
      {
         if(Log && Log.CustomMetric != null)
         {
            Log.CustomMetric("Clicked Sky9Games" + (!param1 ? "" : " Intro"), "Link");
         }
         navigateToURL(new URLRequest("http://www.sky9games.com"), "_blank");
      }

      public static function urlArmor(param1:Boolean = false) : void
      {
         if(Log && Log.CustomMetric != null)
         {
            Log.CustomMetric("Clicked ArmorGames" + (!param1 ? "" : " Intro"), "Link");
         }
         navigateToURL(new URLRequest("http://armor.ag/MoreGames"), "_blank");
      }

      public static function urlNotDoppler(param1:Boolean = false) : void
      {
         if(Log && Log.CustomMetric != null)
         {
            Log.CustomMetric("Clicked NotDoppler" + (!param1 ? "" : " Intro"), "Link");
         }
         navigateToURL(new URLRequest("http://www.notdoppler.com/?ref=strikeforceheroes"), "_blank");
      }
   }
}