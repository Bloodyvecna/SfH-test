package
{
   import flash.display.Sprite;
   import flash.events.Event;
   import flash.text.TextField;

   [Embed(source="/_assets/assets.swf", symbol="symbol1276")]
   public class NodeSpawn extends Sprite
   {
      public static var onSpawnInit:Function = null;

      public var txt_id:TextField;
      public var id:String = "";
      public var team:uint = 0;
      public var waypoint:NodeWaypoint;
      public var initialSpawned:Boolean;

      public function NodeSpawn()
      {
         super();
         this.refreshFromName();
         this.addEventListener(Event.ADDED_TO_STAGE, this.handleAddedToStage, false, 0, true);
         visible = false;
      }

      private function handleAddedToStage(param1:Event) : void
      {
         this.refreshFromName();
         if(NodeSpawn.onSpawnInit != null)
         {
            try
            {
               NodeSpawn.onSpawnInit(this);
            }
            catch(e:Error)
            {
            }
         }
      }

      public function refreshFromName() : void
      {
         var _loc1_:Array = name ? name.split("_") : [];
         this.id = (_loc1_.length > 0 && _loc1_[0] != null) ? String(_loc1_[0]) : "";

         if(_loc1_.length <= 1 || _loc1_[1] == null || String(_loc1_[1]) == "")
         {
            this.team = 0;
         }
         else
         {
            var _parsedTeam:Number = Number(_loc1_[1]);
            this.team = (!isNaN(_parsedTeam) && _parsedTeam >= 0) ? uint(_parsedTeam) : 0;
         }

         if(this.txt_id)
         {
            this.txt_id.text = this.id.toUpperCase();
         }
      }

      public function setWaypoint(param1:NodeWaypoint) : void
      {
         this.waypoint = param1;
      }
   }
}