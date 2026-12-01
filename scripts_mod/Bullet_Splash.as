package
{
   public class Bullet_Splash extends Bullet
   {
      internal var countDistX:Number = 0;
      internal var countDistY:Number = 0;

      public function Bullet_Splash(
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

         var _loc1_params:Array = (stats && stats.params) ? stats.params : [];
         if(!_loc1_params[0] && unit)
         {
            hitType = "unit";
            hitObject = unit;
         }

         if(stats && stats.effHit && game)
         {
            game.createEffect(x, y, stats.effHit);
         }

         checkSplash();
         applyCustomSplashInit();
         removeMe();
      }

      protected function applyCustomSplashInit() : void
      {
      }

      public function EnterFrame() : void
      {
      }
   }
}