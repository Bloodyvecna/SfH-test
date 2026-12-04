package
{
   import flash.display.MovieClip;
   import flash.events.Event;

   [Embed(source="/_assets/assets.swf", symbol="symbol1222")]
   public class NodeCtfFlag extends MovieClip
   {
      public static var onFlagCaptured:Function = null;
      public static var onFlagReturned:Function = null;

      public var rim:MovieClip;
      public var flag:MovieClip;
      public var id:String = "";
      public var team:uint = 0;
      public var unitCaptured:*;

      public function NodeCtfFlag()
      {
         super();
         this.refreshFromName();
         this.addEventListener(Event.ADDED_TO_STAGE, this.handleAddedToStage, false, 0, true);
      }

      private function handleAddedToStage(param1:Event) : void
      {
         this.refreshFromName();
      }

      public function refreshFromName() : void
      {
         var _loc1_:Array = name ? name.split("__") : [];
         this.id = (_loc1_.length > 0 && _loc1_[0] != null) ? String(_loc1_[0]) : "";
         if(this.flag)
         {
            this.flag.visible = true;
         }
         var _parsedTeam:Number = (_loc1_.length > 1 && _loc1_[1] != null) ? Number(_loc1_[1]) : 0;
         this.team = (!isNaN(_parsedTeam) && _parsedTeam >= 0) ? uint(_parsedTeam) : 0;
      }

      public function setTeam(param1:uint) : void
      {
         this.team = param1;
         var _frame:int = int(param1);
         if(_frame < 1)
         {
            _frame = 1;
         }
         if(this.totalFrames > 0 && _frame > this.totalFrames)
         {
            _frame = this.totalFrames;
         }
         try
         {
            gotoAndStop(_frame);
         }
         catch(e:Error)
         {
         }
         if(this.flag)
         {
            try
            {
               this.flag.gotoAndStop("flag" + param1);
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

         var _rawTeam:Number = (param1.team != null) ? Number(param1.team) : 0;
         var _actorTeam:uint = (!isNaN(_rawTeam) && _rawTeam >= 0) ? uint(_rawTeam) : 0;

         if(_actorTeam == this.team)
         {
            if(param1.hasFlag)
            {
               var _carriedFlag:* = param1.hasFlag;
               if(param1.human && param1.score)
               {
                  var _prevFlagCap:Number = Number(param1.score.flagCap);
                  param1.score.flagCap = (!isNaN(_prevFlagCap) ? uint(_prevFlagCap) : 0) + 1;
               }
               if(param1.game && param1.game.hud && param1.game.hud.addCustomFeed != null)
               {
                  param1.game.hud.addCustomFeed(param1, "flag");
               }
               if(param1.pscore != null)
               {
                  var _prevPscore:Number = Number(param1.pscore);
                  param1.pscore = (!isNaN(_prevPscore) ? _prevPscore : 0) + 1;
               }
               if(param1.gun && param1.gun.resetFrame != null)
               {
                  param1.gun.resetFrame();
               }
               if(_carriedFlag && _carriedFlag.reset != null)
               {
                  _carriedFlag.reset();
               }
               if(param1.game && param1.game.matchSettings && param1.game.matchSettings.updateScores != null)
               {
                  param1.game.matchSettings.updateScores();
               }
               if(param1.game && param1.game.playScreenSound != null)
               {
                  param1.game.playScreenSound(S_Skill, param1.x, param1.y);
               }
               if(NodeCtfFlag.onFlagCaptured != null)
               {
                  try
                  {
                     NodeCtfFlag.onFlagCaptured(this, param1, _carriedFlag);
                  }
                  catch(e:Error)
                  {
                  }
               }
            }
         }
         else
         {
            if(this.unitCaptured != null)
            {
               return;
            }
            this.unitCaptured = param1;
            if(this.flag)
            {
               this.flag.visible = false;
            }
            alpha = 0.7;
            if(this.rim && this.rim.stop != null)
            {
               try
               {
                  this.rim.stop();
               }
               catch(e:Error)
               {
               }
            }
            if(param1.status)
            {
               param1.status.sInvis = 0;
            }
            param1.hasFlag = this;
            if(param1.gun && param1.gun.resetFrame != null)
            {
               param1.gun.resetFrame();
            }
            if(param1.gun && param1.gun.swapGuns != null)
            {
               param1.gun.swapGuns();
            }
            if(param1.game && param1.game.playScreenSound != null)
            {
               param1.game.playScreenSound(S_Equip, param1.x, param1.y);
            }
         }
      }

      public function reset() : void
      {
         var _prevCarrier:* = this.unitCaptured;
         if(this.unitCaptured != null)
         {
            this.unitCaptured.hasFlag = null;
            if(this.unitCaptured.gun && this.unitCaptured.gun.swapGuns != null)
            {
               this.unitCaptured.gun.swapGuns();
            }
            this.unitCaptured = null;
         }
         if(this.flag)
         {
            this.flag.visible = true;
         }
         alpha = 1;
         if(this.rim && this.rim.play != null)
         {
            try
            {
               this.rim.play();
            }
            catch(e:Error)
            {
            }
         }
         if(NodeCtfFlag.onFlagReturned != null)
         {
            try
            {
               NodeCtfFlag.onFlagReturned(this, _prevCarrier);
            }
            catch(e:Error)
            {
            }
         }
      }
   }
}