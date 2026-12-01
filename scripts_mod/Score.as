package
{
   public class Score
   {
      private var unit:Unit;
      public var headshots:uint = 0;
      public var killed1:uint = 0;
      public var killed2:uint = 0;
      public var killed3:uint = 0;
      public var killed4:uint = 0;
      public var bulletsFired:uint = 0;
      public var bulletsHit:uint = 0;
      public var flagCap:uint = 0;
      public var domCap:uint = 0;
      public var jugKill:uint = 0;
      public var lives:int = 0;
      public var kills:uint = 0;
      public var deaths:uint = 0;
      public var suicides:uint = 0;
      public var betrayals:uint = 0;
      public var killtimer:uint = 0;
      public var multikill:uint = 0;
      public var spree:uint = 0;
      public var streak:uint = 0;
      
      public function Score(param1:Unit)
      {
         super();
         this.unit = param1;
      }
      
      public function setKills(param1:uint) : void
      {
         this.kills = param1;
         this.updateScore();
      }
      
      public function EnterFrame() : void
      {
         if (!this.killtimer)
         {
            this.multikill = 0;
         }
         else
         {
            --this.killtimer;
         }
      }
      
      public function addKill() : void
      {
         ++this.multikill;
         ++this.spree;
         ++this.kills;
         this.killtimer = 3.5 * 30;
         var _loc1_shouldAdvance:Boolean = Boolean(this.unit.unitInfo.streak.kills && !this.unit.canUseStreak) && Boolean(!this.unit.streakInProgress) && Boolean(!this.unit.dead);
         if (_loc1_shouldAdvance)
         {
            ++this.streak;
            this.unit.setKillstreakNum(this.streak);
            var _loc2_startNew:Boolean = this.streak >= this.unit.unitInfo.streak.kills || (this.unit.unitInfo.skill.id == "charisma" && this.streak >= this.unit.unitInfo.streak.kills - 1);
            if (_loc2_startNew)
            {
               this.streak = 0;
               this.unit.startKillstreak();
            }
         }
         if (this.unit.human)
         {
            this.unit.game.hud.debug.debug1.text = "Streak: " + this.streak;
         }
         this.updateScore();
      }
      
      public function addDeath() : void
      {
         this.spree = 0;
         ++this.deaths;
         --this.lives;
         this.streak = 0;
      }
      
      public function addSuicide() : void
      {
         ++this.suicides;
         this.updateScore();
      }
      
      public function addBetrayal() : void
      {
         ++this.betrayals;
         this.updateScore();
      }
      
      public function updateScore() : void
      {
         switch (MatchSettings.useMode)
         {
            case "dm":
            case "tdm":
            case "jug":
            case "zom":
               this.unit.pscore = this.kills - this.suicides - this.betrayals;
         }
         this.unit.game.matchSettings.updateScores();
      }
   }
}