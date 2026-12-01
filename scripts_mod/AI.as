package
{
   public class AI extends Unit
   {
      private static const MAX_SIGHT_RANGE:Number = 450;
      private static const SIGHT_STEP:Number = 20;
      private static const MAX_SEARCH_DEPTH:uint = 14;
      private static const STUCK_WP_FRAMES:uint = 120;
      private static const TARGET_SCAN_MAX:uint = 12;
      private static const JUMP_COOLDOWN_FRAMES:uint = 22;
      
      private var curWp:NodeWaypoint;
      private var nextWp:NodeWaypoint;
      private var wpTimer:uint;
      private var jumpCooldown:uint;
      private var focusX:Number;
      private var focusY:Number;
      private var target:*;
      private var path:String;
      private var getTargetTimer:uint;
      private var getTargetEvent:uint;
      private var wait:uint;
      private var nowait:uint;
      public var crouch:uint;
      public var nocrouch:uint;
      private var shootSpd:Number;
      private var waitNormal:Number;
      private var waitTarget:Number;
      private var crouchNormal:Number;
      private var crouchTarget:Number;
      private var waitFlag:Number;
      private var shotChance:Number;
      private var aimSpeed:Number;
      private var diffRev:uint;
      
      public function AI(param1:Game, param2:*)
      {
         super(param1, false, param2);
         if (MC)
         {
            MC.goto("idle");
         }
         this.path = "@@";
         this.getTargetEvent = UT.irand(1, TARGET_SCAN_MAX);
         this.focusX = x;
         this.focusY = y;
      }
      
      override public function setDiffStats(param1:Number = -99, param2:Boolean = false, param3:Boolean = true) : void
      {
         if (param1 == -99)
         {
            param1 = odiff;
         }
         if (param3)
         {
            if (param1 < 0)
            {
               param1 = 0;
            }
         }
         else if (param1 < 1)
         {
            param1 = 1;
         }
         if (param1 > 15)
         {
            param1 = 15;
         }
         diff = param1;
         if (param2)
         {
            odiff = param1;
         }
         this.diffRev = Math.max(0, 15 - diff);
         var _loc4_:Number = this.diffRev * 0.3;
         this.waitNormal = 0.01 * _loc4_;
         this.waitTarget = 0.03 * _loc4_;
         this.crouchNormal = 0.01 * _loc4_;
         this.crouchTarget = 0.02 * _loc4_;
         this.waitFlag = 0.005 * _loc4_;
         this.shotChance = diff >= 10 ? 1000 : diff * 0.29 + 0.1;
         this.aimSpeed = Math.min(1, 0.3 * (diff * 0.1 + 0.1));
         this.applyClassAndFactionTuning();
         if (gun && gun.primary && gun.primary.typeName == "Shield")
         {
            this.crouchTarget = 0.09;
         }
      }
      
      private function applyClassAndFactionTuning() : void
      {
         if (!unitInfo)
         {
            return;
         }
         if (unitInfo.id == "medic")
         {
            this.waitNormal *= 2;
         }
         else if (unitInfo.id == "sniper")
         {
            this.waitTarget *= 2;
            this.crouchTarget *= 2;
         }
         else if (unitInfo.id == "tank")
         {
            this.waitTarget *= 0.5;
         }
         else if (unitInfo.id == "soldier")
         {
            this.crouchTarget *= 0.5;
         }
         if (this.isUnknownFaction())
         {
            this.waitNormal *= 0.75;
            this.aimSpeed = Math.min(1, this.aimSpeed * 1.1);
         }
         if (unitInfo.skill && unitInfo.skill.id == "shadow")
         {
            this.crouchNormal = Math.max(this.crouchNormal * 3, 0.03);
         }
      }
      
      override public function spawn(param1:Number = 0, param2:Number = 0, param3:String = "") : void
      {
         unitSpawn(param1, param2, param3);
         this.target = null;
         this.wait = 0;
         this.nowait = 0;
         this.crouch = 0;
         this.nocrouch = 0;
         this.wpTimer = 0;
         this.jumpCooldown = 0;
         aimX = x + 100;
         aimY = y - 50;
         if (unitInfo && unitInfo.extra && unitInfo.extra.aimReverse)
         {
            aimX = x - 100;
            if (MC)
            {
               MC.scaleX = -1;
            }
         }
         if (status)
         {
            status.sSpawn = 0.5 * 30;
         }
      }
      
      override protected function setAiSpawnNode(param1:NodeSpawn) : void
      {
         if (param1 && param1.waypoint)
         {
            this.getNextWaypoint(param1.waypoint, true);
         }
      }
      
      private function hasActivePath() : Boolean
      {
         return Boolean(this.path && this.path.length > 0 && this.path.charAt(0) != "@");
      }
      
      private function moveToObjective() : void
      {
         if (!game || !game.arena || !this.curWp)
         {
            return;
         }
         var _loc1_:String = "flag" + team;
         var _loc2_:uint = team != 1 ? 1 : 2;
         var _loc3_:String = "flag" + _loc2_;
         if (hasFlag && game.arena[_loc1_] && game.arena[_loc1_].id)
         {
            this.path = this.pathFind(game.arena[_loc1_].id, 5);
         }
         else if (Math.random() < 0.3 && game.arena[_loc3_] && !game.arena[_loc3_].unitCaptured && game.arena[_loc3_].id)
         {
            this.path = this.pathFind(game.arena[_loc3_].id, 5);
         }
      }
      
      override public function getNextWaypoint(param1:NodeWaypoint = null, param2:Boolean = false) : void
      {
         this.wpTimer = 0;
         if (!param2 && mov && mov.jumping && this.nextWp && Math.abs(y - this.nextWp.y) > 30)
         {
            return;
         }
         if (param1)
         {
            this.curWp = this.nextWp;
            this.nextWp = param1;
         }
         else
         {
            this.curWp = this.nextWp;
            if (!this.curWp)
            {
               this.getClosestWp();
               return;
            }
            if (MatchSettings.useMode == "ctf" && !this.hasActivePath())
            {
               this.moveToObjective();
            }
            if (Math.abs(y - this.curWp.y) <= 50)
            {
               if (this.hasActivePath() && game && game.arena && game.arena.wpOb)
               {
                  var _loc3_:String = this.path.charAt(0);
                  var _loc4_:NodeWaypoint = game.arena.wpOb[_loc3_] as NodeWaypoint;
                  if (_loc4_)
                  {
                     this.nextWp = _loc4_;
                     this.path = this.path.substring(1);
                     if (this.path == "")
                     {
                        this.path = "@";
                     }
                  }
                  else
                  {
                     this.path = "@";
                     this.assignRandomConnectedWp();
                  }
               }
               else
               {
                  if (this.path && this.path.charAt(0) == "@")
                  {
                     this.path = this.path.substring(1);
                  }
                  this.assignRandomConnectedWp();
               }
            }
            else
            {
               this.getClosestWp();
            }
         }
         if (Main.DEBUGMODE && txt_name)
         {
            var _loc5_:String = this.curWp && this.curWp.id ? this.curWp.id.toUpperCase() : "NULL";
            var _loc6_:String = this.nextWp && this.nextWp.id ? this.nextWp.id.toUpperCase() : "NULL";
            txt_name.text = _loc5_ + " to " + _loc6_;
         }
      }
      
      private function assignRandomConnectedWp() : void
      {
         if (this.curWp && this.curWp.connects && this.curWp.connects.length > 0)
         {
            this.nextWp = UT.randEl(this.curWp.connects);
         }
         else if (game && game.arena && game.arena.waypoints && game.arena.waypoints.length > 0)
         {
            this.nextWp = UT.randEl(game.arena.waypoints);
         }
      }
      
      public function getClosestWp() : void
      {
         if (!diff)
         {
            return;
         }
         this.wpTimer = 0;
         this.path = "@";
         if (!game || !game.arena || !game.arena.waypoints || game.arena.waypoints.length == 0)
         {
            return;
         }
         var _loc1_:Array = [];
         var _loc2_:uint = 0;
         while (_loc2_ < game.arena.waypoints.length)
         {
            var _loc3_:NodeWaypoint = game.arena.waypoints[_loc2_];
            if (_loc3_ && Math.abs(y - _loc3_.y) < 100)
            {
               _loc1_.push({
                  "dist": Math.abs(x - _loc3_.x),
                  "wp": _loc3_
               });
            }
            _loc2_++;
         }
         if (_loc1_.length == 0)
         {
            this.assignRandomConnectedWp();
         }
         else
         {
            _loc1_.sortOn("dist", Array.NUMERIC);
            this.nextWp = _loc1_[0].wp;
         }
      }
      
      public function pathFind(param1:String, param2:uint = 0) : String
      {
         if (!this.curWp || !this.curWp.connects || !param1 || !game || !game.arena || !game.arena.wpOb)
         {
            return "@";
         }
         var _loc3_:Array = [];
         var _loc4_:uint = 0;
         while (_loc4_ < this.curWp.connects.length)
         {
            var _loc5_:NodeWaypoint = this.curWp.connects[_loc4_];
            if (_loc5_ && _loc5_.id)
            {
               this.searchNode(_loc5_.id, param1, this.curWp.id || "", _loc3_, 1);
            }
            _loc4_++;
         }
         if (_loc3_.length == 0)
         {
            return "@";
         }
         _loc3_.sortOn("dist", Array.NUMERIC);
         var _loc6_:uint = Math.min(param2, _loc3_.length - 1);
         var _loc7_:NodeWaypointPath = _loc3_[UT.irand(0, _loc6_)] as NodeWaypointPath;
         if (!_loc7_ || !_loc7_.path || _loc7_.path.length <= 1)
         {
            return "@";
         }
         return _loc7_.path.substring(1);
      }
      
      private function searchNode(param1:String, param2:String, param3:String, param4:Array, param5:uint) : void
      {
         if (param5 > MAX_SEARCH_DEPTH || !game || !game.arena || !game.arena.wpOb)
         {
            return;
         }
         var _loc6_:NodeWaypoint = game.arena.wpOb[param1] as NodeWaypoint;
         if (!_loc6_)
         {
            return;
         }
         var _loc7_:String = param3 + param1;
         if (param1 == param2)
         {
            param4.push(new NodeWaypointPath(_loc7_, game.arena.wpOb));
            return;
         }
         if (!_loc6_.connects)
         {
            return;
         }
         var _loc8_:uint = 0;
         while (_loc8_ < _loc6_.connects.length)
         {
            var _loc9_:NodeWaypoint = _loc6_.connects[_loc8_];
            if (_loc9_ && _loc9_.id && _loc7_.indexOf(_loc9_.id) == -1)
            {
               this.searchNode(_loc9_.id, param2, _loc7_, param4, param5 + 1);
            }
            _loc8_++;
         }
      }
      
      private function hasLineOfSight(param1:Number, param2:Number) : Boolean
      {
         if (!mov)
         {
            return true;
         }
         var _loc3_:Number = !mov.crouching ? 50 : 20;
         var _loc4_:Number = 0;
         while (_loc4_ < param2)
         {
            var _loc5_:Number = UT.xMoveToRot(param1, _loc4_);
            var _loc6_:Number = UT.yMoveToRot(param1, _loc4_) - _loc3_;
            if (mov.hitTest(_loc5_, _loc6_))
            {
               return false;
            }
            _loc4_ += SIGHT_STEP;
         }
         return true;
      }
      
      private function isTargetValid(param1:*) : Boolean
      {
         if (!param1 || param1 == this || param1.dead)
         {
            return false;
         }
         if (this.isSameTeam(param1 as Unit))
         {
            return false;
         }
         if (param1.status && (param1.status.sInvis == 1 || param1.status.sSpawn))
         {
            return false;
         }
         return true;
      }
      
      private function acquireTarget() : void
      {
         if (!game || !game.units || !gun || !gun.curGun)
         {
            this.target = null;
            return;
         }
         var _loc1_:Array = [];
         var _loc2_:Number = Math.min(Number(gun.curGun.range) * 10, MAX_SIGHT_RANGE);
         var _loc3_:Boolean = Boolean(gun.curGun.extra && gun.curGun.extra.burrow);
         var _loc4_:uint = 0;
         while (_loc4_ < game.units.length)
         {
            var _loc5_:* = game.units[_loc4_];
            if (this.isTargetValid(_loc5_))
            {
               var _loc6_:Number = Number(UT.getDist(x, y, _loc5_.x, _loc5_.y));
               if (_loc6_ < _loc2_)
               {
                  var _loc7_:Number = Number(UT.getRotation(x, y, _loc5_.x, _loc5_.y));
                  if (_loc3_ || this.hasLineOfSight(_loc7_, _loc6_))
                  {
                     _loc1_.push({
                        "dist": _loc6_,
                        "unit": _loc5_
                     });
                  }
               }
            }
            _loc4_++;
         }
         if (_loc1_.length > 0)
         {
            _loc1_.sortOn("dist", Array.NUMERIC);
            this.target = _loc1_[0].unit;
         }
         else
         {
            this.target = null;
         }
      }
      
      private function tryContextualJump() : void
      {
         if (this.jumpCooldown > 0)
         {
            --this.jumpCooldown;
            return;
         }
         if (capturing || !mov || mov.jumping || this.crouch > 0)
         {
            return;
         }
         var _loc1_:Boolean = false;
         if (this.nextWp && this.nextWp.y - y < -45 && Math.abs(this.nextWp.x - x) < 160)
         {
            _loc1_ = true;
         }
         else if (keys & LEFT && mov.hitTest(-18, -24) && !mov.hitTest(-18, -62))
         {
            _loc1_ = true;
         }
         else if (keys & RIGHT && mov.hitTest(18, -24) && !mov.hitTest(18, -62))
         {
            _loc1_ = true;
         }
         if (_loc1_ && Math.random() < 0.35)
         {
            mov.doJump();
            this.jumpCooldown = JUMP_COOLDOWN_FRAMES;
         }
      }
      
      private function updateAimAndCombat() : void
      {
         var _loc1_:Boolean = status && Boolean(status.sSpawn);
         if (this.target && !this.isTargetValid(this.target))
         {
            this.target = null;
         }
         if (this.target)
         {
            var _loc2_:Boolean = Boolean(this.target.dead && this.target.dead.rdBody && this.target.dead.rdBody.GetDefinition() && this.target.dead.rdBody.GetDefinition().userData);
            if (_loc2_)
            {
               var _loc3_:Object = this.target.dead.rdBody.GetDefinition().userData;
               this.focusX = Number(_loc3_.x);
               this.focusY = Number(_loc3_.y) + 10;
            }
            else
            {
               var _loc4_:Number = this.target.mov && this.target.mov.crouching ? 20 : 40;
               var _loc5_:Number = diff >= 5 && this.target.mov ? diff / 15 * 0.35 : 0;
               var _loc6_:Number = this.target.mov && this.target.mov.xVel ? Number(this.target.mov.xVel) * _loc5_ : 0;
               var _loc7_:Number = this.target.mov && this.target.mov.yVel ? Number(this.target.mov.yVel) * _loc5_ : 0;
               this.focusX = Number(this.target.x) + _loc6_;
               this.focusY = Number(this.target.y) - _loc4_ + _loc7_;
            }
            aimX += (this.focusX - aimX) * this.aimSpeed;
            aimY += (this.focusY - aimY) * this.aimSpeed;
            if (game && game.gameStarted && diff && !_loc1_ && gun && gun.curGun)
            {
               var _loc8_:Number = Number(gun.curGun.shootDelay);
               if (_loc8_ > 0.9)
               {
                  _loc8_ = 0.9;
               }
               this.shootSpd = (0.05 + (1 - _loc8_) * 0.2) * this.shotChance;
               if (Math.random() < this.shootSpd)
               {
                  gun.shoot();
               }
            }
         }
         else
         {
            var _loc9_:Number = MC && MC.scaleX ? Number(MC.scaleX) : 1;
            var _loc10_:Number = mov && mov.xVel ? Number(mov.xVel) * 10 : 0;
            var _loc11_:Number = mov && mov.yVel ? Number(mov.yVel) * 8 : 0;
            this.focusX = x + _loc9_ * 50 + _loc10_;
            this.focusY = y - 40 + _loc11_;
            aimX += (this.focusX - aimX) * 0.4;
            aimY += (this.focusY - aimY) * 0.3;
         }
         if (canUseStreak)
         {
            useKillstreak();
         }
      }
      
      private function processWaypointActions() : void
      {
         if (!this.nextWp || !this.nextWp.actionBoxes)
         {
            return;
         }
         var _loc1_:uint = 0;
         while (_loc1_ < this.nextWp.actionBoxes.length)
         {
            var _loc2_:* = this.nextWp.actionBoxes[_loc1_];
            if (_loc2_ && UT.inBox(x, y, _loc2_.x, _loc2_.y, _loc2_.width, _loc2_.height))
            {
               if (keys & DOWN)
               {
                  keys = keys ^ DOWN;
               }
               switch (_loc2_.action)
               {
                  case "j":
                     if (!capturing)
                     {
                        this.wait = 0;
                        this.nowait = 30;
                        if (mov && !mov.jumping)
                        {
                           mov.doJump();
                           this.jumpCooldown = JUMP_COOLDOWN_FRAMES;
                        }
                     }
                     break;
                  case "c":
                     keys |= DOWN;
                     break;
                  case "fc":
                     if (game && game.arena && game.arena.wpOb && game.arena.wpOb["c"])
                     {
                        this.getNextWaypoint(game.arena.wpOb["c"], true);
                     }
                     break;
                  case "fp":
                     if (game && game.arena && game.arena.wpOb && game.arena.wpOb["p"])
                     {
                        this.getNextWaypoint(game.arena.wpOb["p"], true);
                     }
                     break;
                  case "fd":
                     if (game && game.arena && game.arena.wpOb && game.arena.wpOb["d"])
                     {
                        this.getNextWaypoint(game.arena.wpOb["d"], true);
                     }
                     break;
               }
            }
            _loc1_++;
         }
      }
      
      public function EnterFrame() : void
      {
         if (!unitInfo || !unitInfo.extra || unitInfo.extra.noSpawn)
         {
            return;
         }
         var _loc1_:Boolean = mov && Boolean(mov.jumping);
         var _loc2_:Boolean = status && Boolean(status.sSpawn);
         if (!_loc1_ && !this.wait && !this.crouch)
         {
            ++this.wpTimer;
         }
         if (this.wpTimer >= STUCK_WP_FRAMES)
         {
            this.getClosestWp();
         }
         if (dead)
         {
            if (respawnTimer)
            {
               --respawnTimer;
            }
            else
            {
               this.spawn();
            }
            return;
         }
         MCfilters = [];
         keys = 0;
         var _loc3_:Boolean = false;
         if (diff && this.nextWp)
         {
            if (this.nextWp.x > x - 30 && this.nextWp.x < x + 30)
            {
               this.getNextWaypoint();
               _loc3_ = true;
            }
            else if (!this.wait)
            {
               if (this.nextWp.x > x)
               {
                  keys |= RIGHT;
               }
               else if (this.nextWp.x < x)
               {
                  keys |= LEFT;
               }
            }
         }
         if (game && game.arena)
         {
            if (MatchSettings.useMode == "dom" && game.arena.holdpoints)
            {
               var _loc4_:uint = 0;
               while (_loc4_ < game.arena.holdpoints.length)
               {
                  var _loc5_:* = game.arena.holdpoints[_loc4_];
                  if (_loc5_ && UT.inBox(x, y, _loc5_.x - 120, _loc5_.y - 150, 240, 200))
                  {
                     if (!this.wait && !this.nowait && (team != _loc5_.curTeam || _loc5_.flag > -50))
                     {
                        if (Math.random() >= 0.5)
                        {
                           this.crouch = UT.irand(1, 8) * 30;
                        }
                        else
                        {
                           this.wait = UT.irand(1, 8) * 30;
                        }
                        this.nowait = 0;
                     }
                  }
                  _loc4_++;
               }
            }
            if (MatchSettings.useMode == "ctf")
            {
               var _loc6_:String = "flag" + team;
               var _loc7_:* = game.arena[_loc6_];
               if (_loc7_ && !_loc7_.unitCaptured && UT.inBox(x, y, _loc7_.x - 100, _loc7_.y - 40, 200, 100))
               {
                  if (!this.wait && !this.nowait && !hasFlag)
                  {
                     defendingFlag = true;
                     if (Math.random() >= 0.5)
                     {
                        this.crouch = UT.irand(1, 8) * 30;
                     }
                     else
                     {
                        this.wait = UT.irand(1, 8) * 30;
                     }
                     this.nowait = this.wait + UT.irand(0, 2) * 30;
                  }
               }
               if (!this.wait && !this.nowait)
               {
                  defendingFlag = false;
               }
            }
         }
         var _loc8_:Number = MatchSettings.useMode == "ctf" && (hasFlag || defendingFlag) ? this.waitNormal + this.waitFlag : this.waitNormal;
         if (!this.wait && !this.nowait && !_loc1_ && Math.random() < (this.target ? this.waitTarget : _loc8_) && !_loc2_)
         {
            this.wait = UT.irand(2, 6) * (this.diffRev * 0.1) * 30;
            this.nowait = this.wait + UT.irand(2, 6) * (diff * 0.1) * 30;
            if (hasFlag)
            {
               this.wait *= 0.2;
            }
         }
         if (!this.crouch && Math.random() < (this.target ? this.crouchTarget : 0) && !_loc2_)
         {
            this.crouch = UT.irand(2, 4) * (this.diffRev * 0.1) * 30;
            this.nocrouch = this.crouch / 2;
         }
         if (this.wait)
         {
            --this.wait;
         }
         if (this.nowait)
         {
            --this.nowait;
         }
         if (this.crouch && mov)
         {
            if (keys & LEFT && mov.hitTest(-19, -20))
            {
               this.crouch = 0;
            }
            else if (keys & RIGHT && mov.hitTest(19, -20))
            {
               this.crouch = 0;
            }
         }
         if (this.crouch && diff)
         {
            keys |= DOWN;
            --this.crouch;
         }
         if (!_loc3_)
         {
            this.tryContextualJump();
         }
         ++this.getTargetTimer;
         if (this.getTargetTimer > TARGET_SCAN_MAX)
         {
            this.getTargetTimer = 0;
         }
         if (this.getTargetTimer == this.getTargetEvent)
         {
            this.acquireTarget();
         }
         this.updateAimAndCombat();
         this.processWaypointActions();
         UnitEnterFrame();
      }
   }
}