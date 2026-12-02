package
{
   import flash.display.MovieClip;

   [Embed(source="/_assets/assets.swf", symbol="symbol1222")]
   public class NodeCtfFlag extends MovieClip
   {
      public var rim:MovieClip;
      public var flag:MovieClip;
      public var id:String;
      public var team:uint;
      public var unitCaptured:*;

      public function NodeCtfFlag()
      {
         super();
         var _loc1_:Array = name ? name.split("__") : [];
         this.id = (_loc1_.length > 0 && _loc1_[0] != null) ? String(_loc1_[0]) : "";
         if(this.flag)
         {
            this.flag.visible = true;
         }
         var _parsedTeam:Number = (_loc1_.length > 1 && _loc1_[1] != null) ? Number(_loc1_[1]) : 0;
         this.team = !isNaN(_parsedTeam) && _parsedTeam >= 0 ? uint(_parsedTeam) : 0;
      }

      public function setTeam(param1:uint) : void
      {
         this.team = param1;
         try
         {
            gotoAndStop(param1);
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

         var _actorTeam:uint = (param1.team != null) ? uint(param1.team) : 0;
         if(_actorTeam == this.team)
         {
            if(param1.hasFlag)
            {
               if(param1.human && param1.score)
               {
                  param1.score.flagCap = uint(param1.score.flagCap) + 1;
               }
               if(param1.game && param1.game.hud && param1.game.hud.addCustomFeed != null)
               {
                  param1.game.hud.addCustomFeed(param1, "flag");
               }
               if(param1.pscore != null)
               {
                  param1.pscore = Number(param1.pscore) + 1;
               }
               if(param1.gun && param1.gun.resetFrame != null)
               {
                  param1.gun.resetFrame();
               }
               if(param1.hasFlag && param1.hasFlag.reset != null)
               {
                  param1.hasFlag.reset();
               }
               if(param1.game && param1.game.matchSettings && param1.game.matchSettings.updateScores != null)
               {
                  param1.game.matchSettings.updateScores();
               }
               if(param1.game && param1.game.playScreenSound != null)
               {
                  param1.game.playScreenSound(S_Skill, param1.x, param1.y);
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
      }
   }
}