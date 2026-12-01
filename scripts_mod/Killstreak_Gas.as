package
{
   public class Killstreak_Gas
   {
      private static const DIFF_REFRESH_INTERVAL:uint = 20;
      private static const GAS_DURATION_FRAMES:uint = 270;
      private static const GAS_FADE_OUT_STEP:Number = 0.02;
      private static const GAS_FADE_IN_STEP:Number = 0.04;
      private static const GAS_RGB_COLOR:uint = 13056;
      private static const DIFF_PENALTY:Number = 5;

      private var game:Game;
      public var unit:Unit;

      private var fc:uint = 0;
      private var alpha:Number = 0;
      private var gasOn:Boolean = false;
      private var gasMax:Number = 0.6;
      private var finished:Boolean = false;

      public function Killstreak_Gas(param1:Game, param2:Unit)
      {
         super();
         this.game = param1;
         this.unit = param2;

         var _loc1_isFriendly:Boolean = Boolean(this.unit && (this.unit.human || this.unit.team == 1));
         this.gasMax = !_loc1_isFriendly ? 0.98 : 0.6;
         this.setDifficulties();
         this.onGasStarted();
      }

      protected function applyCustomGasTick() : void
      {
      }

      protected function onGasStarted() : void
      {
      }

      protected function onGasEnded() : void
      {
      }

      private function isTargetUnit(pUnit:Unit) : Boolean
      {
         if(!pUnit || !this.unit)
         {
            return false;
         }
         if(this.unit.team != 0)
         {
            return (pUnit.team != this.unit.team);
         }
         return (pUnit != this.unit);
      }

      private function renderGasOverlay() : void
      {
         if(!this.game || !this.game.bitscreen || !this.game.bitscreen.data || !this.game.bitscreen.rect)
         {
            return;
         }

         var _loc1_alphaByte:uint = uint(Math.max(0, Math.min(255, Math.round(this.alpha * 255))));
         var _loc2_argb:uint = uint(((_loc1_alphaByte & 0xFF) << 24) | GAS_RGB_COLOR);
         this.game.bitscreen.data.fillRect(this.game.bitscreen.rect, _loc2_argb);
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

         if(this.gasOn)
         {
            if(this.fc >= GAS_DURATION_FRAMES)
            {
               this.alpha -= GAS_FADE_OUT_STEP;
               if(this.alpha < 0)
               {
                  this.alpha = 0;
                  this.renderGasOverlay();
                  this.applyCustomGasTick();
                  this.end();
                  return;
               }
            }
         }
         else
         {
            this.alpha += GAS_FADE_IN_STEP;
            if(this.alpha >= this.gasMax)
            {
               this.alpha = this.gasMax;
               this.gasOn = true;
            }
         }

         this.renderGasOverlay();
         this.applyCustomGasTick();
      }

      public function setDifficulties() : void
      {
         if(!this.game || !this.game.units || !this.unit)
         {
            return;
         }

         var _loc1_:uint = 0;
         var _loc1_len:uint = this.game.units.length;
         while(_loc1_ < _loc1_len)
         {
            var _loc2_u:Unit = this.game.units[_loc1_] as Unit;
            if(_loc2_u && this.isTargetUnit(_loc2_u))
            {
               _loc2_u.setDiffStats(Number(_loc2_u.odiff) - DIFF_PENALTY, false, false);
            }
            _loc1_++;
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

         this.onGasEnded();
      }
   }
}