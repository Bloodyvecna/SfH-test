package
{
   public class Bullet_Proj_Bounce extends Bullet
   {
      private static const WORLD_MIN_BOUND:Number = 0;
      private static const WORLD_MAX_BOUND:Number = 3000;
      private static const FRAMES_PER_SECOND:Number = 30;

      private var fc:uint = 0;

      public function Bullet_Proj_Bounce(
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
         if(!extra)
         {
            extra = {};
         }
         extra.bounce = 0;
         doHitEffect();
         xVel *= 0.5;
         yVel *= 0.5;
      }

      protected function applyCustomBounceStep(pStepIndex:uint) : void
      {
      }

      public function EnterFrame() : void
      {
         if(remove || !stats || !stats.params || stats.params.length < 4)
         {
            removeMe();
            return;
         }

         if(!extra)
         {
            extra = {};
         }

         ++this.fc;

         var _loc1_eff:* = stats.params[0];
         var _loc2_subSteps:uint = uint(stats.params[1]) || 0;
         var _loc3_gravity:Number = Number(stats.params[2]) || 0;
         var _loc4_fuseSeconds:Number = Number(stats.params[3]) || 0;

         yVel += _loc3_gravity * 0.1;

         var _loc1_graphPart:Boolean = Boolean(SD && SD.graphPart);
         var _loc1_:uint = 0;
         while(_loc1_ < _loc2_subSteps)
         {
            if(game && _loc1_eff)
            {
               game.createEffect(x, y, _loc1_eff);
            }
            x += xVel;
            y += yVel;

            if(_loc1_graphPart && game && _loc1_eff)
            {
               game.createEffect(x, y, _loc1_eff);
            }
            x += xVel;
            y += yVel;

            hitObject = hitTestAll(0, 0, true);
            this.applyCustomBounceStep(_loc1_);
            if(hitObject)
            {
               break;
            }

            if(hitTestWall(0, 0))
            {
               if(hitTestWall(0, 15))
               {
                  extra.bounce = uint(extra.bounce || 0) + 1;
                  y -= yVel * 4;
                  yVel *= -0.5;
                  xVel *= 0.8;
               }
               if(hitTestWall(0, -15))
               {
                  extra.bounce = uint(extra.bounce || 0) + 1;
                  y -= yVel * 4;
                  yVel *= -0.5;
                  xVel *= 0.8;
               }
               if(hitTestWall(10, -10))
               {
                  extra.bounce = uint(extra.bounce || 0) + 1;
                  x -= xVel * 2;
                  xVel *= -0.6;
                  yVel *= 0.7;
               }
               if(hitTestWall(-10, -10))
               {
                  extra.bounce = uint(extra.bounce || 0) + 1;
                  x -= xVel * 2;
                  xVel *= -0.6;
                  yVel *= 0.7;
               }
            }
            _loc1_++;
         }

         doHitEffect();

         var _loc5_fuseFrames:uint = uint(Math.round(_loc4_fuseSeconds * FRAMES_PER_SECOND));
         if(_loc5_fuseFrames > 0 && this.fc == _loc5_fuseFrames)
         {
            doHitEffect(true);
         }

         if(x < WORLD_MIN_BOUND || x > WORLD_MAX_BOUND || y < WORLD_MIN_BOUND || y > WORLD_MAX_BOUND)
         {
            removeMe();
         }
      }
   }
}