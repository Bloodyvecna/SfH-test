package
{
   import flash.geom.Point;

   public class Bullet_Line_Basic extends Bullet
   {
      private static const SEGMENT_STEP:Number = 10;

      private var newLine:Boolean;
      private var linePath:Array;

      public function Bullet_Line_Basic(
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
         var _loc1_steps:uint = (maxDist > 0) ? uint(maxDist / SEGMENT_STEP) : 0;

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

         this.linePath = [];
         var _loc2_params:Array = (stats && stats.params) ? stats.params : [];

         if(!_loc2_params[0])
         {
            this.linePath.push(new Point(ox, oy));
         }
         else if(UT && UT.irand != null)
         {
            _loc9_ = uint(UT.irand(0, 100));
            while(_loc9_ < curDist)
            {
               var _loc1_xMove:Number = (UT.xMoveToRot != null) ? Number(UT.xMoveToRot(rotation, _loc9_)) : 0;
               var _loc2_yMove:Number = (UT.yMoveToRot != null) ? Number(UT.yMoveToRot(rotation, _loc9_)) : 0;
               this.linePath.push(new Point(ox + _loc1_xMove, oy + _loc2_yMove));
               var _loc3_stepInc:int = int(UT.irand(50, 250));
               _loc9_ += (_loc3_stepInc > 0) ? uint(_loc3_stepInc) : 50;
            }
         }

         if(game && game.lineCont && game.lineCont.graphics && _loc2_params.length >= 4)
         {
            var _loc10_:uint = 0;
            var _loc3_strokes:uint = uint((_loc2_params.length - 1) / 3);
            var _loc4_pathLen:uint = this.linePath.length;
            while(_loc10_ < _loc3_strokes)
            {
               var _loc4_base:uint = _loc10_ * 3 + 1;
               this.newLine = true;
               game.lineCont.graphics.lineStyle(
                  Number(_loc2_params[_loc4_base]),
                  uint(_loc2_params[_loc4_base + 1]),
                  Number(_loc2_params[_loc4_base + 2])
               );

               _loc9_ = 0;
               while(_loc9_ < _loc4_pathLen)
               {
                  var _loc5_pt:Point = this.linePath[_loc9_] as Point;
                  if(_loc5_pt)
                  {
                     if(!this.newLine)
                     {
                        game.lineCont.graphics.lineTo(_loc5_pt.x, _loc5_pt.y);
                     }
                     else
                     {
                        game.lineCont.graphics.moveTo(_loc5_pt.x, _loc5_pt.y);
                     }
                     this.newLine = !this.newLine;
                  }
                  _loc9_++;
               }

               if(!this.newLine)
               {
                  game.lineCont.graphics.lineTo(x, y);
               }
               this.applyCustomLineRender(_loc10_);
               _loc10_++;
            }
         }

         removeMe();
      }

      protected function applyCustomLineRender(pStrokeIndex:uint) : void
      {
      }

      public function EnterFrame() : void
      {
      }
   }
}