package
{
   import flash.display.Sprite;
   import flash.events.Event;
   import flash.text.TextField;

   [Embed(source="/_assets/assets.swf", symbol="symbol1273")]
   public class NodeWaypoint extends Sprite
   {
      public static var onWaypointInit:Function = null;

      public var txt_con:TextField;
      public var txt_id:TextField;
      public var arena:Arena;
      public var id:String = "";
      public var con:String = "";
      public var connects:Array;
      public var actionBoxes:Array;

      public function NodeWaypoint()
      {
         super();
         this.actionBoxes = [];
         this.connects = [];
         this.refreshFromName();
         this.addEventListener(Event.ADDED_TO_STAGE, this.handleAddedToStage, false, 0, true);
         visible = false;
      }

      private function handleAddedToStage(param1:Event) : void
      {
         this.refreshFromName();
         if(NodeWaypoint.onWaypointInit != null)
         {
            try
            {
               NodeWaypoint.onWaypointInit(this);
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
         this.con = (_loc1_.length > 1 && _loc1_[1] != null) ? String(_loc1_[1]) : "";

         if(this.txt_id)
         {
            this.txt_id.text = this.id.toUpperCase();
         }
         if(this.txt_con)
         {
            this.txt_con.text = this.con;
         }
      }

      public function setConnectors(param1:Object) : void
      {
         if(!param1 || !this.con)
         {
            return;
         }
         if(!(this.connects is Array))
         {
            this.connects = [];
         }
         var _loc2_:uint = 0;
         while(_loc2_ < this.con.length)
         {
            var _target:* = param1[this.con.charAt(_loc2_)];
            if(_target != null && this.connects.indexOf(_target) == -1)
            {
               this.connects.push(_target);
            }
            _loc2_++;
         }
      }

      public function showConnectors(param1:Boolean) : void
      {
         if(!this.arena || !this.arena.botCont || !this.arena.botCont.graphics)
         {
            return;
         }

         if(!param1)
         {
            this.arena.botCont.graphics.clear();
            return;
         }

         var _loc2_:uint = 0;
         if(this.connects is Array)
         {
            while(_loc2_ < this.connects.length)
            {
               var _conn:* = this.connects[_loc2_];
               if(_conn != null)
               {
                  this.arena.botCont.graphics.lineStyle(3, 16776960, 0.3);
                  this.arena.botCont.graphics.moveTo(x, y - 20);
                  this.arena.botCont.graphics.lineTo((x + _conn.x) * 0.5, (y + _conn.y) * 0.5 - 20);
               }
               _loc2_++;
            }
         }

         _loc2_ = 0;
         if(this.actionBoxes is Array)
         {
            while(_loc2_ < this.actionBoxes.length)
            {
               var _box:* = this.actionBoxes[_loc2_];
               if(_box != null)
               {
                  this.arena.botCont.graphics.lineStyle(3, 16751103, 0.3);
                  this.arena.botCont.graphics.moveTo(x, y - 20);
                  this.arena.botCont.graphics.lineTo(_box.x + _box.width * 0.5, _box.y + _box.height * 0.5);
               }
               _loc2_++;
            }
         }
      }

      public function setActionBox(param1:NodeAiAction) : void
      {
         if(!param1)
         {
            return;
         }
         if(!(this.actionBoxes is Array))
         {
            this.actionBoxes = [];
         }
         if(this.actionBoxes.indexOf(param1) == -1)
         {
            this.actionBoxes.push(param1);
         }
      }
   }
}