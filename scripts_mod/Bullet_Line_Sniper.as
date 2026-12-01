package
{
   public class Bullet_Line_Sniper extends Bullet
   {
      private static const RAY_STEP:Number = 10;
      private static const TRAIL_SEGMENT_SPACING:uint = 30;
      private static const ALPHA_FADE_STEP:Number = 0.03;

      private var linePath:Array;
      private var alpha:Number = 1;

      public function Bullet_Line_Sniper(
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
         super(param1, param2, param3, param4, param5, uint(param6), param7, false, param8);

         var _loc9_:uint = 0;
         var _loc1_steps:uint = (maxDist > 0) ? uint(maxDist / RAY_STEP) : 0;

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

         doHitEffect();
         curDist = (UT && UT.getDist != null) ? Math.round(Number(UT.getDist(ox, oy, x, y))) : 0;

         var _loc2_params:Array = (stats && stats.params) ? stats.params : [];
         var _loc10_:Number = !_loc2_params[0] ? -0.2 : 0.2;
         var _loc11_:Number = !_loc2_params[0] ? 0.2 : 0.5;
         var _loc1_randMin:Number = (UT && UT.rand != null) ? Number(UT.rand(_loc10_, _loc11_)) : 0;

         this.linePath = [];
         this.linePath.push({
            "x": ox,
            "y": oy,
            "lift": _loc1_randMin
         });

         _loc9_ = 0;
         while(_loc9_ < curDist)
         {
            var _loc2_xMove:Number = (UT && UT.xMoveToRot != null) ? Number(UT.xMoveToRot(rotation, _loc9_)) : 0;
            var _loc3_yMove:Number = (UT && UT.yMoveToRot != null) ? Number(UT.yMoveToRot(rotation, _loc9_)) : 0;
            var _loc4_lift:Number = (UT && UT.rand != null) ? Number(UT.rand(_loc10_, _loc11_)) : 0;
            this.linePath.push({
               "x": ox + _loc2_xMove,
               "y": oy + _loc3_yMove,
               "lift": _loc4_lift
            });
            _loc9_ += TRAIL_SEGMENT_SPACING;
         }

         var _loc5_endLift:Number = (UT && UT.rand != null) ? Number(UT.rand(_loc10_, _loc11_)) : 0;
         this.linePath.push({
            "x": x,
            "y": y,
            "lift": _loc5_endLift
         });

         this.drawTrail(1);
      }

      private function drawTrail(pAlphaMult:Number) : void
      {
         if(!game || !game.lineCont || !game.lineCont.graphics || !this.linePath || this.linePath.length == 0)
         {
            return;
         }

         var _loc2_params:Array = (stats && stats.params) ? stats.params : [];
         if(_loc2_params.length < 4)
         {
            return;
         }

         var _loc12_:uint = 0;
         var _loc1_strokes:uint = uint((_loc2_params.length - 1) / 3);
         var _loc9_:uint = 0;
         var _loc9_len:uint = this.linePath.length;

         while(_loc12_ < _loc1_strokes)
         {
            var _loc2_base:uint = _loc12_ * 3 + 1;
            game.lineCont.graphics.lineStyle(
               Number(_loc2_params[_loc2_base]),
               uint(_loc2_params[_loc2_base + 1]),
               Number(_loc2_params[_loc2_base + 2]) * pAlphaMult
            );

            _loc9_ = 0;
            while(_loc9_ < _loc9_len)
            {
               var _loc3_pt:Object = this.linePath[_loc9_];
               if(_loc3_pt)
               {
                  if(_loc9_ != 0)
                  {
                     game.lineCont.graphics.lineTo(Number(_loc3_pt.x), Number(_loc3_pt.y));
                  }
                  else
                  {
                     game.lineCont.graphics.moveTo(Number(_loc3_pt.x), Number(_loc3_pt.y));
                  }
               }
               _loc9_++;
            }
            _loc12_++;
         }
      }

      protected function applyCustomSniperStep() : void
      {
      }

      public function EnterFrame() : void
      {
         if(remove || !this.linePath)
         {
            return;
         }

         this.alpha -= ALPHA_FADE_STEP;
         var _loc1_:uint = 0;
         var _loc1_len:uint = this.linePath.length;
         while(_loc1_ < _loc1_len)
         {
            if(this.linePath[_loc1_])
            {
               this.linePath[_loc1_].y -= Number(this.linePath[_loc1_].lift);
            }
            _loc1_++;
         }

         this.drawTrail(this.alpha);
         this.applyCustomSniperStep();

         if(this.alpha <= 0)
         {
            removeMe();
         }
      }
   }
}