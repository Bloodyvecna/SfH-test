package
{
   import flash.display.Sprite;
   import flash.text.TextField;

   [Embed(source="/_assets/assets.swf", symbol="symbol1276")]
   public class NodeSpawn extends Sprite
   {
      public var txt_id:TextField;
      public var id:String;
      public var team:uint;
      public var waypoint:NodeWaypoint;
      public var initialSpawned:Boolean;

      public function NodeSpawn()
      {
         super();
         var _loc1_:Array = name ? name.split("_") : [];
         this.id = (_loc1_.length > 0 && _loc1_[0] != null) ? String(_loc1_[0]) : "";

         if(_loc1_.length <= 1 || _loc1_[1] == null || String(_loc1_[1]) == "")
         {
            this.team = 0;
         }
         else
         {
            var _parsedTeam:Number = Number(_loc1_[1]);
            this.team = !isNaN(_parsedTeam) && _parsedTeam >= 0 ? uint(_parsedTeam) : 0;
         }

         if(this.txt_id)
         {
            this.txt_id.text = this.id.toUpperCase();
         }

         visible = false;
      }

      public function setWaypoint(param1:NodeWaypoint) : void
      {
         this.waypoint = param1;
      }
   }
}