package
{
   public class Bullet_Proj_Mine extends Bullet
   {
      private static const MINE_GRAVITY_STEP:Number = 2;
      private static const MINE_MAX_FALL_SPEED:Number = 15;
      private static const MINE_DETONATE_FRAME:uint = 13;
      private static const MAX_WALL_NUDGE_STEPS:uint = 32;

      private var fc:uint = 0;
      private var hitWall:Boolean = false;
      private var activated:Boolean = false;

      public function Bullet_Proj_Mine(
         param1:Game,
         param2:Unit,
         param3:Number,
         param4:Number,
         param5:Number,
         param6:Number,
         param7:String,
         param8:Object = null
      )
      {
         super(param1, param2, param3, param4, param5, uint(param6), param7, true, param8);
         y -= 30;
         yVel = 0;
      }

      protected function applyCustomMineStep() : void
      {
      }

      public function EnterFrame() : void
      {
         if(remove || !game)
         {
            return;
         }

         var _loc1_:uint = 0;
         var _loc1_len:uint = 0;
         ++this.fc;

         if(this.activated)
         {
            if(game.bitscreen && game.arena)
            {
               game.bitscreen.paint(x + game.arena.x, y + game.arena.y - 15, true, "mine0", "activate", this.fc);
            }
            if(this.fc == MINE_DETONATE_FRAME)
            {
               y -= 40;
               doHitEffect(true);
            }
            this.applyCustomMineStep();
            return;
         }

         if(!this.hitWall)
         {
            yVel += MINE_GRAVITY_STEP;
            if(yVel > MINE_MAX_FALL_SPEED)
            {
               yVel = MINE_MAX_FALL_SPEED;
            }
            y += yVel;

            if(hitTestWall(0, 8))
            {
               var _loc1_nudge:uint = 0;
               while(hitTestWall(0, 8) && _loc1_nudge < MAX_WALL_NUDGE_STEPS)
               {
                  y -= 3;
                  _loc1_nudge++;
               }
               this.hitWall = true;
            }
         }
         else if(game.units && UT && UT.inBox != null)
         {
            var _loc2_srcTeam:* = unit ? unit.team : null;
            _loc1_ = 0;
            _loc1_len = game.units.length;
            while(_loc1_ < _loc1_len)
            {
               var _loc3_u:Unit = game.units[_loc1_] as Unit;
               if(_loc3_u && _loc3_u != unit && !_loc3_u.dead)
               {
                  if(!(_loc2_srcTeam && _loc2_srcTeam == _loc3_u.team))
                  {
                     var _loc4_crouching:Boolean = Boolean(_loc3_u.mov && _loc3_u.mov.crouching);
                     if(!_loc4_crouching && UT.inBox(_loc3_u.x, _loc3_u.y, x - 50, y - 80, 100, 100))
                     {
                        game.playScreenSound(S_rocketFire, x, y);
                        this.activated = true;
                        this.fc = 0;
                        break;
                     }
                  }
               }
               _loc1_++;
            }
         }

         if(game.bitscreen && game.arena)
         {
            if(!(uint(this.fc / 2) % 15 == 0 && this.hitWall))
            {
               game.bitscreen.paint(x + game.arena.x, y + game.arena.y - 15, true, "mine0", "off");
            }
            else
            {
               var _loc5_isFriendly:Boolean = Boolean(unit && (unit.human || unit.team == 1));
               game.bitscreen.paint(x + game.arena.x, y + game.arena.y - 15, true, "mine0", _loc5_isFriendly ? "team" : "enemy");
               game.playScreenSound(S_Beep, x, y);
            }
         }

         this.applyCustomMineStep();
      }

      override protected function removeMe() : void
      {
         remove = true;
      }
   }
}