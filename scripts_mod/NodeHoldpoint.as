package
{
   import flash.display.MovieClip;

   [Embed(source="/_assets/assets.swf", symbol="symbol1240")]
   public class NodeHoldpoint extends MovieClip
   {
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

         try
         {
            gotoAndStop(this.curTeam + 1);
         }
         catch(e:Error)
         {
         }

         if(this.flag)
         {
            try
            {
               this.flag.gotoAndStop(this.curTeam + 1);
            }
            catch(e:Error)
            {
            }
         }
      }

      public function capture(param1:*) : void
      {
         if(!param1)
         {
            return;
         }

         var _actorTeam:uint = (param1.team != null) ? uint(param1.team) : 0;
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
               try
               {
                  gotoAndStop(this.curTeam + 1);
               }
               catch(e:Error)
               {
               }
               if(this.flag)
               {
                  try
                  {
                     this.flag.gotoAndStop(this.curTeam + 1);
                  }
                  catch(e:Error)
                  {
                  }
               }
               this.unitCaptured = param1;
               if(param1.game && param1.game.hud && param1.game.hud.addCustomFeed != null)
               {
                  param1.game.hud.addCustomFeed(param1, "holdpoint");
               }
               if(param1.human && param1.score)
               {
                  param1.score.domCap = uint(param1.score.domCap) + 1;
               }
               this.flagPos = -15;
            }
         }

         if(this.flag)
         {
            this.flag.y = this.flagPos;
         }
      }
   }
}