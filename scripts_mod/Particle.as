package
{
   public class Particle
   {
      private static const GRAVITY_HALF:Number = 0.5;
      private static const GRAVITY_ONE:Number = 1;
      private static const IMPACT_BOUNCE_MIN:Number = 0.2;
      private static const IMPACT_BOUNCE_MAX:Number = 0.5;
      private static const IMPACT_DECAY_FRAMES:uint = 20;
      private static const SNOW_TEST_START_FC:uint = 150;
      private static const SNOW_TEST_INTERVAL:uint = 3;
      private static const LEAF_SPIN_STEP:Number = 5;
      private static const LEAF_SWING_SPEED:Number = 2;
      private static const RAISE_LIFETIME_FC:uint = 20;
      private static const FULL_CIRCLE_DEG:Number = 360;
      private static const ALPHA_OPAQUE_MASK:uint = 0xFF000000;

      private var game:Game;
      public var remove:Boolean = false;
      private var behave:String;
      private var name:String;
      private var sub:String;
      private var x:Number;
      private var y:Number;
      private var hitFrame:uint;
      private var stats:Object;
      private var frame:uint;
      private var holdFrame:Boolean = false;
      private var xSpd:Number = 0;
      private var ySpd:Number = 0;
      private var xVel:Number = 0;
      private var yVel:Number = 0;
      private var extra:Object;
      private var hitCount:uint = 0;
      private var rotation:Number = 0;
      private var fc:uint = 0;

      public function Particle(param1:Game, param2:Number, param3:Number, param4:String, param5:uint, param6:Object, param7:String, param8:String, param9:uint)
      {
         super();
         this.game = param1;
         this.x = param2;
         this.y = param3;
         this.fc = 0;
         this.behave = param4;
         this.hitFrame = param5;
         this.name = param7;
         this.sub = param8;
         this.extra = !param6 ? {} : param6;
         this.remove = false;
         this.hitCount = 0;
         this.xSpd = 0;
         this.ySpd = 0;
         this.xVel = 0;
         this.yVel = 0;

         this.stats = (BH && BH.getBitAniStats != null) ? BH.getBitAniStats(this.name + "0", this.sub) : null;
         var _loc1_rotAmt:int = (this.stats && this.stats.rotAmt != null) ? int(this.stats.rotAmt) : 1;
         if(_loc1_rotAmt <= 1 || !UT || UT.irand == null)
         {
            this.rotation = 0;
         }
         else
         {
            this.rotation = Number(UT.irand(0, _loc1_rotAmt - 1));
         }

         if(!param9)
         {
            this.frame = 1;
            this.holdFrame = false;
         }
         else
         {
            this.frame = param9;
            this.holdFrame = true;
         }

         this.name = String(this.name || "") + String(this.rotation);
         this.initBehavior(param6);
         this.onParticleInit();
      }

      protected function onParticleInit() : void
      {
      }

      protected function onParticleTick() : void
      {
      }

      protected function onParticleRemove() : void
      {
      }

      private function normalizeAngleDelta(pAngle:Number) : Number
      {
         var _loc1_a:Number = pAngle % FULL_CIRCLE_DEG;
         if(_loc1_a > 180)
         {
            _loc1_a -= FULL_CIRCLE_DEG;
         }
         else if(_loc1_a < -180)
         {
            _loc1_a += FULL_CIRCLE_DEG;
         }
         return _loc1_a;
      }

      private function initBehavior(pRawExtra:Object) : void
      {
         if(!this.extra)
         {
            this.extra = {};
         }

         switch(this.behave)
         {
            case "fairy":
               this.extra.rot1 = Math.random() * FULL_CIRCLE_DEG;
               this.extra.rot2 = Math.random() * FULL_CIRCLE_DEG;
               break;

            case "waterdrop":
               this.holdFrame = true;
               this.xSpd = (UT && UT.rand != null) ? Number(UT.rand(-1, 1)) : 0;
               this.ySpd = (UT && UT.rand != null) ? Number(UT.rand(0, 1)) : 0;
               break;

            case "water":
               var _loc1_min:Number = (this.extra.min != null) ? Number(this.extra.min) : 0;
               var _loc2_max:Number = (this.extra.max != null) ? Number(this.extra.max) : 0;
               this.xSpd = (UT && UT.rand != null) ? Number(UT.rand(_loc1_min, _loc2_max)) : 0;
               this.ySpd = (UT && UT.rand != null) ? Number(UT.rand(-1, 3)) : 0;
               break;

            case "snow":
               this.xSpd = (UT && UT.rand != null) ? Number(UT.rand(0, 1)) : 0;
               this.ySpd = (UT && UT.rand != null) ? Number(UT.rand(3, 5)) : 3;
               break;

            case "shell":
               var _loc3_rot:Number = (this.extra.rot != null) ? Number(this.extra.rot) : 0;
               var _loc4_flip:Number = (this.extra.flip != null) ? Number(this.extra.flip) : 1;
               var _loc5_rand:Number = (UT && UT.rand != null) ? Number(UT.rand(-15, 15)) : 0;
               var _loc5_angle:Number = this.normalizeAngleDelta(_loc3_rot - 110 * _loc4_flip + _loc5_rand);
               this.xSpd = (UT && UT.xMoveToRot != null) ? Number(UT.xMoveToRot(_loc5_angle, 8)) : 0;
               this.ySpd = (UT && UT.yMoveToRot != null) ? Number(UT.yMoveToRot(_loc5_angle, 8)) : 0;
               break;

            case "spark":
               this.xSpd = (UT && UT.rand != null) ? Number(UT.rand(-2, 2)) : 0;
               this.ySpd = (UT && UT.rand != null) ? Number(UT.rand(-1, 3)) : 0;
               if(this.extra.xSpd != null && Number(this.extra.xSpd))
               {
                  this.xSpd = Number(this.extra.xSpd);
               }
               if(this.extra.ySpd != null && Number(this.extra.ySpd))
               {
                  this.ySpd = Number(this.extra.ySpd);
               }
               break;

            case "geiser":
               this.xSpd = (UT && UT.rand != null) ? Number(UT.rand(-2, 2)) : 0;
               this.ySpd = (UT && UT.rand != null) ? Number(UT.rand(-1, 0)) : 0;
               if(this.extra.xSpd != null && Number(this.extra.xSpd))
               {
                  this.xSpd = Number(this.extra.xSpd);
               }
               if(this.extra.ySpd != null && Number(this.extra.ySpd))
               {
                  this.ySpd = Number(this.extra.ySpd);
               }
               break;

            case "leaf":
               this.hitFrame = 10;
               this.xSpd = (UT && UT.rand != null) ? Number(UT.rand(0, 1)) : 0;
               this.ySpd = (UT && UT.rand != null) ? Number(UT.rand(0.5, 3)) : 1;
               this.rotation = Math.random() * FULL_CIRCLE_DEG;
               break;

            case "raise":
               var _loc6_spdMult:Number = (pRawExtra && pRawExtra.spd != null) ? Number(pRawExtra.spd) : 1;
               var _loc6_baseY:Number = (UT && UT.rand != null) ? Number(UT.rand(1, 3)) : 1;
               this.ySpd = _loc6_baseY * _loc6_spdMult;
               var _loc6_xSpdVal:Number = (this.extra.xspd != null) ? Number(this.extra.xspd) : 0;
               if(this.ySpd != 0 && _loc6_xSpdVal != 0 && !isNaN(_loc6_xSpdVal))
               {
                  this.xSpd = _loc6_xSpdVal;
               }
               else
               {
                  this.xSpd = 0;
               }
               break;

            case "move":
               this.ySpd = (this.extra.yspd != null) ? Number(this.extra.yspd) : 0;
               this.xSpd = (this.extra.xspd != null) ? Number(this.extra.xspd) : 0;
               break;

            case "fish":
               this.extra.rot1 = Math.random() * FULL_CIRCLE_DEG;
               this.extra.rot2 = Math.random() * FULL_CIRCLE_DEG;
               break;

            case "text":
               this.ySpd = -1;
               this.yVel = 20;
               this.holdFrame = true;
               this.frame = 1;
               break;

            case "slowText":
               this.ySpd = -0.7;
               this.yVel = 35;
               break;
         }
      }

      private function paintAtWorldPos(pPaintFrame:uint) : void
      {
         if(!this.game || !this.game.bitscreen || !this.game.arena)
         {
            return;
         }
         var _loc1_sx:Number = this.x + Number(this.game.arena.x);
         var _loc2_sy:Number = this.y + Number(this.game.arena.y);
         this.game.bitscreen.paint(_loc1_sx, _loc2_sy, true, this.name, this.sub, pPaintFrame);
      }

      private function updateBehavior() : void
      {
         var _loc1_i:uint = 0;

         if(!this.extra)
         {
            this.extra = {};
         }

         switch(this.behave)
         {
            case "fairy":
               this.extra.rot1 = this.normalizeAngleDelta(Number(this.extra.rot1) + 1);
               this.extra.rot2 = this.normalizeAngleDelta(Number(this.extra.rot2) + 2);
               if(UT && UT.xMoveToRot != null)
               {
                  this.x += Number(UT.xMoveToRot(Number(this.extra.rot1), 1));
               }
               if(UT && UT.yMoveToRot != null)
               {
                  this.y += Number(UT.yMoveToRot(Number(this.extra.rot2), 0.6));
               }
               this.paintAtWorldPos(this.frame);
               break;

            case "waterdrop":
               this.x += this.xSpd;
               this.y += this.ySpd;
               this.ySpd += GRAVITY_HALF;
               if(!this.hitCount && (this.hitTest() != 0 || this.hitTestPlayer()))
               {
                  this.y -= this.ySpd;
                  this.ySpd = 0;
                  this.hitCount = 1;
               }
               this.paintAtWorldPos(this.frame);
               if(this.hitCount)
               {
                  ++this.frame;
                  var _loc2_maxDropFrames:uint = (this.stats && this.stats.frames != null) ? uint(this.stats.frames) : this.frame;
                  if(this.frame == _loc2_maxDropFrames)
                  {
                     this.remove = true;
                  }
               }
               break;

            case "water":
               this.x += this.xSpd;
               this.y += this.ySpd;
               this.ySpd += GRAVITY_HALF;

               if(!this.hitCount)
               {
                  if(this.fc >= this.hitFrame && this.hitTest() != 0)
                  {
                     this.hitCount = 1;
                  }
                  if(this.game && this.game.units && UT && UT.inBox != null)
                  {
                     _loc1_i = 0;
                     var _loc1_uLen:uint = this.game.units.length;
                     while(_loc1_i < _loc1_uLen)
                     {
                        var _loc3_u:* = this.game.units[_loc1_i];
                        if(_loc3_u && !_loc3_u.dead)
                        {
                           if(UT.inBox(this.x, this.y, Number(_loc3_u.x) - 25, Number(_loc3_u.y) - 70, 50, 50))
                           {
                              this.hitCount = 1;
                           }
                        }
                        _loc1_i++;
                     }
                  }
               }

               if(this.hitCount == 1)
               {
                  this.xSpd *= 3;
                  this.y -= this.ySpd;
                  var _loc3_bounce:Number = (UT && UT.rand != null) ? Number(UT.rand(IMPACT_BOUNCE_MIN, IMPACT_BOUNCE_MAX)) : IMPACT_BOUNCE_MIN;
                  this.ySpd *= -_loc3_bounce;
                  if(this.game && this.game.createEffect != null)
                  {
                     this.game.createEffect(this.x, this.y, "snow_splash");
                  }
               }

               if(!this.hitCount)
               {
                  this.paintAtWorldPos(1);
               }
               else
               {
                  ++this.hitCount;
                  if(this.hitCount == IMPACT_DECAY_FRAMES)
                  {
                     this.remove = true;
                  }
                  this.paintAtWorldPos(uint(this.hitCount / 10) + 2);
               }
               break;

            case "snow":
               this.x += this.xSpd;
               this.y += this.ySpd;
               if(this.fc > SNOW_TEST_START_FC && (this.fc % SNOW_TEST_INTERVAL == 0) && this.hitTest() != 0)
               {
                  if(this.game && this.game.createEffect != null)
                  {
                     this.game.createEffect(this.x, this.y, "snow_splash");
                  }
                  this.remove = true;
               }
               this.paintAtWorldPos(this.frame);
               break;

            case "shell":
               this.x += this.xSpd;
               this.y += this.ySpd;
               this.ySpd += GRAVITY_ONE;
               if(this.hitTest() != 0)
               {
                  this.remove = true;
               }
               this.paintAtWorldPos(this.frame);
               break;

            case "spark":
               this.x += this.xSpd;
               this.y += this.ySpd;
               this.ySpd += GRAVITY_HALF;
               if(!this.hitCount && (this.hitTest() != 0 || this.hitTestPlayer()))
               {
                  this.xSpd *= 3;
                  this.y -= this.ySpd;
                  var _loc4_sparkBounce:Number = (UT && UT.rand != null) ? Number(UT.rand(IMPACT_BOUNCE_MIN, IMPACT_BOUNCE_MAX)) : IMPACT_BOUNCE_MIN;
                  this.ySpd *= -_loc4_sparkBounce;
                  this.hitCount = 1;
               }
               if(!this.hitCount)
               {
                  this.paintAtWorldPos(1);
               }
               else
               {
                  ++this.hitCount;
                  if(this.hitCount == IMPACT_DECAY_FRAMES)
                  {
                     this.remove = true;
                  }
                  this.paintAtWorldPos(uint(this.hitCount / 10) + 2);
               }
               break;

            case "geiser":
               this.x += this.xSpd;
               this.y += this.ySpd;
               this.ySpd += GRAVITY_HALF;
               if(!this.hitCount && (this.hitTest() != 0 || this.hitTestPlayer()))
               {
                  this.xSpd *= 10;
                  this.ySpd = (UT && UT.rand != null) ? Number(UT.rand(-2, 2)) : 0;
                  this.hitCount = 1;
               }
               if(!this.hitCount && this.ySpd > 0)
               {
                  this.hitCount = 1;
               }
               if(!this.hitCount)
               {
                  this.paintAtWorldPos(1);
               }
               else
               {
                  ++this.hitCount;
                  if(this.hitCount == IMPACT_DECAY_FRAMES)
                  {
                     this.remove = true;
                  }
                  this.paintAtWorldPos(uint(this.hitCount / 10) + 2);
               }
               break;

            case "leaf":
               this.rotation = this.normalizeAngleDelta(this.rotation + LEAF_SPIN_STEP);
               if(UT && UT.xMoveToRot != null)
               {
                  this.x += Number(UT.xMoveToRot(this.rotation, LEAF_SWING_SPEED));
               }
               this.x += this.xSpd;
               this.y += this.ySpd;
               if(this.fc >= this.hitFrame && this.hitTest() != 0)
               {
                  this.remove = true;
               }
               this.paintAtWorldPos(this.frame);
               break;

            case "raise":
               this.x += this.xSpd;
               this.y -= this.ySpd;
               if(this.fc == RAISE_LIFETIME_FC)
               {
                  this.remove = true;
               }
               this.paintAtWorldPos(this.frame);
               break;

            case "move":
               this.x += this.xSpd;
               this.y += this.ySpd;
               var _loc4_maxMoveFrames:uint = (this.stats && this.stats.frames != null) ? uint(this.stats.frames) : this.frame;
               if(this.frame == _loc4_maxMoveFrames)
               {
                  this.remove = true;
               }
               this.paintAtWorldPos(this.frame);
               break;

            case "fish":
               this.extra.rot1 = this.normalizeAngleDelta(Number(this.extra.rot1) + 0.4);
               this.extra.rot2 = this.normalizeAngleDelta(Number(this.extra.rot2) + 2);
               this.xVel = (UT && UT.xMoveToRot != null) ? Number(UT.xMoveToRot(Number(this.extra.rot1), 1)) : 0;
               this.yVel = (UT && UT.yMoveToRot != null) ? Number(UT.yMoveToRot(Number(this.extra.rot2), 0.1)) : 0;
               this.x += this.xVel;
               this.y += this.yVel;
               var _loc5_fishFrame:uint = (this.xVel <= 0) ? 2 : 1;
               this.paintAtWorldPos(_loc5_fishFrame);
               break;

            case "text":
            case "slowText":
               this.y += this.ySpd;
               this.paintAtWorldPos(this.frame);
               if(this.fc > this.yVel)
               {
                  this.remove = true;
               }
               break;
         }
      }

      private function advanceAnimationFrame() : void
      {
         if(this.holdFrame || this.remove)
         {
            return;
         }

         ++this.frame;
         var _loc1_maxFrames:uint = (this.stats && this.stats.frames != null) ? uint(this.stats.frames) : 1;
         if(_loc1_maxFrames > 0 && this.frame > _loc1_maxFrames)
         {
            this.frame = 1;
         }
      }

      public function EnterFrame() : void
      {
         if(this.remove)
         {
            return;
         }

         if(!this.game || !this.game.bitscreen || !this.game.arena)
         {
            this.remove = true;
            this.onParticleRemove();
            return;
         }

         ++this.fc;
         this.updateBehavior();
         this.advanceAnimationFrame();

         if(this.remove)
         {
            this.onParticleRemove();
         }
         else
         {
            this.onParticleTick();
         }
      }

      private function hitTest(param1:Number = 0, param2:Number = 0) : uint
      {
         if(this.fc < this.hitFrame)
         {
            return 0;
         }
         if(!this.game || !this.game.arena || !this.game.arena.wall)
         {
            return 0;
         }

         var _loc1_pixel:uint = uint(this.game.arena.wall.getPixel32(int(this.x + param1), int(this.y + param2)));
         if(_loc1_pixel != 0 && ((_loc1_pixel & ALPHA_OPAQUE_MASK) == ALPHA_OPAQUE_MASK))
         {
            return _loc1_pixel;
         }
         return 0;
      }

      private function hitTestPlayer() : Boolean
      {
         if(!this.game || !this.game.player || this.game.player.dead || !UT || UT.inBox == null)
         {
            return false;
         }
         if(this.fc < this.hitFrame)
         {
            return false;
         }

         var _loc1_px:Number = Number(this.game.player.x);
         var _loc2_py:Number = Number(this.game.player.y);
         var _loc3_topOffset:Number = (UT.rand != null) ? Number(UT.rand(55, 70)) : 60;
         return Boolean(UT.inBox(this.x, this.y, _loc1_px - 20, _loc2_py - _loc3_topOffset, 40, 50));
      }
   }
}