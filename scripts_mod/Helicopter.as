package
{
   import flash.display.MovieClip;

   [Embed(source="/_assets/assets.swf", symbol="symbol1417")]
   public class Helicopter extends MovieClip
   {
      public var gun:MovieClip;

      public function Helicopter()
      {
         super();
         this.onHelicopterInit();
      }

      protected function onHelicopterInit() : void
      {
      }
   }
}