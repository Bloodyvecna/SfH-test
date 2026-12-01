package
{
   import flash.display.MovieClip;
   import flash.events.KeyboardEvent;
   import flash.events.MouseEvent;
   import flash.text.TextField;

   [Embed(source="/_assets/assets.swf", symbol="symbol1891")]
   public class Cutscene extends MovieClip
   {
      public var but_next:TextField;
      public var txt_title:TextField;
      public var downarrow10:DownArrow;
      public var but_prev:TextField;

      private var main:Main;
      private var type:String;
      private var song:*;
      private var frames:Array;
      private var curFrame:uint = 0;

      public function Cutscene(param1:Main, param2:Object)
      {
         super();
         addFrameScript(2, this.frame3, 8, this.frame9, 10, this.frame11, 19, this.frame20, 22, this.frame23, 24, this.frame25, 26, this.frame27, 30, this.frame31, 31, this.frame32, 43, this.frame44, 44, this.frame45, 45, this.frame46);
         this.main = param1;

         if(this.txt_title)
         {
            this.txt_title.text = (MatchSettings && MatchSettings.caName) ? String(MatchSettings.caName) : "";
         }

         this.type = (param2 && param2.type) ? String(param2.type) : "pre";
         this.song = MatchSettings ? MatchSettings[this.type + "CutSong"] : null;
         var _loc3_rawFrames:* = MatchSettings ? MatchSettings[this.type + "CutFrames"] : null;
         this.frames = (_loc3_rawFrames is Array) ? (_loc3_rawFrames as Array) : [];

         if(this.song && SH && SH.playMusic != null)
         {
            SH.playMusic(this.song);
         }

         if(this.frames.length > 0)
         {
            this.curFrame = 0;
            gotoAndStop(this.frames[this.curFrame]);
            this.onCutsceneAdvance(this.curFrame, this.frames[this.curFrame]);
         }
         this.setButs();
         this.onCutsceneInit();
      }

      protected function onCutsceneInit() : void
      {
      }

      protected function onCutsceneAdvance(pIndex:uint, pFrameTarget:*) : void
      {
      }

      protected function onCutsceneComplete(pAction:String) : void
      {
      }

      public function EnterFrame() : void
      {
         if(this.but_prev)
         {
            this.but_prev.alpha = !this.ht(this.but_prev) ? 0.5 : 1;
         }
         if(this.but_next)
         {
            this.but_next.alpha = !this.ht(this.but_next) ? 0.5 : 1;
         }
      }

      public function MouseDown() : void
      {
         if(this.but_prev && this.ht(this.but_prev) && this.but_prev.text == "Previous")
         {
            if(this.curFrame > 0 && this.frames && this.curFrame - 1 < this.frames.length)
            {
               --this.curFrame;
               this.setButs();
               gotoAndStop(this.frames[this.curFrame]);
               this.onCutsceneAdvance(this.curFrame, this.frames[this.curFrame]);
            }
            return;
         }

         if(this.but_next && this.ht(this.but_next))
         {
            if(this.but_next.text == "Next")
            {
               if(this.frames && this.curFrame + 1 < this.frames.length)
               {
                  ++this.curFrame;
                  this.setButs();
                  gotoAndStop(this.frames[this.curFrame]);
                  this.onCutsceneAdvance(this.curFrame, this.frames[this.curFrame]);
               }
            }
            else if(this.but_next.text == "Start Game")
            {
               this.onCutsceneComplete("start_game");
               if(this.main && this.main.startClass)
               {
                  this.main.startClass(Game);
               }
            }
            else if(this.but_next.text == "Back to Menu")
            {
               this.onCutsceneComplete("back_to_menu");
               if(this.main && this.main.startClass)
               {
                  this.main.startClass(Menu);
               }
            }
         }
      }

      public function setButs() : void
      {
         var _loc1_len:uint = this.frames ? uint(this.frames.length) : 0;

         if(_loc1_len > 0 && this.curFrame == _loc1_len - 1 && this.type == "pre")
         {
            if(this.but_prev)
            {
               if(_loc1_len > 1)
               {
                  this.but_prev.visible = true;
                  this.but_prev.text = "Previous";
               }
               else
               {
                  this.but_prev.visible = false;
                  this.but_prev.text = "";
               }
            }
            if(this.but_next)
            {
               this.but_next.visible = true;
               this.but_next.text = "Start Game";
            }
            return;
         }

         if(_loc1_len > 0 && this.curFrame == _loc1_len - 1 && this.type == "post")
         {
            if(this.but_prev)
            {
               if(_loc1_len > 1)
               {
                  this.but_prev.visible = true;
                  this.but_prev.text = "Previous";
               }
               else
               {
                  this.but_prev.visible = false;
                  this.but_prev.text = "";
               }
            }
            if(this.but_next)
            {
               this.but_next.visible = true;
               this.but_next.text = "Back to Menu";
            }
            return;
         }

         if(this.curFrame != 0)
         {
            if(this.but_prev)
            {
               this.but_prev.visible = true;
               this.but_prev.text = "Previous";
            }
            if(this.but_next)
            {
               this.but_next.visible = true;
               this.but_next.text = "Next";
            }
         }
         else
         {
            if(this.but_prev)
            {
               this.but_prev.visible = false;
               this.but_prev.text = "";
            }
            if(this.but_next)
            {
               this.but_next.visible = true;
               this.but_next.text = "Next";
            }
         }
      }

      public function MouseUp() : void
      {
      }

      public function KeyDown(param1:KeyboardEvent) : void
      {
      }

      public function KeyUp(param1:KeyboardEvent) : void
      {
      }

      public function MouseWheel(param1:MouseEvent) : void
      {
      }

      public function flashActivate() : void
      {
      }

      public function flashDeactivate() : void
      {
      }

      private function ht(param1:*) : Boolean
      {
         if(!param1 || !param1.visible || !param1.hitTestPoint)
         {
            return false;
         }
         return Boolean(param1.hitTestPoint(mouseX, mouseY, false));
      }

      internal function frame3() : *
      {
         if(SH && SH.playMusic != null) { SH.playMusic(M_Train); }
         if(SH && SH.playSound != null) { SH.playSound(S_rocketExplode); }
      }

      internal function frame9() : *
      {
         if(SH && SH.playSound != null) { SH.playSound(S_Jet); }
      }

      internal function frame11() : *
      {
         if(SH && SH.playSound != null) { SH.playSound(S_rocketExplode); }
      }

      internal function frame20() : *
      {
         if(SH && SH.playSound != null) { SH.playSound(S_rocketExplode); }
      }

      internal function frame23() : *
      {
         if(SH && SH.playSound != null) { SH.playSound(S_Missile); }
      }

      internal function frame25() : *
      {
         if(SH && SH.playSound != null) { SH.playSound(S_Jet); }
      }

      internal function frame27() : *
      {
         if(SH && SH.playSound != null) { SH.playSound(S_Jet); }
      }

      internal function frame31() : *
      {
         if(SH && SH.playSound != null) { SH.playSound(S_Missile); }
      }

      internal function frame32() : *
      {
         if(SH && SH.playMusic != null) { SH.playMusic(M_Slow); }
         if(SH && SH.playSound != null) { SH.playSound(S_rocketExplode); }
      }

      internal function frame44() : *
      {
         if(this.but_next) { this.but_next.visible = false; }
         if(this.but_prev) { this.but_prev.visible = false; }
      }

      internal function frame45() : *
      {
         if(SH && SH.playMusic != null) { SH.playMusic(M_Silence); }
      }

      internal function frame46() : *
      {
         if(SH && SH.playMusic != null) { SH.playMusic(M_Theme, true); }
      }
   }
}