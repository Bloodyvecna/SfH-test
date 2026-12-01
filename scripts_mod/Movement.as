package
{
   public class Movement
   {
      private static const HARD_FALL_FRAMES:uint = 39;
      private static const MAX_COLLISION_STEPS:uint = 32;
      private static const PARACHUTE_GRAV_MULT:Number = 0.2;
      
      private var unit:Unit;
      
      public var xVel:Number = 0;
      public var xVelSlide:Number = 0;
      public const xAcc:Number = 1.8;
      public const xBrake:Number = 1.7;
      public const xCrouchBrake:Number = 0.5;
      public const xAirAcc:Number = 1.4;
      public const xAirBrake:Number = 0.4;
      public const xMax:Number = 9.5;
      public const xCrouchMax:Number = 4;
      public var yVel:Number = 0;
      public const yGrav:Number = 0.8;
      public const yMax:Number = 20;
      public const yJump:Number = 13;
      public const yJumpBoost:Number = 6;
      public const yDjump:Number = 10;
      public var manualJump:Boolean = false;
      public var jumping:Boolean = false;
      public var crouching:Boolean = false;
      public var tiltL:Number = 0;
      public var tiltR:Number = 0;
      public var modSpeed:Number = 1;
      public var modMax:Number = 1;
      public var modBrake:Number = 1;
      public var modJump:Number = 1;
      public var modSlide:Number = 0;
      public var modMove:Number = 0;
      public var modGrav:Number = 1;
      public var modMegaJump:Boolean = false;
      public var climb:int = 0;
      public var climbSize:uint = 0;
      private var falltimer:uint = 0;
      public var landHard:Boolean = false;
      public var noJump:Boolean = false;
      public var parachute:Boolean = false;
      
      public function Movement(param1:Unit)
      {
         super();
         this.unit = param1;
         this.reset();
      }
      
      protected function canPerformJump(pClimbDir:int) : Boolean
      {
         return true;
      }
      
      protected function applyCustomMovementTick() : void
      {
      }
      
      public function reset() : void
      {
         this.resetMods();
         this.manualJump = false;
         this.jumping = false;
         this.crouching = false;
         this.falltimer = 0;
         this.climb = 0;
         this.climbSize = 0;
         this.xVel = 0;
         this.xVelSlide = 0;
         this.yVel = 0;
         this.parachute = false;
         if (this.unit && this.unit.unitInfo && this.unit.unitInfo.extra && this.unit.unitInfo.extra.parachute)
         {
            this.parachute = true;
            if (this.unit.unitInfo.extra.paraOnce)
            {
               this.unit.unitInfo.extra.parachute = false;
            }
         }
      }
      
      public function resetMods() : void
      {
         this.modMegaJump = false;
         this.modSpeed = 1;
         this.modMax = 1;
         this.modBrake = 1;
         this.modJump = 1;
         this.modGrav = 1;
         this.modSlide = 0;
         this.modMove = 0;
      }
      
      public function doJump(param1:int = 0) : void
      {
         if (!this.unit || !this.unit.game || !this.unit.game.gameStarted)
         {
            return;
         }
         if (this.crouching || this.climb || this.landHard)
         {
            return;
         }
         if (!this.canPerformJump(param1))
         {
            return;
         }
         if (this.unit.constAnim)
         {
            this.unit.game.createParticle(
               this.unit.x,
               this.unit.y - 120,
               "move",
               0,
               {"xspd": -50, "yspd": 0},
               this.unit.constAnim,
               "animate"
            );
            this.unit.constAnim = "";
         }
         this.parachute = false;
         if (!param1)
         {
            if (!this.jumping && !this.noJump)
            {
               this.unit.y -= this.yJumpBoost;
               this.yVel -= this.yJump * this.modJump;
               this.jumping = true;
               this.manualJump = true;
               if (this.unit.MC)
               {
                  this.unit.MC.goto("jump");
               }
            }
         }
         else
         {
            this.climb = param1;
            this.yVel = this.climbSize == 2 ? -10 : -7;
            if (this.unit.MC)
            {
               this.unit.MC.goto("climb" + (this.climbSize != 1 ? "big" : "small"));
            }
         }
      }
      
      private function toggleCrouch(param1:Boolean) : void
      {
         var _loc2_changed:Boolean = param1 != this.crouching;
         this.crouching = param1;
         if (_loc2_changed && this.unit && this.unit.gun)
         {
            this.unit.gun.setShieldPos();
         }
      }
      
      public function EnterFrame() : void
      {
         if (!this.unit || !this.unit.game || !this.unit.game.gameStarted || !this.unit.unitInfo)
         {
            return;
         }
         var _loc4_targetRot:Number = 0;
         var _loc5_brake:Number = 0;
         var _loc6_:uint = 0;
         var _loc7_steps:uint = 0;
         var _loc1_wantCrouch:Boolean = !this.jumping && Boolean(this.unit.keys & this.unit.DOWN) && !this.landHard;
         var _loc2_blockedOverhead:Boolean = this.crouching && (Boolean(this.hitTest(-17, -45)) || Boolean(this.hitTest(17, -45)));
         this.toggleCrouch(_loc1_wantCrouch || _loc2_blockedOverhead);
         var _loc3_effGravMod:Number = this.modGrav * (this.parachute ? PARACHUTE_GRAV_MULT : 1);
         var _loc1_backSuffix:String = "back";
         var _loc2_runType:String = String(this.unit.unitInfo.runType || "");
         var _loc3_noAim:Boolean = Boolean(this.unit.human && this.unit.unitInfo.extra && this.unit.unitInfo.extra.noAim);
         
         if (Boolean(this.unit.keys & this.unit.LEFT) && !this.landHard)
         {
            if (_loc3_noAim)
            {
               this.unit.aimX = this.unit.x - 200;
               this.unit.aimY = this.unit.y;
               _loc1_backSuffix = "";
            }
            if (!this.crouching)
            {
               this.unit.nextAnim = (!this.unit.flip ? "run" + _loc1_backSuffix : "run") + _loc2_runType;
               this.xVel += (!this.jumping ? -this.xAcc : -this.xAirAcc) * this.modSpeed;
               if (this.xVel < -this.xMax * this.modMax)
               {
                  this.xVel = -this.xMax * this.modMax;
               }
            }
            else
            {
               this.unit.nextAnim = !this.unit.flip ? "duckrun" + _loc1_backSuffix : "duckrun";
               this.xVel += (!this.jumping ? -this.xAcc : -this.xAirAcc) * this.modSpeed;
               if (this.xVel < -this.xCrouchMax * this.modMax)
               {
                  this.xVel = -this.xCrouchMax * this.modMax;
               }
            }
         }
         else if (Boolean(this.unit.keys & this.unit.RIGHT) && !this.landHard)
         {
            if (_loc3_noAim)
            {
               this.unit.aimX = this.unit.x + 200;
               this.unit.aimY = this.unit.y;
               _loc1_backSuffix = "";
            }
            if (!this.crouching)
            {
               this.unit.nextAnim = (!this.unit.flip ? "run" : "run" + _loc1_backSuffix) + _loc2_runType;
               this.xVel += (!this.jumping ? this.xAcc : this.xAirAcc) * this.modSpeed;
               if (this.xVel > this.xMax * this.modMax)
               {
                  this.xVel = this.xMax * this.modMax;
               }
            }
            else
            {
               this.unit.nextAnim = this.unit.flip ? "duckrun" + _loc1_backSuffix : "duckrun";
               this.xVel += (!this.jumping ? this.xAcc : this.xAirAcc) * this.modSpeed;
               if (this.xVel > this.xCrouchMax * this.modMax)
               {
                  this.xVel = this.xCrouchMax * this.modMax;
               }
            }
         }
         else
         {
            this.unit.nextAnim = "idle";
            _loc5_brake = (!this.jumping ? (!this.crouching ? this.xBrake : this.xCrouchBrake) : this.xAirBrake) * this.modBrake;
            if (this.xVel > _loc5_brake)
            {
               this.xVel -= _loc5_brake;
            }
            if (this.xVel < -_loc5_brake)
            {
               this.xVel += _loc5_brake;
            }
            if (this.xVel > -_loc5_brake - 0.1 && this.xVel < _loc5_brake + 0.1)
            {
               this.xVel = 0;
            }
         }
         
         if (this.climb == 1)
         {
            this.xVel = 5;
         }
         else if (this.climb == -1)
         {
            this.xVel = -5;
         }
         
         this.unit.x += this.xVel;
         this.unit.x += this.modMove;
         if (!this.modSlide)
         {
            this.xVel += this.xVelSlide;
         }
         
         var _loc4_mcRot:Number = this.unit.MC ? Number(this.unit.MC.rotation) : 0;
         this.xVelSlide = Math.round(_loc4_mcRot) * this.modSlide;
         if (this.xVelSlide > 0)
         {
            this.xVelSlide -= 0.05;
         }
         if (this.xVelSlide < 0)
         {
            this.xVelSlide += 0.05;
         }
         if (this.xVelSlide > -0.1 && this.xVelSlide < 0.1)
         {
            this.xVelSlide = 0;
         }
         
         this.unit.x += this.xVelSlide;
         this.unit.y += this.yVel;
         
         var _loc5_floorProbe:Number = !this.climb ? 8 : 6;
         _loc7_steps = 0;
         while (Boolean(this.hitTest(0, _loc5_floorProbe)) && !this.hitTest(0, -1) && _loc7_steps < MAX_COLLISION_STEPS)
         {
            this.unit.y += 0.5;
            _loc7_steps++;
         }
         
         if (!this.hitTest(0, 1))
         {
            if (this.yVel > 0)
            {
               this.falltimer++;
            }
            this.unit.nextAnim = "fall";
            this.jumping = true;
            this.yVel += this.yGrav * _loc3_effGravMod;
            if (this.yVel > this.yMax * _loc3_effGravMod)
            {
               this.yVel = this.yMax * _loc3_effGravMod;
            }
         }
         else
         {
            if (this.falltimer >= HARD_FALL_FRAMES)
            {
               if (this.unit.human && this.unit.game.arena)
               {
                  this.unit.game.arena.setShake(4, 8);
               }
               this.landHard = true;
            }
            if (this.yVel > 0)
            {
               if (!(this.unit.keys & this.unit.LEFT))
               {
                  if (!(this.unit.keys & this.unit.RIGHT))
                  {
                     this.unit.nextAnim = "land";
                  }
                  else
                  {
                     this.unit.nextAnim = (!this.unit.flip ? "landrun" : "landrunback") + _loc2_runType;
                  }
               }
               else
               {
                  this.unit.nextAnim = (!this.unit.flip ? "landrunback" : "landrun") + _loc2_runType;
               }
            }
            this.manualJump = false;
            this.jumping = false;
            this.yVel = 0;
            this.falltimer = 0;
            if (this.unit.constAnim)
            {
               this.unit.game.createParticle(
                  this.unit.x,
                  this.unit.y - 120,
                  "move",
                  0,
                  {"xspd": -50, "yspd": 0},
                  this.unit.constAnim,
                  "animate"
               );
               this.unit.constAnim = "";
            }
            this.parachute = false;
         }
         
         _loc7_steps = 0;
         while (this.hitTest(0, -50) && _loc7_steps < MAX_COLLISION_STEPS)
         {
            this.unit.y += 1;
            if (this.yVel < 0)
            {
               this.yVel = 0;
            }
            _loc7_steps++;
         }
         
         var _loc2_climbRight:Boolean = false;
         var _loc8_rightHeld:Boolean = Boolean(this.unit.keys & this.unit.RIGHT);
         if (_loc8_rightHeld && Boolean(this.hitTest(17, -40)) && !this.hitTest(17, -55))
         {
            this.climbSize = 2;
            _loc2_climbRight = true;
         }
         else if (_loc8_rightHeld && Boolean(this.hitTest(17, -20)) && !this.hitTest(17, -55))
         {
            this.climbSize = 1;
            _loc2_climbRight = true;
         }
         
         _loc7_steps = 0;
         if (!this.crouching)
         {
            while ((Boolean(this.hitTest(17, -20)) || Boolean(this.hitTest(17, -25)) || Boolean(this.hitTest(17, -35)) || Boolean(this.hitTest(17, -45))) && _loc7_steps < MAX_COLLISION_STEPS)
            {
               --this.unit.x;
               _loc7_steps++;
            }
         }
         else
         {
            while ((Boolean(this.hitTest(17, -20)) || Boolean(this.hitTest(17, -25)) || Boolean(this.hitTest(17, -35))) && _loc7_steps < MAX_COLLISION_STEPS)
            {
               --this.unit.x;
               _loc7_steps++;
            }
         }
         
         var _loc3_climbLeft:Boolean = false;
         var _loc9_leftHeld:Boolean = Boolean(this.unit.keys & this.unit.LEFT);
         if (_loc9_leftHeld && Boolean(this.hitTest(-17, -40)) && !this.hitTest(-17, -55))
         {
            this.climbSize = 2;
            _loc3_climbLeft = true;
         }
         else if (_loc9_leftHeld && Boolean(this.hitTest(-17, -20)) && !this.hitTest(-17, -55))
         {
            this.climbSize = 1;
            _loc3_climbLeft = true;
         }
         
         _loc7_steps = 0;
         if (!this.crouching)
         {
            while ((Boolean(this.hitTest(-17, -20)) || Boolean(this.hitTest(-17, -25)) || Boolean(this.hitTest(-17, -35)) || Boolean(this.hitTest(-17, -45))) && _loc7_steps < MAX_COLLISION_STEPS)
            {
               ++this.unit.x;
               _loc7_steps++;
            }
         }
         else
         {
            while ((Boolean(this.hitTest(-17, -20)) || Boolean(this.hitTest(-17, -25)) || Boolean(this.hitTest(-17, -35))) && _loc7_steps < MAX_COLLISION_STEPS)
            {
               ++this.unit.x;
               _loc7_steps++;
            }
         }
         
         _loc7_steps = 0;
         while (this.hitTest(0, 0) && _loc7_steps < MAX_COLLISION_STEPS)
         {
            this.unit.y -= 0.5;
            _loc7_steps++;
         }
         
         if (_loc2_climbRight)
         {
            this.doJump(1);
         }
         if (_loc3_climbLeft)
         {
            this.doJump(-1);
         }
         
         if (this.jumping)
         {
            _loc4_targetRot = 0;
         }
         else
         {
            this.tiltL = this.tiltR = -10;
            _loc6_ = 0;
            while (_loc6_ < 30 && !this.hitTest(-10, this.tiltL))
            {
               _loc6_++;
               this.tiltL++;
            }
            _loc6_ = 0;
            while (_loc6_ < 30 && !this.hitTest(10, this.tiltR))
            {
               _loc6_++;
               this.tiltR++;
            }
            if (this.tiltL < 20 && this.tiltR < 20)
            {
               _loc4_targetRot = UT.getRotation(-10, this.tiltL, 10, this.tiltR) - 90;
            }
            else
            {
               _loc4_targetRot = 0;
            }
         }
         
         if (this.unit.MC)
         {
            this.unit.MC.rotation += (_loc4_targetRot - this.unit.MC.rotation) * 0.3;
         }
         
         if (this.crouching && !(this.unit.keys & this.unit.LEFT) && !(this.unit.keys & this.unit.RIGHT))
         {
            this.unit.nextAnim = "duck";
         }
         if (this.landHard)
         {
            this.unit.nextAnim = "landhard";
         }
         
         this.applyCustomMovementTick();
      }
      
      public function hitTest(param1:Number = 0, param2:Number = 0) : uint
      {
         if (!this.unit || !this.unit.game || !this.unit.game.arena || !this.unit.game.arena.wall)
         {
            return 0;
         }
         var _loc3_:uint = uint(this.unit.game.arena.wall.getPixel32(this.unit.x + param1, this.unit.y + param2));
         if (_loc3_)
         {
            return _loc3_.toString(16).substring(0, 2) != "ff" ? 0 : _loc3_;
         }
         return _loc3_;
      }
   }
}