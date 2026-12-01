package
{
   import flash.display.Bitmap;
   import flash.display.BitmapData;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import flash.geom.Matrix;
   import flash.geom.Point;
   import flash.geom.Rectangle;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol1422")]
   public class Radar extends Sprite
   {
      public var radarcont:MovieClip;
      private var game:Game;
      private var bmp:Bitmap;
      private var dotbmp:Bitmap;
      private var data:BitmapData;
      private var dotdata:BitmapData;
      private var dotRect:Rectangle;
      private var scale:Number;
      
      public function Radar(param1:Game, param2:MovieClip)
      {
         super();
         this.game = param1;
         x = Main.WIDTH - 160;
         y = 0;
         this.scale = 0.1;
         this.data = new BitmapData(2880 * this.scale, 2880 * this.scale, true, 0);
         this.bmp = new Bitmap(this.data);
         if (this.radarcont)
         {
            this.radarcont.addChild(this.bmp);
         }
         this.dotdata = new BitmapData(160, 120, true, 0);
         this.dotbmp = new Bitmap(this.dotdata);
         addChild(this.dotbmp);
         this.dotRect = new Rectangle(0, 0, 160, 120);
         var _loc3_:Matrix = new Matrix();
         _loc3_.scale(this.scale, this.scale);
         if (param2 && this.data)
         {
            this.data.draw(param2, _loc3_);
         }
      }
      
      public function EnterFrame() : void
      {
         if (!this.dotdata || !this.game || !this.game.player)
         {
            return;
         }
         this.dotdata.fillRect(this.dotRect, 0);
         this.bmp.x = (this.game.player.x * -this.scale) + 80;
         this.bmp.y = this.game.player.y * -this.scale + 60;
         
         var _loc1_reveal:Boolean = false;
         if (this.game.killstreaks)
         {
            var _loc2_i:uint = 0;
            while (_loc2_i < this.game.killstreaks.length)
            {
               var _loc3_ks:* = this.game.killstreaks[_loc2_i];
               if (_loc3_ks is Killstreak_Radar)
               {
                  if (Boolean(_loc3_ks.unit.human) || Boolean(_loc3_ks.unit.team == 1))
                  {
                     _loc1_reveal = true;
                  }
               }
               if (_loc3_ks is Killstreak_Helicopter)
               {
                  this.paint(_loc3_ks.x * this.scale + this.bmp.x + 2, _loc3_ks.y * this.scale + this.bmp.y - 3, true, "radar0", "heli" + (_loc3_ks.unit.team != 2 ? "ally" : "enemy"));
               }
               _loc2_i++;
            }
         }
         
         if (this.game.units)
         {
            var _loc4_i:uint = 0;
            while (_loc4_i < this.game.units.length)
            {
               var _loc5_u:* = this.game.units[_loc4_i];
               if (Boolean(_loc5_u.human) && !_loc5_u.dead)
               {
                  this.paint(_loc5_u.x * this.scale + this.bmp.x + 2, _loc5_u.y * this.scale + this.bmp.y - 4, true, "radar0", "player");
               }
               else if (_loc5_u.team != 1)
               {
                  if (!_loc5_u.dead && _loc1_reveal)
                  {
                     this.paint(_loc5_u.x * this.scale + this.bmp.x + 2, _loc5_u.y * this.scale + this.bmp.y - 3, true, "radar0", "enemy");
                  }
               }
               else if (_loc5_u.dead)
               {
                  this.paint(_loc5_u.x * this.scale + this.bmp.x + 2, _loc5_u.y * this.scale + this.bmp.y - 4, true, "radar0", "allyskull");
               }
               else
               {
                  this.paint(_loc5_u.x * this.scale + this.bmp.x + 2, _loc5_u.y * this.scale + this.bmp.y - 4, true, "radar0", "ally");
               }
               _loc4_i++;
            }
         }
         
         if (MatchSettings.useMode == "dom" && this.game.arena && this.game.arena.holdpoints)
         {
            var _loc6_i:uint = 0;
            while (_loc6_i < this.game.arena.holdpoints.length)
            {
               var _loc7_hp:* = this.game.arena.holdpoints[_loc6_i];
               this.paint(_loc7_hp.x * this.scale + this.bmp.x + 2, _loc7_hp.y * this.scale + this.bmp.y - 3, true, "radar0", "flag" + _loc7_hp.curTeam);
               _loc6_i++;
            }
         }
         else if (MatchSettings.useMode == "ctf" && this.game.arena && this.game.arena.ctfflags)
         {
            var _loc8_i:uint = 0;
            while (_loc8_i < this.game.arena.ctfflags.length)
            {
               var _loc9_cf:* = this.game.arena.ctfflags[_loc8_i];
               if (!_loc9_cf.unitCaptured)
               {
                  this.paint(_loc9_cf.x * this.scale + this.bmp.x + 2, _loc9_cf.y * this.scale + this.bmp.y - 3, true, "radar0", "flag" + _loc9_cf.team);
               }
               _loc8_i++;
            }
         }
      }
      
      public function paint(param1:Number, param2:Number, param3:Boolean, param4:String, param5:String = "", param6:uint = 1) : void
      {
         if (!this.dotdata)
         {
            return;
         }
         var _loc7_bit:BitmapData = BH.getBit(param4, param5, param6);
         if (!_loc7_bit)
         {
            return;
         }
         var _loc8_pt:Point = !param3 ? new Point(param1, param2) : new Point(param1 - _loc7_bit.width / 2, param2 - _loc7_bit.height / 2);
         this.dotdata.copyPixels(_loc7_bit, new Rectangle(0, 0, _loc7_bit.width, _loc7_bit.height), _loc8_pt, null, null, true);
      }
      
      public function dispose() : void
      {
         if (this.bmp)
         {
            if (this.bmp.parent)
            {
               this.bmp.parent.removeChild(this.bmp);
            }
            this.bmp = null;
         }
         if (this.dotbmp)
         {
            if (this.dotbmp.parent)
            {
               this.dotbmp.parent.removeChild(this.dotbmp);
            }
            this.dotbmp = null;
         }
         if (this.data)
         {
            this.data.dispose();
            this.data = null;
         }
         if (this.dotdata)
         {
            this.dotdata.dispose();
            this.dotdata = null;
         }
      }
   }
}