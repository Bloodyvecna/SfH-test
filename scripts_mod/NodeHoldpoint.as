package
{
   import flash.display.MovieClip;

   [Embed(source="/_assets/assets.swf", symbol="symbol1240")]
   public class NodeHoldpoint extends MovieClip
   {
      public static var onHoldpointCaptured:Function = null;

      public var flag:MovieClip;
      public var curTeam:uint;
      public var unitCaptured:*;
      private var flagPos:Number;
      private var flagSpd:Number;
      public var letter:String = "X";

      public function NodeHoldpoint()
      {
         super();
         this.curTeam = 0;
         this.flagPos = -65;
         this.flagSpd = 1;

         if(this.flag)
         {
            this.flag.y = this.flagPos;
         }

         this.applyVisualState();
      }

      private function safeGotoAndStop(param1:MovieClip, param2:int) : void
      {
         if(!param1)
         {
            return;
         }
         var _targetFrame:int = param2;
         if(_targetFrame < 1)
         {
            _targetFrame = 1;
         }
         if(param1.totalFrames > 0 && _targetFrame > param1.totalFrames)
         {
            _targetFrame = param1.totalFrames;
         }
         try
         {
            param1.gotoAndStop(_targetFrame);
         }
         catch(e:Error)
         {
         }
      }

      private function applyVisualState() : void
      {
         var _frameIndex:int = int(this.curTeam) + 1;
         this.safeGotoAndStop(this, _frameIndex);
         if(this.flag)
         {
            this.safeGotoAndStop(this.flag, _frameIndex);
            this.flag.y = this.flagPos;
         }
      }

      public function capture(param1:*) : void
      {
         if(!param1)
         {
            return;
         }

         var _rawTeam:Number = (param1.team != null) ? Number(param1.team) : 0;
         var _actorTeam:uint = (!isNaN(_rawTeam) && _rawTeam >= 0) ? uint(_rawTeam) : 0;

         if(_actorTeam == this.curTeam)
         {
            this.flagPos -= this.flagSpd;
            if(this.flagPos < -65)
            {
               this.flagPos = -65;
            }
         }
         else
         {
            this.flagPos += this.flagSpd;
            if(this.flagPos >= -10)
            {
               this.curTeam = _actorTeam;
               this.flagPos = -15;
               this.applyVisualState();

               this.unitCaptured = param1;
               if(param1.game && param1.game.hud && param1.game.hud.addCustomFeed != null)
               {
                  param1.game.hud.addCustomFeed(param1, "holdpoint");
               }
               if(param1.human && param1.score)
               {
                  var _prevCap:Number = Number(param1.score.domCap);
                  param1.score.domCap = (!isNaN(_prevCap) ? uint(_prevCap) : 0) + 1;
               }
               if(NodeHoldpoint.onHoldpointCaptured != null)
               {
                  try
                  {
                     NodeHoldpoint.onHoldpointCaptured(this, param1);
                  }
                  catch(e:Error)
                  {
                  }
               }
            }
         }

         if(this.flag)
         {
            this.flag.y = this.flagPos;
         }
      }
   }
}