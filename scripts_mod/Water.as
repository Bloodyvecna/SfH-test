package
{
   import flash.display.MovieClip;
   import flash.display.Shape;

   public class Water extends Shape
   {
      private static const SEGMENT_WIDTH:Number = 20;
      private static const DEFAULT_MASS:Number = 10;
      private static const AMBIENT_WAVE_INTERVAL:uint = 20;
      private static const WAVE_STIFFNESS:Number = 5;
      private static const WAVE_DAMPING:Number = 1.05;
      private static const WAVE_COUPLING:Number = 0.7;
      private static const DEFAULT_WATER_COLOR:uint = 0x3399FF;

      private var game:Game;
      private var dots:Array;
      private var waterSet:Boolean = false;
      private var MC:MovieClip;
      private var fc:uint = 0;

      public function Water(param1:Game)
      {
         super();
         this.game = param1;
         this.dots = [];
         this.fc = 0;
         blendMode = "hardlight";
      }

      protected function onWaterInit() : void
      {
      }

      protected function onWaterTick() : void
      {
      }

      protected function onWaterDisabled() : void
      {
      }

      public function setWater(param1:MovieClip) : void
      {
         if(!param1)
         {
            this.disableWater(null);
            return;
         }

         this.MC = param1;
         this.MC.visible = false;
         this.dots = [];

         var _loc1_width:Number = Number(this.MC.width);
         var _loc2_baseX:Number = Number(this.MC.x);
         var _loc3_baseY:Number = Number(this.MC.y);
         var _loc4_count:uint = (_loc1_width > 0) ? uint(Math.floor(_loc1_width / SEGMENT_WIDTH)) : 0;
         var _loc5_i:uint = 0;

         while(_loc5_i < _loc4_count)
         {
            var _loc6_dot:Object = {};
            _loc6_dot.x = _loc5_i * SEGMENT_WIDTH + _loc2_baseX;
            _loc6_dot.y = _loc3_baseY;
            _loc6_dot.oy = _loc3_baseY;
            _loc6_dot.toY = _loc3_baseY;
            _loc6_dot.yVel = 0;
            _loc6_dot.yAcc = 0;
            _loc6_dot.mass = DEFAULT_MASS;
            this.dots.push(_loc6_dot);
            _loc5_i++;
         }

         this.waterSet = (this.dots.length > 0);
         if(this.waterSet)
         {
            this.onWaterInit();
         }
      }

      public function disableWater(param1:MovieClip) : void
      {
         this.MC = param1;
         if(this.MC)
         {
            this.MC.visible = false;
         }
         this.dots = [];
         this.waterSet = false;
         graphics.clear();
         this.onWaterDisabled();
      }

      public function inWater(param1:Number, param2:Number) : Boolean
      {
         if(!this.waterSet || !this.MC || !UT || UT.inBox == null)
         {
            return false;
         }
         return Boolean(UT.inBox(param1, param2, Number(this.MC.x), Number(this.MC.y), Number(this.MC.width), Number(this.MC.height)));
      }

      public function startWave(param1:int, param2:Number) : void
      {
         if(!this.waterSet || !this.dots)
         {
            return;
         }
         if(param1 < 0 || param1 >= this.dots.length)
         {
            return;
         }
         if(this.dots[param1])
         {
            this.dots[param1].yVel = param2;
         }
      }

      public function startWaveAtPos(param1:Number, param2:Number) : void
      {
         if(!this.waterSet || !this.MC || !this.dots)
         {
            return;
         }
         var _loc1_idx:int = int(Math.round((param1 - Number(this.MC.x)) / SEGMENT_WIDTH));
         this.startWave(_loc1_idx, param2);
      }

      private function applyUnitWaveInteractions() : void
      {
         if(!this.game || !this.game.units || !this.MC)
         {
            return;
         }

         var _loc1_i:uint = 0;
         var _loc1_len:uint = this.game.units.length;
         while(_loc1_i < _loc1_len)
         {
            var _loc2_unit:* = this.game.units[_loc1_i];
            if(_loc2_unit && !_loc2_unit.dead)
            {
               var _loc3_ux:Number = Number(_loc2_unit.x);
               var _loc4_uy:Number = Number(_loc2_unit.y);
               if(this.inWater(_loc3_ux, _loc4_uy))
               {
                  var _loc5_idx:int = int(Math.round((_loc3_ux - Number(this.MC.x)) / SEGMENT_WIDTH));
                  var _loc6_mov:* = _loc2_unit.mov;
                  if(_loc6_mov)
                  {
                     var _loc7_yVel:Number = Number(_loc6_mov.yVel);
                     var _loc8_xVel:Number = Number(_loc6_mov.xVel);
                     if(Boolean(_loc6_mov.jumping) && _loc7_yVel > 0)
                     {
                        this.startWave(_loc5_idx, 4);
                     }
                     else if(Boolean(_loc6_mov.jumping) && _loc7_yVel < 0)
                     {
                        this.startWave(_loc5_idx, -5);
                     }
                     else if(_loc8_xVel > 0)
                     {
                        this.startWave(_loc5_idx + 1, 2);
                        this.startWave(_loc5_idx + 3, -2);
                        this.startWave(_loc5_idx - 1, -1);
                     }
                     else if(_loc8_xVel < 0)
                     {
                        this.startWave(_loc5_idx - 1, 2);
                        this.startWave(_loc5_idx - 3, -2);
                        this.startWave(_loc5_idx + 1, -1);
                     }
                     else if(Boolean(_loc6_mov.crouching))
                     {
                        this.startWave(_loc5_idx, 0.5);
                     }
                  }
               }
            }
            _loc1_i++;
         }
      }

      private function stepWaveSimulation() : void
      {
         if(!this.dots || this.dots.length == 0)
         {
            return;
         }

         var _loc1_len:uint = uint(this.dots.length);
         var _loc2_i:uint = 0;

         while(_loc2_i < _loc1_len)
         {
            var _loc3_dot:Object = this.dots[_loc2_i];
            if(_loc3_dot)
            {
               var _loc4_delta:Number = 0;
               var _loc5_force:Number = 0;

               if(_loc2_i > 0 && this.dots[_loc2_i - 1])
               {
                  _loc4_delta = Number(this.dots[_loc2_i - 1].y) - Number(_loc3_dot.y);
                  _loc5_force += _loc4_delta * -WAVE_COUPLING;
               }
               if(_loc2_i < _loc1_len - 1 && this.dots[_loc2_i + 1])
               {
                  _loc4_delta = Number(_loc3_dot.y) - Number(this.dots[_loc2_i + 1].y);
                  _loc5_force += _loc4_delta * WAVE_COUPLING;
               }

               _loc4_delta = Number(_loc3_dot.y) - Number(_loc3_dot.oy);
               _loc5_force += (WAVE_COUPLING / WAVE_STIFFNESS) * _loc4_delta;

               var _loc6_mass:Number = Number(_loc3_dot.mass);
               _loc3_dot.yAcc = (_loc6_mass != 0) ? (-_loc5_force / _loc6_mass) : 0;
               _loc3_dot.yVel = Number(_loc3_dot.yVel) + Number(_loc3_dot.yAcc);
               _loc3_dot.toY = Number(_loc3_dot.toY) + Number(_loc3_dot.yVel);
               _loc3_dot.yVel = Number(_loc3_dot.yVel) / WAVE_DAMPING;
            }
            _loc2_i++;
         }

         _loc2_i = 0;
         while(_loc2_i < _loc1_len)
         {
            var _loc7_dot:Object = this.dots[_loc2_i];
            if(_loc7_dot)
            {
               _loc7_dot.y = _loc7_dot.toY;
            }
            _loc2_i++;
         }
      }

      private function renderWaterSurface() : void
      {
         if(!this.MC || !this.dots || this.dots.length == 0)
         {
            return;
         }

         var _loc1_color:uint = DEFAULT_WATER_COLOR;
         if(MatchSettings && MatchSettings.useMap && MatchSettings.useMap.water != null)
         {
            _loc1_color = uint(MatchSettings.useMap.water);
         }

         var _loc2_first:Object = this.dots[0];
         var _loc3_last:Object = this.dots[this.dots.length - 1];
         if(!_loc2_first || !_loc3_last)
         {
            return;
         }

         graphics.clear();
         graphics.lineStyle(2, _loc1_color, 1);
         graphics.beginFill(_loc1_color, 0.8);
         graphics.moveTo(Number(_loc2_first.x), Number(_loc2_first.y));

         var _loc4_i:uint = 1;
         var _loc4_len:uint = this.dots.length;
         while(_loc4_i < _loc4_len)
         {
            var _loc5_prev:Object = this.dots[_loc4_i - 1];
            var _loc6_curr:Object = this.dots[_loc4_i];
            if(_loc5_prev && _loc6_curr)
            {
               var _loc7_midX:Number = (Number(_loc5_prev.x) + Number(_loc6_curr.x)) * 0.5;
               var _loc8_midY:Number = (Number(_loc5_prev.y) + Number(_loc6_curr.y)) * 0.5;
               if(_loc4_i == 1)
               {
                  graphics.lineTo(_loc7_midX, _loc8_midY);
               }
               else if(_loc4_i < _loc4_len - 1)
               {
                  graphics.curveTo(Number(_loc5_prev.x), Number(_loc5_prev.y), _loc7_midX, _loc8_midY);
               }
            }
            _loc4_i++;
         }

         var _loc9_mcX:Number = Number(this.MC.x);
         var _loc10_mcY:Number = Number(this.MC.y);
         var _loc11_mcW:Number = Number(this.MC.width);
         var _loc12_mcH:Number = Number(this.MC.height);

         graphics.lineTo(Number(_loc3_last.x), Number(_loc3_last.y));
         graphics.lineTo(_loc9_mcX + _loc11_mcW, _loc10_mcY + _loc12_mcH);
         graphics.lineTo(_loc9_mcX, _loc10_mcY + _loc12_mcH);
         graphics.lineTo(Number(_loc2_first.x), Number(_loc2_first.y));
         graphics.endFill();
      }

      public function EnterFrame() : void
      {
         if(!this.waterSet || !this.dots || this.dots.length == 0)
         {
            return;
         }

         ++this.fc;

         if(this.fc % AMBIENT_WAVE_INTERVAL == 0)
         {
            this.startWave(0, 2);
            this.startWave(int(this.dots.length) - 1, 2);
            this.startWave(int(this.dots.length * 0.5), 1);
         }

         this.applyUnitWaveInteractions();
         this.stepWaveSimulation();
         this.renderWaterSurface();
         this.onWaterTick();
      }
   }
}