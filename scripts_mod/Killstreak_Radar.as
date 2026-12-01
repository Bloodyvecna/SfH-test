package
{
   public class Killstreak_Radar
   {
      private static const DIFF_REFRESH_INTERVAL:uint = 20;
      private static const RADAR_DURATION_FRAMES:uint = 300;
      private static const DIFF_BONUS:Number = 5;

      private var game:Game;
      public var unit:Unit;

      private var fc:uint = 0;
      private var finished:Boolean = false;

      public function Killstreak_Radar(param1:Game, param2:Unit)
      {
         super();
         this.game = param1;
         this.unit = param2;
         this.setDifficulties();
         this.onRadarStarted();
      }

      protected function applyCustomRadarTick() : void
      {
      }

      protected function onRadarStarted() : void
      {
      }

      protected function onRadarEnded() : void
      {
      }

      public function EnterFrame() : void
      {
         if(this.finished || !this.game)
         {
            return;
         }

         ++this.fc;

         if(this.fc % DIFF_REFRESH_INTERVAL == 0)
         {
            this.setDifficulties();
         }

         this.applyCustomRadarTick();

         if(this.fc >= RADAR_DURATION_FRAMES)
         {
            this.end();
         }
      }

      public function setDifficulties() : void
      {
         if(!this.game || !this.game.units || !this.unit)
         {
            return;
         }

         var _loc1_:uint = 0;
         var _loc1_len:uint = this.game.units.length;
         if(this.unit.team != 0)
         {
            while(_loc1_ < _loc1_len)
            {
               var _loc2_u:Unit = this.game.units[_loc1_] as Unit;
               if(_loc2_u && _loc2_u.team == this.unit.team && _loc2_u.setDiffStats != null)
               {
                  _loc2_u.setDiffStats(Number(_loc2_u.odiff) + DIFF_BONUS);
               }
               _loc1_++;
            }
         }
         else
         {
            while(_loc1_ < _loc1_len)
            {
               var _loc3_u:Unit = this.game.units[_loc1_] as Unit;
               if(_loc3_u == this.unit && _loc3_u.setDiffStats != null)
               {
                  _loc3_u.setDiffStats(Number(_loc3_u.odiff) + DIFF_BONUS);
               }
               _loc1_++;
            }
         }
      }

      public function end() : void
      {
         if(this.finished)
         {
            return;
         }
         this.finished = true;

         if(this.unit && this.unit.endKillstreak != null)
         {
            this.unit.endKillstreak();
         }

         if(this.game && this.game.killstreaks)
         {
            var _loc1_idx:int = this.game.killstreaks.indexOf(this);
            if(_loc1_idx != -1)
            {
               this.game.killstreaks.splice(_loc1_idx, 1);
            }
         }

         if(this.game && this.game.units)
         {
            var _loc1_:uint = 0;
            var _loc1_len:uint = this.game.units.length;
            while(_loc1_ < _loc1_len)
            {
               var _loc2_u:Unit = this.game.units[_loc1_] as Unit;
               if(_loc2_u && _loc2_u.setDiffStats != null)
               {
                  _loc2_u.setDiffStats();
               }
               _loc1_++;
            }
         }

         this.onRadarEnded();
      }
   }
}