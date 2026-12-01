package
{
   public class Bullet_Proj_Basic extends Bullet
   {
      private static const WORLD_MIN_BOUND:Number = 0;
      private static const WORLD_MAX_BOUND:Number = 3000;

      internal var countDistX:Number = 0;
      internal var countDistY:Number = 0;

      public function Bullet_Proj_Basic(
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

      protected function applyCustomProjStep(pStepIndex:uint) : void
      {
      }

      public function EnterFrame() : void
      {
         if(remove || !stats || !stats.params || stats.params.length < 3 || !UT || UT.getPythagorean == null)
         {
            removeMe();
            return;
         }

         var _loc1_eff:* = stats.params[0];
         var _loc2_subSteps:uint = uint(stats.params[1]) || 0;
         var _loc3_gravity:Number = Number(stats.params[2]) || 0;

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

            this.countDistX += Math.abs(xVel) * 2;
            this.countDistY += Math.abs(yVel) * 2;

            hitObject = hitTestAll();
            this.applyCustomProjStep(_loc1_);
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