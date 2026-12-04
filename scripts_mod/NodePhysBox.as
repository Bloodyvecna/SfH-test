package
{
   import flash.display.Sprite;
   import flash.events.Event;

   [Embed(source="/_assets/assets.swf", symbol="symbol1263")]
   public class NodePhysBox extends Sprite
   {
      public static var onPhysBoxInit:Function = null;

      public function NodePhysBox()
      {
         super();
         visible = false;
         this.addEventListener(Event.ADDED_TO_STAGE, this.handleAddedToStage, false, 0, true);
      }

      private function handleAddedToStage(param1:Event) : void
      {
         if(NodePhysBox.onPhysBoxInit != null)
         {
            try
            {
               NodePhysBox.onPhysBoxInit(this);
            }
            catch(e:Error)
            {
            }
         }
      }
   }
}