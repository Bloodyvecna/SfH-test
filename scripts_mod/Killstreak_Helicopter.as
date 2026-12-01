package
{
   public class Killstreak_Helicopter
   {
      private static const DEFAULT_DURATION_FRAMES:uint = 300;
      private static const PERMA_DURATION_FRAMES:uint = 9999999;
      private static const TARGET_SCAN_INTERVAL:uint = 6;
      private static const FIRE_INTERVAL:uint = 3;
      private static const TARGET_MAX_RANGE:Number = 300;
      private static const GUN_TURN_STEP:Number = 3;
      private static const IDLE_GUN_ANGLE:Number = 180;
      private static const ORBIT_X_RADIUS:Number = 80;
      private static const ORBIT_Y_RADIUS:Number = 35;
      private static const HOVER_HEIGHT_OFFSET:Number = 200;
      private static const EXIT_Y_THRESHOLD:Number = -100;

      private var game:Game;
      public var unit:Unit;

      private var MC:Helicopter;
      private var maxWidth:Number = 0;

      public var x:Number = 0;
      public var y:Number = 0;

      private var _x:Number = 0;
      private var _y:Number = 0;

      private var toX:Number = 0;
      private var toY:Number = 0;

      private var rot1:Number = 0;
      private var rot2:Number = 0;
      private var rotX:Number = 0;
      private var rotY:Number = 0;
      private var rot:Number = 0;

      private var fc:uint = 0;
      private var target:Unit;
      private var done:Number = 0;
      private var gunRot:Number = IDLE_GUN_ANGLE;
      private var timer:uint = DEFAULT_DURATION_FRAMES;
      private var finished:Boolean = false;

      public function Killstreak_Helicopter(param1:Game, param2:Unit)
      {
         super();
         this.game = param1;
         this.unit = param2;

         this.MC = new Helicopter();
         if(this.game && this.game.unitCont && this.MC)
         {
            this.game.unitCont.addChild(this.MC);
         }

         this.maxWidth = (this.game && this.game.arena && this.game.arena.wall)
            ? Number(this.game.arena.wall.width)
            : 1000;

         this._x = this.maxWidth * 0.5;
         this._y = EXIT_Y_THRESHOLD;
         this.x = this._x;
         this.y = this._y;

         if(this.MC)
         {
            this.MC.x = this.x;
            this.MC.y = this.y;
            this.MC.rotation = this.gunRot;
         }

         this.rot1 = Number(UT.rand(0, 360));
         this.rot2 = Number(UT.rand(0, 360));
         this.rot = Number(UT.getRotation(this._x, this._y, this.toX, this.toY));
         this.gunRot = IDLE_GUN_ANGLE;
         this.timer = DEFAULT_DURATION_FRAMES;

         if(this.unit && this.unit.unitInfo && this.unit.unitInfo.extra && this.unit.unitInfo.extra.permaStreak)
         {
            this.timer = PERMA_DURATION_FRAMES;
         }
      }

      protected function applyCustomHeliTick() : void
      {
      }

      protected function onHelicopterEnd() : void
      {
      }

      protected function onHelicopterFired(pTarget:Unit, pAngle:Number) : void
      {
      }

      private function selectTarget() : Unit
      {
         if(!this.game || !this.game.units)
         {
            return null;
         }

         var _loc1_best:Unit = null;
         var _loc2_bestDist:Number = TARGET_MAX_RANGE;
         var _loc3_srcTeam:* = this.unit ? this.unit.team : null;
         var _loc1_i:uint = 0;
         var _loc1_len:uint = this.game.units.length;

         while(_loc1_i < _loc1_len)
         {
            var _loc4_u:Unit = this.game.units[_loc1_i] as Unit;
            if(_loc4_u && _loc4_u != this.unit && !_loc4_u.dead)
            {
               if(!(_loc3_srcTeam && _loc4_u.team == _loc3_srcTeam))
               {
                  var _loc5_dist:Number = Number(UT.getDist(this.x, this.y, _loc4_u.x, _loc4_u.y));
                  if(_loc5_dist < _loc2_bestDist)
                  {
                     _loc2_bestDist = _loc5_dist;
                     _loc1_best = _loc4_u;
                  }
               }
            }
            _loc1_i++;
         }

         return _loc1_best;
      }

      private function normalizeAngleDelta(pCurrent:Number, pDesired:Number) : Number
      {
         var _loc1_diff:Number = (pDesired - pCurrent) % 360;
         if(_loc1_diff > 180)
         {
            _loc1_diff -= 360;
         }
         else if(_loc1_diff < -180)
         {
            _loc1_diff += 360;
         }
         return _loc1_diff;
      }

      private function stepGunAngle(pDesiredAngle:Number) : void
      {
         var _loc1_dir:Number = Number(UT.rotateDirection(this.gunRot, pDesiredAngle));
         var _loc2_step:Number = _loc1_dir * GUN_TURN_STEP;
         var _loc3_absDelta:Number = Math.abs(this.normalizeAngleDelta(this.gunRot, pDesiredAngle));
         if(Math.abs(_loc2_step) > _loc3_absDelta)
         {
            this.gunRot = pDesiredAngle;
         }
         else
         {
            this.gunRot += _loc2_step;
         }
      }

      private function fireHeliBullet() : void
      {
         if(!this.game || !this.game.bullets || !Stats_Guns || !Stats_Guns.gunOb || !Stats_Guns.gunOb["heli"])
         {
            return;
         }

         var _loc1_heliStats:Stats_Guns = Stats_Guns.gunOb["heli"] as Stats_Guns;
         if(!_loc1_heliStats || !_loc1_heliStats.cls)
         {
            return;
         }

         if(this.game.playScreenSound != null)
         {
            this.game.playScreenSound(S_assaultFire, this.x, this.y);
         }
         this.game.bullets.push(new _loc1_heliStats.cls(
            this.game,
            this.unit,
            this.gunRot,
            this.x,
            this.y,
            0,
            "heli",
            {"noUnit": true}
         ));
         this.onHelicopterFired(this.target, this.gunRot);
      }

      public function EnterFrame() : void
      {
         if(this.finished || !this.game)
         {
            return;
         }

         ++this.fc;
         this.rot1 += 1;
         this.rot2 += 2;
         this.rotX = Number(UT.xMoveToRot(this.rot1, ORBIT_X_RADIUS));
         this.rotY = Number(UT.yMoveToRot(this.rot2, ORBIT_Y_RADIUS));

         if(!this.done)
         {
            if(this.unit)
            {
               this._x += (Number(this.unit.x) - this._x) * 0.04;
               this._y += (Number(this.unit.y) - HOVER_HEIGHT_OFFSET - this._y) * 0.06;
            }

            this.x = this._x + this.rotX;
            this.y = this._y + this.rotY;
            if(this.MC)
            {
               this.MC.x = this.x;
               this.MC.y = this.y;
            }

            if(this.fc % TARGET_SCAN_INTERVAL == 0)
            {
               this.target = this.selectTarget();
            }

            if(this.target && !this.target.dead)
            {
               this.stepGunAngle(Number(UT.getRotation(this.x, this.y, this.target.x, this.target.y)));
            }
            else
            {
               this.target = null;
               this.stepGunAngle(IDLE_GUN_ANGLE);
            }

            if(this.MC && this.MC.gun)
            {
               this.MC.gun.rotation = this.gunRot;
            }

            if(this.target && (this.fc % FIRE_INTERVAL == 0))
            {
               this.fireHeliBullet();
            }

            var _loc1_unitDead:Boolean = (!this.unit || Boolean(this.unit.dead));
            if(_loc1_unitDead || this.fc >= this.timer)
            {
               this.done = 1;
            }

            this.applyCustomHeliTick();
            return;
         }

         this._y -= this.done;
         this.done += 1;
         this.x = this._x + this.rotX;
         this.y = this._y + this.rotY;

         if(this.MC)
         {
            this.MC.x = this.x;
            this.MC.y = this.y;
         }

         this.applyCustomHeliTick();

         if(this.y < EXIT_Y_THRESHOLD)
         {
            this.end();
         }
      }

      public function end() : void
      {
         if(this.finished)
         {
            return;
         }
         this.finished = true;

         if(this.unit && this.unit.endKillstreak != null)
         {
            this.unit.endKillstreak();
         }

         if(this.game && this.game.unitCont && this.MC && this.game.unitCont.contains(this.MC))
         {
            this.game.unitCont.removeChild(this.MC);
         }

         if(this.game && this.game.killstreaks)
         {
            var _loc1_idx:int = this.game.killstreaks.indexOf(this);
            if(_loc1_idx != -1)
            {
               this.game.killstreaks.splice(_loc1_idx, 1);
            }
         }

         this.onHelicopterEnd();
      }
   }
}