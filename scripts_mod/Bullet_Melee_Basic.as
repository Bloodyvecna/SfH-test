package
{
   public class Bullet_Melee_Basic extends Bullet
   {
      private static const MELEE_STEP:Number = 10;

      public function Bullet_Melee_Basic(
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

         var _loc9_:uint = 0;
         var _loc1_steps:uint = (maxDist > 0) ? uint(maxDist / MELEE_STEP) : 0;

         while(_loc9_ < _loc1_steps)
         {
            x += xVel;
            y += yVel;
            hitObject = hitTestAll();
            if(hitObject)
            {
               break;
            }
            _loc9_++;
         }

         applyCustomMeleeSweep();
         doHitEffect();
         removeMe();
      }

      protected function applyCustomMeleeSweep() : void
      {
      }

      public function EnterFrame() : void
      {
      }
   }
}