package
{
   import flash.display.Sprite;
   import flash.events.Event;
   import flash.text.TextField;

   [Embed(source="/_assets/assets.swf", symbol="symbol1268")]
   public class NodeAiAction extends Sprite
   {
      public static var onNodeReady:Function = null;

      public var txt_con:TextField;
      public var txt_action:TextField;
      public var con:String = "";
      public var action:String = "";

      public function NodeAiAction()
      {
         super();
         this.refreshFromName();
         this.addEventListener(Event.ADDED_TO_STAGE, this.handleAddedToStage, false, 0, true);
         visible = false;
      }

      private function handleAddedToStage(param1:Event) : void
      {
         this.refreshFromName();
         if(NodeAiAction.onNodeReady != null)
         {
            try
            {
               NodeAiAction.onNodeReady(this);
            }
            catch(e:Error)
            {
            }
         }
      }

      public function refreshFromName() : void
      {
         var _loc1_:Array = name ? name.split("_") : [];
         this.action = (_loc1_.length > 0 && _loc1_[0] != null) ? String(_loc1_[0]) : "";
         this.con = (_loc1_.length > 1 && _loc1_[1] != null) ? String(_loc1_[1]) : "";

         if(this.txt_con)
         {
            this.txt_con.text = this.con.toUpperCase();
         }

         var _actionLabel:String = "";
         switch(this.action)
         {
            case "c":
               _actionLabel = "Crouch";
               break;
            case "j":
               _actionLabel = "Jump";
               break;
            case "fp":
               _actionLabel = "Fix P";
               break;
            case "fc":
               _actionLabel = "Fix C";
               break;
            case "fd":
               _actionLabel = "Fix D";
               break;
            default:
               _actionLabel = this.action;
               break;
         }

         if(this.txt_action)
         {
            this.txt_action.text = _actionLabel;
         }
      }
   }
}