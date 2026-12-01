package
{
   import flash.media.Sound;

   [Embed(source="/_assets/228_S_Medal.mp3")]
   public dynamic class S_Medal extends Sound
   {
      public function S_Medal()
      {
         super();
         this.onMedalSoundInit();
      }

      protected function onMedalSoundInit() : void
      {
      }
   }
}