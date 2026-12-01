package
{
   import flash.display.MovieClip;
   import flash.events.MouseEvent;

   [Embed(source="/_assets/assets.swf", symbol="symbol960")]
   public class ScrollBar extends MovieClip
   {
      private static const MIN_BAR_Y:Number = 24;
      private static const MAX_BAR_Y:Number = 240;
      private static const STEP_BUTTON_PX:Number = 50;
      private static const STEP_WHEEL_PX:Number = 20;

      public var but_down:MovieClip;
      public var but_up:MovieClip;
      public var bar:MovieClip;
      public var scrollPos:Number;
      private var barGrab:Number;

      public function ScrollBar()
      {
         super();
         this.scrollPos = 0;
         this.barGrab = -1;
      }

      protected function onScrollPosChanged(pPos:Number) : void
      {
      }

      private function clampBarY() : void
      {
         if(!this.bar)
         {
            return;
         }
         if(this.bar.y < MIN_BAR_Y)
         {
            this.bar.y = MIN_BAR_Y;
         }
         if(this.bar.y > MAX_BAR_Y)
         {
            this.bar.y = MAX_BAR_Y;
         }
         var _loc1_prevPos:Number = this.scrollPos;
         this.scrollPos = (this.bar.y - MIN_BAR_Y) / (MAX_BAR_Y - MIN_BAR_Y);
         if(this.scrollPos != _loc1_prevPos)
         {
            this.onScrollPosChanged(this.scrollPos);
         }
      }

      public function EnterFrame(param1:MovieClip) : void
      {
         if(!param1 || !this.bar)
         {
            return;
         }

         var _loc2_dragging:Boolean = (this.barGrab >= 0);
         if(_loc2_dragging)
         {
            this.bar.y = mouseY - this.barGrab;
         }
         this.clampBarY();

         var _loc3_mx:Number = Number(param1.mouseX);
         var _loc4_my:Number = Number(param1.mouseY);

         if(this.bar.hitTestPoint && (this.bar.hitTestPoint(_loc3_mx, _loc4_my, false) || _loc2_dragging))
         {
            this.bar.alpha = 1;
         }
         else
         {
            this.bar.alpha = 0.5;
         }

         if(this.but_up)
         {
            if(this.but_up.hitTestPoint && this.but_up.hitTestPoint(_loc3_mx, _loc4_my, false) && !_loc2_dragging)
            {
               this.but_up.alpha = 1;
            }
            else
            {
               this.but_up.alpha = 0.5;
            }
         }

         if(this.but_down)
         {
            if(this.but_down.hitTestPoint && this.but_down.hitTestPoint(_loc3_mx, _loc4_my, false) && !_loc2_dragging)
            {
               this.but_down.alpha = 1;
            }
            else
            {
               this.but_down.alpha = 0.5;
            }
         }
      }

      public function MouseDown(param1:MovieClip) : void
      {
         if(!param1 || !this.bar)
         {
            return;
         }

         var _loc2_mx:Number = Number(param1.mouseX);
         var _loc3_my:Number = Number(param1.mouseY);

         if(this.bar.hitTestPoint && this.bar.hitTestPoint(_loc2_mx, _loc3_my, false))
         {
            this.barGrab = mouseY - this.bar.y;
         }

         if(this.but_down && this.but_down.hitTestPoint && this.but_down.hitTestPoint(_loc2_mx, _loc3_my, false) && this.barGrab < 0)
         {
            this.bar.y += STEP_BUTTON_PX;
            this.clampBarY();
         }

         if(this.but_up && this.but_up.hitTestPoint && this.but_up.hitTestPoint(_loc2_mx, _loc3_my, false) && this.barGrab < 0)
         {
            this.bar.y -= STEP_BUTTON_PX;
            this.clampBarY();
         }
      }

      public function MouseUp() : void
      {
         this.barGrab = -1;
      }

      public function MouseWheel(param1:MouseEvent) : void
      {
         if(!param1 || !this.bar)
         {
            return;
         }

         if(this.barGrab < 0)
         {
            this.bar.y = this.bar.y + (param1.delta <= 0 ? STEP_WHEEL_PX : -STEP_WHEEL_PX);
            this.clampBarY();
         }
      }
   }
}