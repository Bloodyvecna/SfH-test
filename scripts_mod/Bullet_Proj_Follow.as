package
{
   public class Bullet_Proj_Follow extends Bullet
   {
      private static const WORLD_MIN_BOUND:Number = 0;
      private static const WORLD_MAX_BOUND:Number = 3000;
      private static const HOMING_SPEED:Number = 5;
      private static const TARGET_HEIGHT_OFFSET:Number = 40;

      internal var countDistX:Number = 0;
      internal var countDistY:Number = 0;

      public function Bullet_Proj_Follow(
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
         doHitEffect();
         xVel *= 0.5;
         yVel *= 0.5;
         this.countDistX = param6 * Math.abs(xVel);
         this.countDistY = param6 * Math.abs(yVel);
      }

      protected function applyCustomFollowStep(pStepIndex:uint) : void
      {
      }

      public function EnterFrame() : void
      {
         if(remove || !stats || !stats.params || stats.params.length < 5 || !UT)
         {
            removeMe();
            return;
         }

         var _loc1_eff:* = stats.params[0];
         var _loc2_subSteps:uint = uint(stats.params[1]) || 0;
         var _loc3_gravity:Number = Number(stats.params[2]) || 0;
         var _loc4_lockRange:Number = Number(stats.params[3]) || 0;
         var _loc5_turnRate:Number = Number(stats.params[4]) || 0;

         yVel += _loc3_gravity * 0.1;
         rotation = Number(UT.getRotation(x, y, x + xVel, y + yVel));

         var _loc1_:uint = 0;
         if(game && game.units)
         {
            var _loc2_srcTeam:* = unit ? unit.team : null;
            var _loc2_len:uint = game.units.length;
            while(_loc1_ < _loc2_len)
            {
               var _loc3_u:Unit = game.units[_loc1_] as Unit;
               if(_loc3_u && _loc3_u != unit && !_loc3_u.dead)
               {
                  if(!(_loc2_srcTeam && _loc2_srcTeam == _loc3_u.team))
                  {
                     var _loc4_targetY:Number = Number(_loc3_u.y) - TARGET_HEIGHT_OFFSET;
                     if(Number(UT.getDist(x, y, _loc3_u.x, _loc4_targetY)) < _loc4_lockRange)
                     {
                        rotation += Number(UT.rotateDirection(rotation, Number(UT.getRotation(x, y, _loc3_u.x, _loc4_targetY)))) * _loc5_turnRate;
                     }
                  }
               }
               _loc1_++;
            }
         }

         xVel = Number(UT.xMoveToRot(rotation, HOMING_SPEED));
         yVel = Number(UT.yMoveToRot(rotation, HOMING_SPEED));

         var _loc6_graphPart:Boolean = Boolean(SD && SD.graphPart);
         _loc1_ = 0;
         while(_loc1_ < _loc2_subSteps)
         {
            if(game && _loc1_eff)
            {
               game.createEffect(x, y, _loc1_eff);
            }
            x += xVel;
            y += yVel;

            if(_loc6_graphPart && game && _loc1_eff)
            {
               game.createEffect(x, y, _loc1_eff);
            }
            x += xVel;
            y += yVel;

            this.countDistX += Math.abs(xVel) * 2;
            this.countDistY += Math.abs(yVel) * 2;

            hitObject = hitTestAll();
            this.applyCustomFollowStep(_loc1_);
            if(hitObject)
            {
               break;
            }
            _loc1_++;
         }

         doHitEffect();

         if(Number(UT.getPythagorean(this.countDistX, this.countDistY)) >= maxDist)
         {
            removeMe();
         }

         if(x < WORLD_MIN_BOUND || x > WORLD_MAX_BOUND || y < WORLD_MIN_BOUND || y > WORLD_MAX_BOUND)
         {
            removeMe();
         }
      }
   }
}