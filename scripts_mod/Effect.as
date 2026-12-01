package
{
   public class Effect
   {
      private var game:Game;
      public var remove:Boolean = false;
      private var name:String;
      private var sub:String;
      private var x:Number;
      private var y:Number;
      private var stats:Object;
      private var frame:uint;
      private var rotation:uint;
      private var maxFrames:uint;

      public function Effect(param1:Game, param2:Number, param3:Number, param4:String, param5:String, param6:uint)
      {
         super();
         this.game = param1;
         this.x = param2;
         this.y = param3;
         this.name = (param4 != null) ? String(param4) : "";
         this.sub = (param5 != null) ? String(param5) : "";
         this.frame = param6;
         this.remove = false;

         var _loc1_lookupName:String = this.name + "0";
         this.stats = (BH && BH.getBitAniStats != null) ? BH.getBitAniStats(_loc1_lookupName, this.sub) : null;

         var _loc2_rotAmt:int = (this.stats && this.stats.rotAmt != null) ? int(this.stats.rotAmt) : 1;
         if(_loc2_rotAmt <= 1)
         {
            this.rotation = 0;
         }
         else
         {
            var _loc3_randIdx:int = int(UT.irand(0, _loc2_rotAmt - 1));
            if(_loc3_randIdx < 0)
            {
               _loc3_randIdx = 0;
            }
            else if(_loc3_randIdx >= _loc2_rotAmt)
            {
               _loc3_randIdx = _loc2_rotAmt - 1;
            }
            this.rotation = uint(_loc3_randIdx);
         }

         this.name = this.name + String(this.rotation);
         this.maxFrames = (this.stats && this.stats.frames != null && uint(this.stats.frames) > 0) ? uint(this.stats.frames) : this.frame;
         this.onEffectInit();
      }

      protected function onEffectInit() : void
      {
      }

      protected function onEffectTick() : void
      {
      }

      protected function onEffectComplete() : void
      {
      }

      protected function onEffectFrameRendered(pScreenX:Number, pScreenY:Number) : void
      {
      }

      public function EnterFrame() : void
      {
         if(this.remove)
         {
            return;
         }

         if(!this.game || !this.game.bitscreen || !this.game.arena)
         {
            this.remove = true;
            this.onEffectComplete();
            return;
         }

         var _loc1_screenX:Number = this.x + Number(this.game.arena.x);
         var _loc2_screenY:Number = this.y + Number(this.game.arena.y);
         if(this.game.bitscreen.paint != null)
         {
            this.game.bitscreen.paint(_loc1_screenX, _loc2_screenY, true, this.name, this.sub, this.frame);
         }
         this.onEffectFrameRendered(_loc1_screenX, _loc2_screenY);

         ++this.frame;
         if(this.frame > this.maxFrames)
         {
            this.remove = true;
            this.onEffectComplete();
            return;
         }

         this.onEffectTick();
      }
   }
}