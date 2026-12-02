package
{
   import flash.display.MovieClip;

   [Embed(source="/_assets/assets.swf", symbol="symbol1280")]
   public class NodePickup extends MovieClip
   {
      public var rim:MovieClip;
      public var game:Game;
      public var id:String;
      private var spawnTime:uint;
      public var taken:uint = 0;
      private var yRot:uint = 0;

      public function NodePickup()
      {
         super();
         var _loc1_:Array = name ? name.split("_") : [];
         this.id = (_loc1_.length > 0 && _loc1_[0] != null) ? String(_loc1_[0]) : "";

         if(_loc1_.length > 1 && _loc1_[1] != null && String(_loc1_[1]) != "")
         {
            var _parsedSpawn:Number = Number(_loc1_[1]);
            this.spawnTime = !isNaN(_parsedSpawn) && _parsedSpawn >= 0 ? uint(_parsedSpawn) : 10;
         }
         else
         {
            this.spawnTime = 10;
         }

         try
         {
            switch(this.id)
            {
               case "ammo":
               case "ammobig":
                  gotoAndStop("yellow");
                  break;
               case "health":
               case "healthbig":
                  gotoAndStop("green");
                  break;
            }
         }
         catch(e:Error)
         {
         }
      }

      public function EnterFrame() : void
      {
         if(this.taken > 0)
         {
            this.taken--;
            alpha = 0.5;
            if(this.rim && this.rim.stop != null)
            {
               try
               {
                  this.rim.stop();
               }
               catch(e:Error)
               {
               }
            }
         }
         else
         {
            this.yRot = (this.yRot + 5) % 360;
            if(this.game && this.game.bitscreen && this.game.bitscreen.paint != null && this.game.arena && UT && UT.yMoveToRot != null)
            {
               try
               {
                  var _bobOffset:Number = Number(UT.yMoveToRot(this.yRot, 4));
                  if(isNaN(_bobOffset))
                  {
                     _bobOffset = 0;
                  }
                  this.game.bitscreen.paint(
                     x + Number(this.game.arena.x) + rotation * 0.5,
                     y + Number(this.game.arena.y) - 30 - _bobOffset,
                     true,
                     "pickups0",
                     this.id
                  );
               }
               catch(e:Error)
               {
               }
            }
            alpha = 1;
            if(this.rim && this.rim.play != null)
            {
               try
               {
                  this.rim.play();
               }
               catch(e:Error)
               {
               }
            }
         }
      }

      public function getPickup(param1:Unit) : void
      {
         if(!param1)
         {
            return;
         }

         switch(this.id)
         {
            case "health":
               if(param1.human && SH && SH.playSound != null)
               {
                  SH.playSound(S_Heal);
               }
               if(param1.status && param1.status.heal != null)
               {
                  param1.status.heal(Number(param1.status.hpMax) * 0.5);
               }
               break;
            case "healthbig":
               if(param1.human && SH && SH.playSound != null)
               {
                  SH.playSound(S_Heal);
               }
               if(param1.status && param1.status.heal != null)
               {
                  param1.status.heal(Number(param1.status.hpMax));
               }
               break;
            case "ammo":
               if(param1.human && SH && SH.playSound != null)
               {
                  SH.playSound(S_Equip);
               }
               if(param1.gun && param1.gun.addAmmo != null)
               {
                  param1.gun.addAmmo(0.5);
               }
               break;
            case "ammobig":
               if(param1.human && SH && SH.playSound != null)
               {
                  SH.playSound(S_Equip);
               }
               if(param1.gun && param1.gun.addAmmo != null)
               {
                  param1.gun.addAmmo(1);
               }
               break;
         }

         this.taken = this.spawnTime * 30;
      }
   }
}