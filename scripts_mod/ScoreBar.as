package
{
   import flash.display.MovieClip;
   import flash.text.TextField;

   [Embed(source="/_assets/assets.swf", symbol="symbol1556")]
   public class ScoreBar extends MovieClip
   {
      public var txt_deaths:TextField;
      public var icon_status:MovieClip;
      public var txt_score:TextField;
      public var txt_kills:TextField;
      public var icon_class:MovieClip;
      public var txt_name:TextField;
      private var unit:*;

      public function ScoreBar(param1:Number, param2:* = null, param3:String = "", param4:String = "", param5:int = 0)
      {
         super();
         y = param1;
         this.unit = param2;

         if(Boolean(param3) && !param4)
         {
            gotoAndStop(param3);
            if(this.icon_status) { this.icon_status.visible = false; }
            if(this.icon_class) { this.icon_class.visible = false; }
            this.onScoreBarBuilt("header");
            return;
         }

         if(Boolean(param3) && Boolean(param4))
         {
            gotoAndStop(param3);
            if(this.icon_status) { this.icon_status.visible = false; }
            if(this.icon_class) { this.icon_class.visible = false; }
            if(this.txt_name) { this.txt_name.text = String(param4); }
            if(this.txt_score) { this.txt_score.text = "" + param5; }
            if(this.txt_kills) { this.txt_kills.text = ""; }
            if(this.txt_deaths) { this.txt_deaths.text = ""; }
            this.onScoreBarBuilt("summary");
            return;
         }

         if(!this.unit)
         {
            this.onScoreBarBuilt("empty");
            return;
         }

         if(this.unit.team)
         {
            gotoAndStop("team" + this.unit.team + "_" + (!this.unit.human ? "ai" : "player"));
         }
         else
         {
            gotoAndStop("ffa_" + (this.unit.human ? "player" : "ai"));
         }

         if(this.icon_class && this.icon_class.gotoAndStop && this.unit.unitInfo)
         {
            this.icon_class.gotoAndStop(this.unit.unitInfo.icon);
         }
         if(this.txt_name)
         {
            this.txt_name.text = String(this.unit.name || "");
         }
         if(this.txt_score)
         {
            this.txt_score.text = "" + this.unit.pscore;
         }
         if(this.unit.score)
         {
            if(this.txt_kills) { this.txt_kills.text = "" + this.unit.score.kills; }
            if(this.txt_deaths) { this.txt_deaths.text = "" + this.unit.score.deaths; }
         }
         if(this.icon_status)
         {
            if(!this.unit.dead)
            {
               this.icon_status.visible = false;
            }
            else if(this.icon_status.gotoAndStop)
            {
               this.icon_status.gotoAndStop("dm");
            }
         }
         this.onScoreBarBuilt("unit");
      }

      protected function onScoreBarBuilt(pMode:String) : void
      {
      }
   }
}