package
{
   import Playtomic.*;
   import flash.display.DisplayObject;
   import flash.display.MovieClip;
   import flash.events.Event;
   import flash.events.KeyboardEvent;
   import flash.events.MouseEvent;
   import flash.ui.ContextMenu;

   [SWF(width="800", height="600", backgroundColor="#000000", frameRate="30")]
   public class Main extends MovieClip
   {
      public static var STAGE:*;
      public static var ARMORFIRST:Boolean;
      public static var SPONSORSITE:Boolean;
      public static var DEBUGMODE:Boolean;
      public static var NOPLAY:Boolean;
      public static var WIDTH:uint = 800;
      public static var HEIGHT:uint = 600;
      public static var VERSION:String = "1.1";
      public static var NEWS:String;
      public static var curClass:*;

      private var added:Boolean;
      private var bitHandler:BH;
      private var achievement:Stats_Achievements;

      public function Main()
      {
         super();
         addFrameScript(0, this.frame1, 1, this.frame2, 24, this.frame25);
         addEventListener(Event.ADDED_TO_STAGE, this.Init, false, 0, true);
      }

      protected function onMainInitialized() : void
      {
      }

      protected function onClassStarted(pClass:*) : void
      {
      }

      private function safeInitCall(pLabel:String, pFn:Function) : void
      {
         if(pFn == null)
         {
            return;
         }
         try
         {
            pFn();
         }
         catch(e:Error)
         {
            trace("[Main.Init] Error en " + pLabel + ":", e.getStackTrace ? e.getStackTrace() : e);
         }
      }

      private function Init(param1:Event) : void
      {
         var _loc2_:ContextMenu = null;
         if(!Main.DEBUGMODE)
         {
            try
            {
               _loc2_ = new ContextMenu();
               _loc2_.builtInItems.forwardAndBack = false;
               _loc2_.builtInItems.loop = false;
               _loc2_.builtInItems.play = false;
               _loc2_.builtInItems.print = false;
               _loc2_.builtInItems.quality = false;
               _loc2_.builtInItems.rewind = false;
               _loc2_.builtInItems.save = false;
               _loc2_.builtInItems.zoom = false;
               contextMenu = _loc2_;
            }
            catch(e:Error)
            {
            }
         }

         if(!this.added)
         {
            this.added = true;
            Main.STAGE = stage;
            Main.WIDTH = 800;
            Main.HEIGHT = 600;
            Main.VERSION = "1.1";

            if(stage)
            {
               stage.addEventListener(Event.ENTER_FRAME, this.EnterFrame, false, 0, true);
               stage.addEventListener(MouseEvent.MOUSE_DOWN, this.MouseDown, false, 0, true);
               stage.addEventListener(MouseEvent.MOUSE_UP, this.MouseUp, false, 0, true);
               stage.addEventListener(KeyboardEvent.KEY_DOWN, this.KeyDown, false, 0, true);
               stage.addEventListener(KeyboardEvent.KEY_UP, this.KeyUp, false, 0, true);
               stage.addEventListener(Event.ACTIVATE, this.flashActivate, false, 0, true);
               stage.addEventListener(Event.DEACTIVATE, this.flashDeactivate, false, 0, true);
               stage.addEventListener(MouseEvent.MOUSE_WHEEL, this.MouseWheel, false, 0, true);
            }

            if(SD && SD.Init != null) { this.safeInitCall("SD.Init", SD.Init); }
            if(SH && SH.Init != null) { this.safeInitCall("SH.Init", SH.Init); }
            if(Stats_Classes && Stats_Classes.Init != null) { this.safeInitCall("Stats_Classes.Init", Stats_Classes.Init); }
            if(Stats_Guns && Stats_Guns.Init != null) { this.safeInitCall("Stats_Guns.Init", Stats_Guns.Init); }
            if(Stats_Maps && Stats_Maps.Init != null) { this.safeInitCall("Stats_Maps.Init", Stats_Maps.Init); }
            if(Stats_Skills && Stats_Skills.Init != null) { this.safeInitCall("Stats_Skills.Init", Stats_Skills.Init); }
            if(Stats_Streaks && Stats_Streaks.Init != null) { this.safeInitCall("Stats_Streaks.Init", Stats_Streaks.Init); }
            if(Stats_Misc && Stats_Misc.Init != null) { this.safeInitCall("Stats_Misc.Init", Stats_Misc.Init); }
            if(MatchSettings && MatchSettings.Init != null) { this.safeInitCall("MatchSettings.Init", MatchSettings.Init); }
            if(Stats_Achievements && Stats_Achievements.Init != null) { this.safeInitCall("Stats_Achievements.Init", Stats_Achievements.Init); }

            SPONSORSITE = this.checkUrl(["sky9games.com", "armorgames.com", "notdoppler.com"]);
            if(!SPONSORSITE)
            {
               ARMORFIRST = true;
            }
            else
            {
               ARMORFIRST = !this.checkUrl(["notdoppler.com"]);
            }

            this.startClass(LoaderScreen);

            try
            {
               if(root && root.loaderInfo && Log && Log.View != null)
               {
                  Log.View(428032, "d31b7d91cc574d63", "4b27af11267f4c8ea81f8eca9f203a", root.loaderInfo);
               }
            }
            catch(e:Error)
            {
               trace("[Main.Init] Log.View omitido:", e);
            }

            try
            {
               if(GameVars && GameVars.Load != null)
               {
                  GameVars.Load(this.GameVarsLoaded);
               }
            }
            catch(e:Error)
            {
               trace("[Main.Init] GameVars.Load omitido:", e);
            }

            this.onMainInitialized();
         }
      }

      private function GameVarsLoaded(param1:Object, param2:Object) : void
      {
         if(param2 && param2.Success && param1)
         {
            if(Boolean(param1.News) && String(param1.News).length > 2)
            {
               Main.NEWS = String(param1.News);
            }
         }
      }

      public function loadDone() : void
      {
         gotoAndStop("start");
         this.bitHandler = new BH(this);
      }

      public function renderDone() : void
      {
         if(!Main.DEBUGMODE)
         {
            this.startClass(!ARMORFIRST ? Logo_NotDoppler : Logo_Armor);
         }
         else
         {
            this.startClass(Menu);
         }
         if(!this.achievement)
         {
            this.achievement = new Stats_Achievements();
         }
         if(this.achievement && !contains(this.achievement))
         {
            addChild(this.achievement);
         }
         try
         {
            if(Log && Log.Play != null)
            {
               Log.Play();
            }
         }
         catch(e:Error)
         {
         }
      }

      public function logoArmorDone() : void
      {
         this.startClass(!ARMORFIRST ? Logo_Sky9Games : Logo_NotDoppler);
      }

      public function logoDopplerDone() : void
      {
         this.startClass(ARMORFIRST ? Logo_Sky9Games : Logo_Armor);
      }

      public function logoSky9Done() : void
      {
         if(Main.STAGE && SD && UT && UT.getEl != null)
         {
            var _qual:* = UT.getEl(SD.graphQual, ["low", "medium", "high"]);
            if(_qual != null)
            {
               Main.STAGE.quality = String(_qual);
            }
         }
         this.startClass(Menu);
      }

      private function EnterFrame(param1:Event) : void
      {
         if(this.bitHandler && !this.bitHandler.complete)
         {
            if(this.bitHandler.setup != null)
            {
               this.bitHandler.setup();
            }
            return;
         }

         if(curClass && curClass.EnterFrame != null)
         {
            curClass.EnterFrame();
         }
         if(SH && SH.EnterFrame != null)
         {
            SH.EnterFrame();
         }
      }

      private function MouseDown(param1:MouseEvent) : void
      {
         if(curClass && curClass.MouseDown != null)
         {
            curClass.MouseDown();
         }
      }

      private function MouseUp(param1:MouseEvent) : void
      {
         if(curClass && curClass.MouseUp != null)
         {
            curClass.MouseUp();
         }
      }

      private function KeyDown(param1:KeyboardEvent) : void
      {
         if(curClass && curClass.KeyDown != null)
         {
            curClass.KeyDown(param1);
         }
      }

      private function KeyUp(param1:KeyboardEvent) : void
      {
         if(curClass && curClass.KeyUp != null)
         {
            curClass.KeyUp(param1);
         }
      }

      private function flashActivate(param1:Event) : void
      {
         if(curClass && curClass.flashActivate != null)
         {
            curClass.flashActivate();
         }
      }

      private function flashDeactivate(param1:Event) : void
      {
         if(curClass && curClass.flashDeactivate != null)
         {
            curClass.flashDeactivate();
         }
      }

      private function MouseWheel(param1:MouseEvent) : void
      {
         if(curClass && curClass.MouseWheel != null)
         {
            curClass.MouseWheel(param1);
         }
      }

      public function startClass(param1:*, param2:Object = null) : void
      {
         if(!param1)
         {
            return;
         }
         if(curClass)
         {
            var _loc3_oldDisp:DisplayObject = curClass as DisplayObject;
            if(_loc3_oldDisp && contains(_loc3_oldDisp))
            {
               removeChild(_loc3_oldDisp);
            }
            curClass = null;
         }
         trace("new class:", param1);
         curClass = new param1(this, !param2 ? {} : param2);
         var _loc4_newDisp:DisplayObject = curClass as DisplayObject;
         if(_loc4_newDisp)
         {
            addChild(_loc4_newDisp);
         }
         if(this.achievement && contains(this.achievement))
         {
            setChildIndex(this.achievement, numChildren - 1);
         }
         if(stage)
         {
            stage.focus = stage;
         }
         this.onClassStarted(param1);
      }

      public function checkUrl(param1:Array) : Boolean
      {
         if(!(param1 is Array) || !loaderInfo || !loaderInfo.url)
         {
            return false;
         }

         var _loc2_:String = String(loaderInfo.url);
         var _loc3_:Boolean = false;
         var _loc4_:uint = 0;
         var _loc4_len:uint = uint(param1.length);
         var _loc5_:int = _loc2_.indexOf("/", 7);
         var _loc6_:int = _loc2_.indexOf(".") + 1;
         var _loc7_:int = _loc2_.indexOf("//") + 2;

         var _loc8_:String = (_loc5_ > _loc6_ && _loc6_ > 0) ? _loc2_.substring(_loc6_, _loc5_) : "";
         var _loc9_:String = (_loc5_ > _loc7_ && _loc7_ > 1) ? _loc2_.substring(_loc7_, _loc5_) : "";
         var _loc10_:String = (_loc5_ > 0) ? _loc2_.substring(0, _loc5_) : "";

         while(_loc4_ < _loc4_len)
         {
            var _loc11_:String = String(param1[_loc4_]);
            if(_loc11_ == _loc8_ || _loc11_ == _loc9_ || _loc11_ == _loc10_)
            {
               _loc3_ = true;
            }
            _loc4_++;
         }
         return _loc3_;
      }

      internal function frame1() : *
      {
         stop();
      }

      internal function frame2() : *
      {
         prevFrame();
      }

      internal function frame25() : *
      {
         stop();
      }
   }
}