package
{
   import flash.media.SoundChannel;
   import flash.media.SoundTransform;

   public class SH
   {
      public static var chan:SoundChannel;
      public static var sound:*;
      public static var replayAt:Number;

      private static var voiceChan:SoundChannel;
      private static var soundChan:SoundChannel;
      private static var soundVolLow:SoundTransform;
      private static var soundVol:SoundTransform;
      private static var soundVolLoud:SoundTransform;
      private static var noVol:SoundTransform;

      private static var musicClass:*;
      private static var musicChan:SoundChannel;
      private static var musicVol:SoundTransform;

      private static var fadeClass:*;
      private static var fadeChan:SoundChannel;
      private static var fadeVol:SoundTransform;

      public static var songList:Array;
      public static var songNames:Array;

      private static var useLowVol:Boolean;
      private static const maxVolume:Number = 0.8;

      public function SH()
      {
         super();
      }

      public static function onSoundPlayed(pType:String, pSoundClass:*) : void
      {
      }

      public static function Init() : void
      {
         soundVolLow = new SoundTransform();
         soundVolLow.volume = 0.15;
         soundVol = new SoundTransform();
         soundVol.volume = 0.4;
         soundVolLoud = new SoundTransform();
         soundVolLoud.volume = 0.9;
         noVol = new SoundTransform();
         noVol.volume = 0;
         musicVol = new SoundTransform();
         musicVol.volume = maxVolume;
         fadeVol = new SoundTransform();
         fadeVol.volume = 0;

         songList = [M_Plane, M_Rocket, M_Train, M_Boss, M_Theme, M_Slow];
         songNames = ["Rose at Midnight", "Rocket Race", "Rose at Eclipse", "Rising Sun", "A Hero Emerges", "Slow Victory"];
      }

      public static function playSound(param1:*, param2:Boolean = false) : void
      {
         if(!param1 || !SD || !SD.sound)
         {
            return;
         }
         var _loc3_snd:* = new param1();
         if(!_loc3_snd || !_loc3_snd.play)
         {
            return;
         }
         soundChan = _loc3_snd.play();
         if(soundChan)
         {
            if(!useLowVol)
            {
               soundChan.soundTransform = !param2 ? soundVol : soundVolLoud;
            }
            else
            {
               soundChan.soundTransform = !param2 ? soundVolLow : soundVol;
            }
         }
         onSoundPlayed("sfx", param1);
      }

      public static function playVoice(param1:*) : void
      {
         if(!param1 || !SD || !SD.voices)
         {
            return;
         }
         if(voiceChan)
         {
            voiceChan.stop();
         }
         var _loc2_v:* = new param1();
         if(!_loc2_v || !_loc2_v.play)
         {
            return;
         }
         voiceChan = _loc2_v.play();
         if(voiceChan && soundVolLoud)
         {
            voiceChan.soundTransform = soundVolLoud;
         }
         onSoundPlayed("voice", param1);
      }

      public static function playMusic(param1:*, param2:Boolean = false) : void
      {
         if(!param1 || musicClass == param1)
         {
            return;
         }

         var _loc3_musicOn:Boolean = Boolean(SD && SD.music);

         if(musicClass)
         {
            if(fadeChan)
            {
               fadeChan.stop();
            }
            if(!fadeVol)
            {
               fadeVol = new SoundTransform();
            }
            fadeVol.volume = (!_loc3_musicOn || param2) ? 0 : maxVolume;
            fadeClass = musicClass;
            fadeChan = musicChan;
            if(fadeChan)
            {
               fadeChan.soundTransform = fadeVol;
            }
         }
         else
         {
            param2 = true;
         }

         if(!musicVol)
         {
            musicVol = new SoundTransform();
         }
         musicVol.volume = (param2 && _loc3_musicOn) ? maxVolume : 0;
         musicClass = param1;

         var _loc4_m:* = new musicClass();
         if(_loc4_m && _loc4_m.play)
         {
            musicChan = _loc4_m.play(0, 1000);
            if(musicChan)
            {
               musicChan.soundTransform = musicVol;
            }
         }
         onSoundPlayed("music", param1);
      }

      public static function EnterFrame() : void
      {
         var _loc1_:Number = NaN;
         var _loc2_musicOn:Boolean = Boolean(SD && SD.music);
         var _loc3_voicesOn:Boolean = Boolean(SD && SD.voices);

         useLowVol = false;

         if(fadeClass)
         {
            if(!fadeVol || fadeVol.volume <= 0)
            {
               fadeClass = null;
               if(fadeChan)
               {
                  fadeChan.stop();
               }
            }
            else
            {
               fadeVol.volume -= 0.025;
               if(fadeVol.volume < 0)
               {
                  fadeVol.volume = 0;
               }
               if(fadeChan)
               {
                  fadeChan.soundTransform = fadeVol;
               }
            }
         }

         if(musicClass && musicVol)
         {
            if(!_loc2_musicOn)
            {
               if(musicVol.volume > 0)
               {
                  musicVol.volume -= 0.025;
                  if(musicVol.volume < 0)
                  {
                     musicVol.volume = 0;
                  }
               }
            }
            else
            {
               _loc1_ = maxVolume;
               if(
                  Main.curClass is Game &&
                  MatchSettings &&
                  MatchSettings.isCampaign &&
                  MatchSettings.caType == 0 &&
                  Main.curClass.hud &&
                  Main.curClass.hud.msgTimer &&
                  _loc3_voicesOn
               )
               {
                  useLowVol = true;
               }
               if(useLowVol)
               {
                  _loc1_ = 0.4;
               }
               if(musicVol.volume < _loc1_ + 0.05)
               {
                  musicVol.volume += 0.05;
               }
               if(musicVol.volume > _loc1_ - 0.025)
               {
                  musicVol.volume = musicVol.volume - 0.025;
               }
               if(musicVol.volume < 0)
               {
                  musicVol.volume = 0;
               }
               else if(musicVol.volume > maxVolume)
               {
                  musicVol.volume = maxVolume;
               }
            }
         }

         if(musicChan && musicVol)
         {
            musicChan.soundTransform = musicVol;
         }
      }

      public static function updateMusicVolume() : void
      {
         if(!fadeVol)
         {
            fadeVol = new SoundTransform();
         }
         if(!musicVol)
         {
            musicVol = new SoundTransform();
         }
         fadeVol.volume = 0;
         musicVol.volume = (SD && SD.music) ? 0 : maxVolume;
      }
   }
}