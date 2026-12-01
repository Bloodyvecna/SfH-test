package
{
   public class Killstreak_Airstrike
   {
      private static const START_X:Number = 80;
      private static const START_Y:Number = 80;
      private static const MISSILE_START_FC:uint = 50;
      private static const MISSILE_INTERVAL_FC:uint = 3;
      private static const STEP_X:Number = 150;
      private static const END_TIMER_LIMIT:uint = 60;

      private var game:Game;
      public var unit:*;
      private var maxWidth:Number;
      public var x:Number;
      public var y:Number;
      private var fc:uint = 0;
      private var endTimer:uint = 0;
      private var ended:Boolean = false;

      public function Killstreak_Airstrike(param1:Game, param2:*)
      {
         super();
         this.game = param1;
         this.unit = param2;
         this.maxWidth = (this.game && this.game.arena && this.game.arena.wall) ? Number(this.game.arena.wall.width) : 800;
         this.x = START_X;
         this.y = START_Y;
         trace("airstrike created");
      }

      protected function onAirstrikeTick() : void
      {
      }

      protected function onAirstrikeEnd() : void
      {
      }

      public function EnterFrame() : void
      {
         if(this.ended)
         {
            return;
         }

         ++this.fc;
         if(this.endTimer)
         {
            ++this.endTimer;
            if(this.endTimer >= END_TIMER_LIMIT)
            {
               this.end();
               return;
            }
         }
         else if(this.fc > MISSILE_START_FC && (this.fc % MISSILE_INTERVAL_FC == 0))
         {
            trace("Shoot missile");
            if(this.game && this.game.bullets && Stats_Guns && Stats_Guns.gunOb && Stats_Guns.gunOb["airs"] && Stats_Guns.gunOb["airs"].cls)
            {
               var _loc1_cls:Class = Stats_Guns.gunOb["airs"].cls as Class;
               if(_loc1_cls)
               {
                  this.game.bullets.push(new _loc1_cls(this.game, this.unit, 180, this.x, this.y, 0, "airs", {"noUnit": true}));
               }
            }
            this.x += STEP_X;
            if(this.x >= this.maxWidth - START_X)
            {
               this.endTimer = 1;
            }
         }

         this.onAirstrikeTick();
      }

      public function end() : void
      {
         if(this.ended)
         {
            return;
         }
         this.ended = true;

         if(this.unit && this.unit.endKillstreak)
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

         this.onAirstrikeEnd();
      }
   }
}