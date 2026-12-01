package
{
   import flash.display.DisplayObject;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import flash.geom.ColorTransform;
   import flash.text.TextField;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol687")]
   public class Unit extends MovieClip
   {
      private static const WORLD_BOUNDS_MIN:Number = 0;
      private static const WORLD_BOUNDS_MAX:Number = 2880;
      private static const RESPAWN_FRAMES:uint = 150;
      private static const MAX_SPAWN_TRIES:uint = 32;
      
      public var icon:MovieClip;
      public var bar_hurt:MovieClip;
      public var txt_name:TextField;
      public var bar_hp:MovieClip;
      public var txt_level:TextField;
      
      public var game:Game;
      public var mDown:Boolean;
      
      public var laserColor:uint = 16711680;
      public var laserX:Number;
      public var laserY:Number;
      public var laserOX:Number;
      public var laserOY:Number;
      
      public var human:Boolean;
      public var unitInfo:Object;
      public var team:uint;
      public var odiff:uint;
      public var diff:uint;
      public var pscore:int = 0;
      public var dead:PhysActor;
      
      private var firstSpawn:Boolean = true;
      public var respawnTimer:uint;
      public var canUseStreak:Boolean;
      public var streakInProgress:Boolean;
      public var sEvent:uint = 1;
      
      public var hasFlag:NodeCtfFlag;
      public var isJug:Boolean;
      public var onPoint:Boolean;
      public var capturing:Boolean;
      public var defendingFlag:Boolean;
      public var flip:Boolean;
      
      public var aimX:Number;
      public var aimY:Number;
      public var aimRoation:Number;
      private var rotArm:Number;
      private var rotReload:Number = 0;
      
      public var mov:Movement;
      public var gun:Guns;
      public var status:Status;
      public var score:Score;
      
      private var achPlug:uint = 0;
      private var underWater:uint = 0;
      
      public var keys:uint = 0;
      public const UP:uint = 1;
      public const DOWN:uint = 2;
      public const LEFT:uint = 4;
      public const RIGHT:uint = 8;
      
      public var MC:UnitMC;
      public var spinMC:Sprite;
      public var MCfilters:Array;
      public var nextAnim:String;
      private var surface:String;
      public var constAnim:String;
      
      private var greenBar:ColorTransform;
      private var greenBarBack:ColorTransform;
      private var blueBar:ColorTransform;
      private var blueBarBack:ColorTransform;
      private var redBar:ColorTransform;
      private var redBarBack:ColorTransform;
      private var unknownBar:ColorTransform;
      private var unknownBarBack:ColorTransform;
      
      private var fc:uint;
      
      public function Unit(param1:Game, param2:Boolean, param3:Object)
      {
         super();
         addFrameScript(0, this.frame1);
         this.game = param1;
         this.human = param2;
         this.unitInfo = param3 ? param3 : {};
         if (!this.unitInfo.extra)
         {
            this.unitInfo.extra = {};
         }
         this.odiff = this.unitInfo.diff ? uint(this.unitInfo.diff) : 0;
         this.diff = this.odiff;
         this.initTeamPalettes();
         this.spinMC = new Sprite();
         addChild(this.spinMC);
         this.MC = new UnitMC(this);
         this.spinMC.addChild(this.MC);
         this.spinMC.y = -50;
         this.MC.y = 50;
         this.mov = new Movement(this);
         this.gun = new Guns(this);
         this.status = new Status(this);
         this.score = new Score(this);
         this.team = this.unitInfo.team ? uint(this.unitInfo.team) : 0;
         name = this.unitInfo.name ? String(this.unitInfo.name) : "Unit";
         if (this.txt_name)
         {
            this.txt_name.text = name;
         }
         if (this.unitInfo.extra.kills && this.score)
         {
            this.score.setKills(this.unitInfo.extra.kills);
         }
         this.MCfilters = [];
         if (!this.unitInfo.extra.noSpawn)
         {
            if (!this.unitInfo.extra.spawn)
            {
               this.spawn();
            }
            else
            {
               this.spawn(
                  Number(this.unitInfo.extra.spawn.x),
                  Number(this.unitInfo.extra.spawn.y),
                  String(this.unitInfo.extra.spawn.node)
               );
            }
         }
         else
         {
            visible = false;
            x = -4000;
            y = -4000;
         }
      }
      
      private function initTeamPalettes() : void
      {
         this.greenBar = new ColorTransform();
         this.greenBar.color = 3407667;
         this.greenBarBack = new ColorTransform();
         this.greenBarBack.color = 39168;
         this.blueBar = new ColorTransform();
         this.blueBar.color = 3381708;
         this.blueBarBack = new ColorTransform();
         this.blueBarBack.color = 26367;
         this.redBar = new ColorTransform();
         this.redBar.color = 13408512;
         this.redBarBack = new ColorTransform();
         this.redBarBack.color = 13395456;
         this.unknownBar = new ColorTransform();
         this.unknownBar.color = 11184895;
         this.unknownBarBack = new ColorTransform();
         this.unknownBarBack.color = 4473992;
      }
      
      public function isUnknownFaction() : Boolean
      {
         if (!this.unitInfo)
         {
            return false;
         }
         return this.team == 3 || this.unitInfo.faction == "unknown" || this.unitInfo.id == "unknown";
      }
      
      public function isSameTeam(param1:Unit) : Boolean
      {
         if (!param1)
         {
            return false;
         }
         return Boolean(this.team) && this.team == param1.team;
      }
      
      public function setClass() : void
      {
         if (this.human)
         {
            MatchSettings.updatePlayer();
            this.unitInfo = MatchSettings.usePlayer;
            if (!this.unitInfo.extra)
            {
               this.unitInfo.extra = {};
            }
         }
         if (this.unitInfo.extra.level)
         {
            this.unitInfo.level = this.unitInfo.extra.level;
         }
         var _loc1_:Object = Stats_Classes.getClass(this.unitInfo.soldier, this.unitInfo.level);
         if (!_loc1_)
         {
            return;
         }
         this.unitInfo.hp = _loc1_.hp;
         this.unitInfo.crit = _loc1_.crit * 0.01;
         this.unitInfo.aim = _loc1_.aim * 0.01;
         this.unitInfo.amm = _loc1_.amm * 0.01;
         this.unitInfo.headBonus = 1.45;
         this.unitInfo.critBonus = 1.35;
         if (this.unitInfo.extra.hp)
         {
            this.unitInfo.hp = this.unitInfo.extra.hp;
         }
         this.unitInfo.icon = _loc1_.icon;
         this.unitInfo.startFrame = _loc1_.startFrame;
         this.unitInfo.className = _loc1_.name;
         this.unitInfo.num = _loc1_.num;
         this.unitInfo.runType = _loc1_.runType;
         this.unitInfo.id = _loc1_.id;
         this.unitInfo.frame = _loc1_.startFrame + this.unitInfo.skin;
         var _loc2_:String = !MatchSettings.useSkills ? "none" : String(this.unitInfo._skill);
         this.unitInfo.skill = Stats_Skills.skillOb[_loc2_] || Stats_Skills.skillOb["none"];
         var _loc3_:String = !MatchSettings.useStreaks ? "none" : String(this.unitInfo._streak);
         this.unitInfo.streak = Stats_Streaks.streakOb[_loc3_] || Stats_Streaks.streakOb["none"];
         if (MatchSettings.useMap && !MatchSettings.useMap.outdoors && this.unitInfo.streak && this.unitInfo.streak.special)
         {
            this.unitInfo.streak = Stats_Streaks.streakOb["none"];
         }
         this.applySkillBonuses();
         if (this.MC)
         {
            this.MC.setSkin(this.unitInfo.frame);
         }
         if (this.gun)
         {
            if (MatchSettings.useMod != "party")
            {
               this.gun.setGuns(this.unitInfo.primary, this.unitInfo.secondary);
            }
            else if (Stats_Guns.classAr && Stats_Guns.classAr.length > 4)
            {
               this.gun.setGuns(
                  UT.randEl(Stats_Guns.classAr[UT.irand(1, 4)]).id,
                  UT.randEl(Stats_Guns.classAr[0]).id
               );
            }
         }
         if (this.icon)
         {
            this.icon.gotoAndStop(this.unitInfo.icon);
         }
         if (this.txt_level)
         {
            this.txt_level.text = String(this.unitInfo.level);
         }
         if (!this.human)
         {
            this.setDiffStats();
         }
         else if (this.game && this.game.hud)
         {
            this.game.hud.txt_classname.text = this.unitInfo.className;
            this.game.hud.icon.gotoAndStop(this.unitInfo.icon);
            if (this.unitInfo.skill)
            {
               this.game.hud.mc_skill.gotoAndStop(this.unitInfo.skill.sprite);
               this.game.hud.mc_skill.visible = this.unitInfo.skill.sprite != "none";
            }
            if (this.unitInfo.streak)
            {
               this.game.hud.mc_streak.gotoAndStop(this.unitInfo.streak.sprite);
               this.game.hud.mc_streak.visible = this.unitInfo.streak.sprite != "none";
            }
            this.game.hud.txt_level.text = "lvl: " + this.unitInfo.level;
            this.game.hud.addExp(0);
            this.setKillstreakNum(0);
         }
         this.endKillstreak();
         if (this.unitInfo.extra && this.unitInfo.extra.constAnim)
         {
            this.constAnim = String(this.unitInfo.extra.constAnim);
            if (this.unitInfo.extra.paraOnce)
            {
               this.unitInfo.extra.constAnim = false;
            }
         }
         this.setBarColour();
         if (MatchSettings.useMode == "jug" && !this.isJug)
         {
            this.changeTeam(1);
         }
      }
      
      private function applySkillBonuses() : void
      {
         if (!this.unitInfo || !this.unitInfo.skill)
         {
            return;
         }
         switch (this.unitInfo.skill.id)
         {
            case "health":
               this.unitInfo.hp += this.unitInfo.skill.value;
               break;
            case "ammo":
               this.unitInfo.amm += this.unitInfo.skill.value;
               break;
            case "critical":
               this.unitInfo.aim += this.unitInfo.skill.value;
               this.unitInfo.crit += this.unitInfo.skill.value;
               break;
            case "combat":
               this.unitInfo.hp += 10;
               this.unitInfo.amm += 0.1;
               this.unitInfo.aim += 0.03;
               this.unitInfo.crit += 0.03;
               break;
            case "vital":
               this.unitInfo.headBonus += this.unitInfo.skill.value;
               this.unitInfo.critBonus += this.unitInfo.skill.value;
               break;
         }
         this.unitInfo.regen = this.unitInfo.hp * 0.001;
         if (this.unitInfo.skill.id == "adren")
         {
            this.unitInfo.regen = this.unitInfo.hp * 0.001 * this.unitInfo.skill.value;
         }
      }
      
      public function changeTeam(param1:uint) : void
      {
         this.team = param1;
         this.setBarColour();
         if (Boolean(MatchSettings.useMod) && param1 == 2)
         {
            this.unitInfo.skin = 5;
         }
         else
         {
            this.unitInfo.skin = param1 + 1;
         }
         this.unitInfo.frame = this.unitInfo.startFrame + this.unitInfo.skin;
         if (this.MC)
         {
            this.MC.setSkin(this.unitInfo.frame);
         }
      }
      
      public function changeSkin(param1:uint) : void
      {
         this.unitInfo.skin = param1;
         this.unitInfo.frame = this.unitInfo.startFrame + this.unitInfo.skin;
         if (this.MC)
         {
            this.MC.setSkin(this.unitInfo.frame);
         }
      }
      
      public function setBarColour() : void
      {
         var _loc1_:ColorTransform = null;
         var _loc2_:ColorTransform = null;
         switch (this.team)
         {
            case 0:
               _loc1_ = !this.human ? this.greenBarBack : this.greenBar;
               _loc2_ = this.greenBar;
               break;
            case 1:
               _loc1_ = !this.human ? this.blueBarBack : this.blueBar;
               _loc2_ = this.blueBar;
               break;
            case 2:
               _loc1_ = !this.human ? this.redBarBack : this.redBar;
               _loc2_ = this.redBar;
               break;
            default:
               _loc1_ = !this.human ? this.unknownBarBack : this.unknownBar;
               _loc2_ = this.unknownBar;
               break;
         }
         if (this.bar_hp)
         {
            this.bar_hp.transform.colorTransform = _loc1_;
         }
         if (this.icon)
         {
            this.icon.transform.colorTransform = _loc2_;
            this.icon.alpha = 0.7;
         }
         if (this.txt_level)
         {
            this.txt_level.transform.colorTransform = _loc2_;
            this.txt_level.alpha = 0.7;
         }
         if (this.txt_name)
         {
            this.txt_name.transform.colorTransform = _loc2_;
            this.txt_name.alpha = 0.7;
         }
      }
      
      public function setDiffStats(param1:Number = -99, param2:Boolean = false, param3:Boolean = true) : void
      {
      }
      
      public function spawn(param1:Number = 0, param2:Number = 0, param3:String = "") : void
      {
      }
      
      public function getNextWaypoint(param1:NodeWaypoint = null, param2:Boolean = false) : void
      {
      }
      
      public function unitSpawn(param1:Number, param2:Number, param3:String) : void
      {
         var _loc4_:uint = 0;
         var _loc5_:NodeSpawn = null;
         if (this.unitInfo && this.unitInfo.extra && this.unitInfo.extra.noSpawn)
         {
            this.unitInfo.extra.noSpawn = false;
         }
         if (this.mov)
         {
            this.mov.reset();
         }
         this.setClass();
         if (this.status)
         {
            this.status.reset();
         }
         if (this.MC)
         {
            this.MC.goto("idle");
            this.MC.rotation = 0;
         }
         this.dead = null;
         visible = true;
         if (!(Boolean(param1) && Boolean(param2) && Boolean(param3)))
         {
            _loc5_ = this.getSpawnNode();
            if (_loc5_)
            {
               this.setAiSpawnNode(_loc5_);
               x = _loc5_.x + UT.rand(-5, 5);
               y = _loc5_.y;
            }
         }
         else
         {
            if (!this.human && this.game && this.game.arena && this.game.arena.waypoints)
            {
               _loc4_ = 0;
               while (_loc4_ < this.game.arena.waypoints.length)
               {
                  if (this.game.arena.waypoints[_loc4_] && this.game.arena.waypoints[_loc4_].id == param3)
                  {
                     this.getNextWaypoint(this.game.arena.waypoints[_loc4_], true);
                     break;
                  }
                  _loc4_++;
               }
            }
            x = param1;
            y = param2;
         }
         if (this.game)
         {
            this.game.createEffect(x, y - 50, "spawn", "idle", true);
         }
         if (this.unitInfo && this.unitInfo.extra && this.unitInfo.extra.permaStreak)
         {
            this.canUseStreak = true;
            this.useKillstreak();
         }
      }
      
      protected function getSpawnNode() : NodeSpawn
      {
         var _loc1_:Array = null;
         var _loc2_:NodeSpawn = null;
         var _loc3_:uint = 0;
         if (!this.game || !this.game.arena)
         {
            return null;
         }
         if ((MatchSettings.useMode == "ctf" && this.team) || (this.unitInfo && this.unitInfo.extra && this.unitInfo.extra.teamSpawn))
         {
            _loc1_ = this.game.arena["spawnsT" + this.team] as Array;
         }
         if (!_loc1_ || _loc1_.length == 0)
         {
            _loc1_ = this.game.arena.spawns as Array;
         }
         if (!_loc1_ || _loc1_.length == 0)
         {
            return null;
         }
         if (!this.firstSpawn)
         {
            return UT.randEl(_loc1_);
         }
         do
         {
            _loc2_ = UT.randEl(_loc1_);
            _loc3_++;
         }
         while (_loc2_ && _loc2_.initialSpawned && _loc3_ < MAX_SPAWN_TRIES);
         if (_loc2_)
         {
            _loc2_.initialSpawned = true;
            this.firstSpawn = false;
         }
         return _loc2_;
      }
      
      protected function setAiSpawnNode(param1:NodeSpawn) : void
      {
      }
      
      public function die(param1:Unit, param2:Stats_Guns, param3:Object) : void
      {
         var _loc4_:Unit = null;
         var _loc5_:uint = 0;
         var _loc6_:Number = NaN;
         var _loc7_:Number = NaN;
         var _loc8_:uint = 0;
         var _loc9_:String = null;
         var _loc10_:Number = NaN;
         param3 = param3 ? param3 : {};
         if (this.game)
         {
            if (Boolean(param3.headMult) || Boolean(param3.critMult) || (param2 && param2.typeName == "Melee"))
            {
               switch (UT.irand(0, 2))
               {
                  case 0:
                     this.game.playScreenSound(S_Headshot1, x, y);
                     break;
                  case 1:
                     this.game.playScreenSound(S_Headshot2, x, y);
                     break;
                  case 2:
                     this.game.playScreenSound(S_Headshot3, x, y);
                     break;
               }
            }
            else if (Math.random() < 0.35)
            {
               switch (UT.irand(0, 5))
               {
                  case 0:
                     this.game.playScreenSound(S_Die1, x, y);
                     break;
                  case 1:
                     this.game.playScreenSound(S_Die2, x, y);
                     break;
                  case 2:
                     this.game.playScreenSound(S_Die6, x, y);
                     break;
                  case 3:
                     this.game.playScreenSound(S_Die7, x, y);
                     break;
                  case 4:
                     this.game.playScreenSound(S_Die8, x, y);
                     break;
                  case 5:
                     this.game.playScreenSound(S_Die9, x, y);
                     break;
               }
            }
         }
         if (this.game && !this.game.gameEnded)
         {
            if (this.game.hud)
            {
               this.game.hud.addKillFeed(this, param1, param2);
            }
            if (this.score)
            {
               this.score.addDeath();
            }
            if (this != param1 && param1)
            {
               if (!param3.teamkill)
               {
                  if (param1.score)
                  {
                     param1.score.addKill();
                     if (param3.headMult)
                     {
                        param1.score.headshots = Number(param1.score.headshots) + 1;
                     }
                     if (this.unitInfo)
                     {
                        _loc9_ = "killed" + this.unitInfo.num;
                        _loc10_ = Number(param1.score[_loc9_]) + 1;
                        param1.score[_loc9_] = _loc10_;
                     }
                  }
                  if (this.isJug)
                  {
                     param3.jugKill = true;
                     param1.setJug();
                  }
                  if (this.hasFlag)
                  {
                     param3.hasFlag = true;
                  }
                  if (param1.human && this.unitInfo && this.game.hud)
                  {
                     _loc5_ = Math.min(
                        Stats_Classes.getUnitExp(param1.unitInfo.level + 3),
                        Stats_Classes.getUnitExp(this.unitInfo.level)
                     );
                     if (MatchSettings.useMod && Stats_Misc.getMod(MatchSettings.useMod))
                     {
                        _loc5_ *= Stats_Misc.getMod(MatchSettings.useMod).expmod;
                     }
                     if (MatchSettings.useExtra && MatchSettings.useExtra.expmod)
                     {
                        _loc5_ = _loc5_ * MatchSettings.useExtra.expmod;
                     }
                     _loc5_ = Math.ceil(_loc5_);
                     this.game.hud.addExp(_loc5_);
                     _loc6_ = x + UT.rand(-5, 5) - 8;
                     _loc7_ = y - UT.rand(55, 60);
                     this.game.createParticle(_loc6_, _loc7_, "slowText", 0, null, "expText", "idle", 11);
                     if (_loc5_ >= 10)
                     {
                        this.game.createParticle(_loc6_ + 8, _loc7_, "slowText", 0, null, "expText", "idle", uint(_loc5_ * 0.1) + 1);
                        this.game.createParticle(_loc6_ + 16, _loc7_, "slowText", 0, null, "expText", "idle", _loc5_ % 10 + 1);
                     }
                     else
                     {
                        this.game.createParticle(_loc6_ + 8, _loc7_, "slowText", 0, null, "expText", "idle", _loc5_ + 1);
                     }
                  }
                  if (MatchSettings.useExtra && MatchSettings.useExtra.vampire && param1.status)
                  {
                     param1.status.heal(param1.status.hpMax * 0.6, true);
                  }
                  if (MatchSettings.useExtra && MatchSettings.useExtra.kevlarKill)
                  {
                     param1.getKevlar();
                  }
               }
               else if (this.score)
               {
                  this.score.addBetrayal();
               }
            }
            else
            {
               if (this.score)
               {
                  this.score.addSuicide();
               }
               if (this.isJug && this.game.units && this.game.units.length > 1)
               {
                  _loc8_ = 0;
                  do
                  {
                     _loc4_ = UT.randEl(this.game.units) as Unit;
                     _loc8_++;
                  }
                  while ((!_loc4_ || _loc4_ == this) && _loc8_ < MAX_SPAWN_TRIES);
                  if (_loc4_ && _loc4_ != this)
                  {
                     _loc4_.setJug();
                  }
               }
            }
            if (this.human && this.game.hud)
            {
               if (!MatchSettings.useSoldiers)
               {
                  this.game.hud.setClassChange(true);
               }
               if (param2 && param2.id == "env2" && this.streakInProgress)
               {
                  Stats_Achievements.setAchievement("lava");
               }
               if (param2 && param2.id == "env3")
               {
                  Stats_Achievements.setAchievement("drown");
               }
               this.game.hud.mc_streakarrow.visible = false;
            }
            if (this.constAnim)
            {
               this.game.createParticle(x, y - 110, "move", 0, {
                  "xspd": -50,
                  "yspd": 0
               }, this.constAnim, "animate");
            }
         }
         if (this.hasFlag)
         {
            this.hasFlag.reset();
            this.hasFlag = null;
         }
         if (this.game && this.game.physWorld)
         {
            this.dead = this.game.physWorld.createCorpse(this, param1, param2, param3);
         }
         visible = false;
         this.respawnTimer = RESPAWN_FRAMES;
         this.canUseStreak = false;
         if (this.human)
         {
            this.endKillstreak();
            if (this.game && this.game.aimer)
            {
               this.game.aimer.x = -5000;
               this.game.aimer.y = -5000;
            }
         }
      }
      
      public function setJug() : void
      {
         if (!this.game || !this.game.units)
         {
            return;
         }
         var _loc1_:uint = 0;
         while (_loc1_ < this.game.units.length)
         {
            var _loc2_:Unit = this.game.units[_loc1_] as Unit;
            if (_loc2_)
            {
               _loc2_.changeTeam(1);
               _loc2_.isJug = false;
               _loc2_.gotoAndStop(1);
            }
            _loc1_++;
         }
         this.changeTeam(2);
         if (this.status)
         {
            this.status.heal(999, false);
         }
         this.isJug = true;
         gotoAndStop(2);
         if (this.game.hud)
         {
            this.game.hud.addCustomFeed(this, "jug");
         }
      }
      
      private function resolveSurfaceCode(param1:String) : int
      {
         switch (param1)
         {
            case "ff00ff":
               return 0;
            case "ffff00":
               return 1;
            case "00ffff":
               return 2;
            case "993300":
               return 3;
            case "ccffff":
               return 4;
            case "ffffff":
               return 5;
            case "670067":
               return 6;
            case "6699ff":
               return 7;
            case "666666":
               return 8;
            case "999999":
               return 9;
            case "993200":
               return 11;
            case "330000":
               return 12;
            case "320000":
               return 13;
            case "2c0000":
               return 14;
            case "2a0000":
               return 15;
            case "2e0000":
               return 16;
            case "2b0000":
               return 17;
            case "2f0000":
               return 18;
            case "2d0000":
               return 19;
            case "009999":
               return 20;
            default:
               return 21;
         }
      }
      
      private function applySurfaceEffects() : void
      {
         if (!this.game || !this.game.arena || !this.game.arena.wall)
         {
            return;
         }
         this.surface = this.getPixel(0, 1).toString(16).substring(2);
         if (this.human && this.game.hud && this.game.hud.debug && this.game.hud.debug.debug1)
         {
            this.game.hud.debug.debug1.text = this.surface;
         }
         var _loc1_:uint = 0;
         switch (this.resolveSurfaceCode(this.surface))
         {
            case 0:
               if (this.human)
               {
                  if (MatchSettings.isCampaign && MatchSettings.caType == 0 && MatchSettings.caStage == 1)
                  {
                     if (this.game.hud)
                     {
                        this.game.hud.gotoAndStop("idle");
                     }
                     switch (Stats_Campaign.sn)
                     {
                        case 1:
                           if (this.game.hud) { this.game.hud.gotoAndStop("tutjump"); }
                           break;
                        case 3:
                           if (this.game.hud)
                           {
                              this.game.hud.gotoAndStop("tutduck");
                              this.game.hud.setMsg(this.game.units[0], "That looks dangerous... I should find another way around.", 5, true, V_Ca1_2);
                           }
                           break;
                        case 5:
                           if (this.game.hud) { this.game.hud.setMsg(this.game.units[1], "What's the status, did we get them all?", 6, true, V_Ca1_3); }
                           break;
                        case 6:
                           if (this.game.hud) { this.game.hud.setMsg(this.game.units[2], "Yes sir. There was some resistance, we lost one of our men.", 6, true, V_Ca1_4); }
                           break;
                        case 7:
                           if (this.game.hud) { this.game.hud.setMsg(this.game.units[1], "Casualties happen. Clean the area and move on.", 5, true, V_Ca1_5); }
                           break;
                        case 8:
                           if (this.game.hud)
                           {
                              this.game.hud.gotoAndStop("tutshoot");
                              this.game.hud.setMsg(this, "Oh, a pistol... I'm a little rusty.", 4, true, V_Ca1_6);
                           }
                           if (this.gun) { this.gun.setGuns("USP2", "none"); }
                           if (this.unitInfo && this.unitInfo.extra) { this.unitInfo.extra.noAim = false; }
                           break;
                        case 10:
                           if (this.game.hud)
                           {
                              this.game.hud.gotoAndStop("tutclimb");
                              this.game.hud.setMsg(this, "Ahhh, my legs! I... I can't jump...", 5, true, V_Ca1_8);
                           }
                           if (this.status)
                           {
                              this.status.heal(this.status.hpMax, false, true);
                              this.status.damage(this.status.hpCur * 0.8, this, Stats_Guns.gunOb["env"], {}, true);
                           }
                           if (this.mov) { this.mov.noJump = true; }
                           SH.playSound(S_Mine1);
                           SH.playSound(S_Pan);
                           break;
                        case 11:
                           SH.playSound(S_Equip);
                           if (this.game.hud)
                           {
                              this.game.hud.setMsg(this, "Nice, some more ammo and a new weapon.", 5, true, V_Ca1_9);
                              this.game.hud.gotoAndStop("tutswitch");
                           }
                           if (this.gun)
                           {
                              this.gun.setGuns("M4", "USP");
                              this.gun.swapGuns();
                           }
                           if (this.mov) { this.mov.noJump = false; }
                           break;
                        case 13:
                           if (this.game.hud)
                           {
                              this.game.hud.setMsg(this.game.units[1], "There's one more. We can't let him escape, eliminate him!", 6, true, V_Ca1_10);
                           }
                           if (this.game.units && this.game.units.length > 3)
                           {
                              this.game.units[1].setDiffStats(1, true);
                              this.game.units[2].setDiffStats(1, true);
                              this.game.units[3].setDiffStats(1, true);
                              this.game.units[1].spawn(300, 1200, "i");
                              this.game.units[2].spawn(750, 1130, "h");
                              this.game.units[3].spawn(270, 1470, "a");
                           }
                           if (this.game.arena.door)
                           {
                              this.game.arena.door.gotoAndPlay("close");
                           }
                           break;
                     }
                     if (this.game.arena.downarrows)
                     {
                        _loc1_ = 0;
                        while (_loc1_ < this.game.arena.downarrows.length)
                        {
                           var _loc2_:DisplayObject = this.game.arena.downarrows[_loc1_];
                           if (_loc2_ && _loc2_.name)
                           {
                              _loc2_.visible = Number(_loc2_.name.substring(9)) == Stats_Campaign.sn;
                           }
                           _loc1_++;
                        }
                     }
                  }
                  else if (MatchSettings.isCampaign && MatchSettings.caType == 0 && MatchSettings.caStage == 5)
                  {
                     if (Stats_Campaign.sn == 2 && this.game.hud && this.game.player)
                     {
                        SH.playMusic(M_Theme);
                        this.game.hud.setMsg(this.game.player, "Sorry I'm late.", 4, true, V_Ca1_12);
                        if (this.game.player.unitInfo && this.game.player.unitInfo.extra)
                        {
                           this.game.player.unitInfo.extra.noShoot = false;
                        }
                     }
                  }
                  Stats_Campaign.sn = Number(Stats_Campaign.sn) + 1;
                  Stats_Campaign.fc = 0;
                  this.game.arena.changeWallFrame(Stats_Campaign.sn);
               }
               break;
            case 1:
               Stats_Achievements.setAchievement("tutbody");
               break;
            case 2:
               if (this.mov) { this.mov.modJump = 1.8; }
               ++this.achPlug;
               if (this.achPlug >= 300)
               {
                  Stats_Achievements.setAchievement("plug");
               }
               break;
            case 3:
               if (this.mov)
               {
                  this.mov.modSpeed = 0.3;
                  this.mov.modBrake = 0.25;
                  this.mov.modJump = 0.8;
                  this.mov.modSlide = 0.2;
                  if (Math.abs(this.mov.xVel) > 5 && this.fc % 3 == 0)
                  {
                     this.game.createEffect(x, y - 4, "mud_splash");
                  }
               }
               break;
            case 4:
               if (this.mov)
               {
                  this.mov.modSpeed = 0.3;
                  this.mov.modBrake = 1;
                  this.mov.modSlide = 0.3;
               }
               break;
            case 5:
               if (this.mov)
               {
                  this.mov.modMax = 0.7;
                  this.mov.modJump = 0.8;
                  this.mov.modBrake = 2;
                  if (Math.abs(this.mov.xVel) > 1 && this.fc % 3 == 0)
                  {
                     this.game.createEffect(x, y - 4, "snow_splash");
                  }
               }
               break;
            case 6:
               if (this.mov)
               {
                  this.mov.modJump = 0.6;
                  this.mov.modGrav = 0.4;
               }
               break;
            case 7:
               if (this.mov)
               {
                  this.mov.modSpeed = 0.3;
                  this.mov.modBrake = 1.8;
                  this.mov.modGrav = 0.1;
               }
               break;
            case 8:
               if (this.mov) { this.mov.modMove = 8; }
               break;
            case 9:
               if (this.mov) { this.mov.modMove = -8; }
               break;
            case 10:
            case 11:
               if (this.status)
               {
                  this.status.damage(20, this, Stats_Guns.gunOb["env2"], {}, true);
                  if (!this.status.sFire)
                  {
                     this.status.sFire = 60;
                  }
               }
               break;
            case 12:
            case 13:
            case 14:
            case 15:
            case 16:
            case 17:
            case 18:
            case 19:
               if (this.status)
               {
                  this.status.damage(9999, this, Stats_Guns.gunOb["env"], {}, true);
               }
               break;
            case 20:
               if (this.mov && !this.mov.crouching)
               {
                  this.underWater = 0;
               }
               else
               {
                  ++this.underWater;
               }
               if (this.underWater >= 150 && this.status)
               {
                  this.status.damage(0.5, this, Stats_Guns.gunOb["env3"], {}, true);
               }
               break;
            default:
               this.achPlug = 0;
               this.underWater = 0;
               break;
         }
      }
      
      private function updateRigAndLaser() : void
      {
         if (!this.MC)
         {
            return;
         }
         this.MC.goto(this.nextAnim);
         var _loc1_:Boolean = this.mov && Boolean(this.mov.jumping);
         this.flip = !_loc1_ ? UT.fixRotation(this.aimRoation - this.MC.rotation) < 0 : this.aimX < x;
         this.MC.scaleX = !this.flip ? 1 : -1;
         var _loc2_:Number = this.MC.arm1 ? Number(this.MC.arm1.x) : 0;
         var _loc3_:Number = this.MC.arm1 ? Number(this.MC.arm1.y) : 0;
         this.rotArm = UT.getRotation(x + _loc2_ + this.MC.rotation * 1.2, y + _loc3_, this.aimX, this.aimY) - 90;
         var _loc4_:Number = this.spinMC ? Number(this.spinMC.rotation) : 0;
         this.aimRoation = UT.fixRotation(this.rotArm + 90) + _loc4_;
         if (this.flip)
         {
            this.rotArm = -this.rotArm + 180;
         }
         this.rotArm = UT.fixRotation(this.rotArm - rotation) + (!this.flip ? -this.MC.rotation : this.MC.rotation);
         var _loc5_:Number = this.gun && this.gun.reloading && this.rotArm < 30 ? 30 : 0;
         this.rotReload = this.rotReload + (_loc5_ - this.rotReload) * 0.2;
         if (this.MC.arm1) { this.MC.arm1.rotation = this.rotReload + this.rotArm; }
         if (this.MC.arm2) { this.MC.arm2.rotation = this.rotReload + this.rotArm; }
         if (this.MC.head) { this.MC.head.rotation = this.rotReload + this.rotArm * 0.6; }
         if (this.unitInfo && this.unitInfo.skill && this.unitInfo.skill.id == "vital" && this.gun && this.gun.curGun && this.gun.curGun.typeName != "Melee")
         {
            this.laserX = this.laserOX = _loc2_ + UT.xMoveToRot(this.aimRoation + this.MC.rotation, 38);
            this.laserY = this.laserOY = _loc3_ + UT.yMoveToRot(this.aimRoation + this.MC.rotation, 38);
            while (!this.hitTestAll(this.laserX, this.laserY))
            {
               this.laserX += UT.xMoveToRot(this.aimRoation, 15);
               this.laserY += UT.yMoveToRot(this.aimRoation, 15);
            }
            while (this.hitTestAll(this.laserX, this.laserY, true))
            {
               this.laserX -= UT.xMoveToRot(this.aimRoation, 3);
               this.laserY -= UT.yMoveToRot(this.aimRoation, 3);
            }
            if (this.game && this.game.lineCont && this.game.lineCont.graphics)
            {
               this.game.lineCont.graphics.lineStyle(3, this.laserColor, 0.15);
               this.game.lineCont.graphics.moveTo(x + this.laserOX, y + this.laserOY);
               this.game.lineCont.graphics.lineTo(x + this.laserX, y + this.laserY);
            }
            if (this.game && this.game.bitscreen && this.game.arena)
            {
               this.game.bitscreen.paint(x + this.laserX + this.game.arena.x, y + this.laserY + this.game.arena.y, true, "laserdot0");
            }
         }
         this.MC.filters = this.MCfilters;
      }
      
      public function UnitEnterFrame() : void
      {
         var _loc1_:uint = 0;
         ++this.fc;
         if (x < WORLD_BOUNDS_MIN || y < WORLD_BOUNDS_MIN || x > WORLD_BOUNDS_MAX || y > WORLD_BOUNDS_MAX)
         {
            if (this.status)
            {
               this.status.damage(9999, this, Stats_Guns.gunOb["env"], {}, true);
            }
         }
         if (this.status) { this.status.EnterFrame(); }
         if (this.gun) { this.gun.EnterFrame(); }
         if (this.MC) { this.MC.EnterFrame(); }
         if (this.mov) { this.mov.EnterFrame(); }
         if (this.constAnim && this.game && this.game.bitscreen && this.game.arena)
         {
            this.game.bitscreen.paint(x + this.game.arena.x, y + this.game.arena.y - 110, true, this.constAnim + "0");
         }
         if (this.game && this.game.arena)
         {
            if (this.game.arena.pickups)
            {
               _loc1_ = 0;
               while (_loc1_ < this.game.arena.pickups.length)
               {
                  var _loc2_:* = this.game.arena.pickups[_loc1_];
                  if (_loc2_ && !_loc2_.taken && UT.inBox(x, y, _loc2_.x - 40, _loc2_.y - 80, 80, 150))
                  {
                     _loc2_.getPickup(this);
                  }
                  _loc1_++;
               }
            }
            this.onPoint = false;
            this.capturing = false;
            if (this.game.gameStarted && this.game.arena.holdpoints)
            {
               _loc1_ = 0;
               while (_loc1_ < this.game.arena.holdpoints.length)
               {
                  var _loc3_:* = this.game.arena.holdpoints[_loc1_];
                  if (_loc3_ && UT.inBox(x, y, _loc3_.x - 120, _loc3_.y - 100, 240, 200))
                  {
                     this.onPoint = true;
                     this.capturing = _loc3_.curTeam != this.team;
                     _loc3_.capture(this);
                  }
                  _loc1_++;
               }
            }
            if (this.game.arena.ctfflags)
            {
               _loc1_ = 0;
               while (_loc1_ < this.game.arena.ctfflags.length)
               {
                  var _loc4_:* = this.game.arena.ctfflags[_loc1_];
                  if (_loc4_ && UT.inBox(x, y, _loc4_.x - 40, _loc4_.y - 70, 80, 95))
                  {
                     _loc4_.capture(this);
                  }
                  _loc1_++;
               }
            }
         }
         if (this.hasFlag && this.game)
         {
            var _loc5_:uint = !(this.keys & this.LEFT) && !(this.keys & this.RIGHT) ? 30 : 10;
            if (this.fc % _loc5_ == 0)
            {
               this.game.createEffect(x + UT.rand(-7, 7), y + UT.rand(3, 7), "paper", "idle" + UT.irand(1, 2));
            }
         }
         if (this.isJug && MatchSettings.useExtra && MatchSettings.useExtra.jugDrain && this.fc % 10 == 0 && this.status)
         {
            this.status.damage(this.status.hpMax * 0.05, this, Stats_Guns.gunOb["poison"], {}, false);
         }
         if (MatchSettings.useExtra && MatchSettings.useExtra.vampire && this.fc % 20 == 0 && this.status)
         {
            this.status.damage(this.status.hpMax * 0.05, this, Stats_Guns.gunOb["curse"], {}, false);
         }
         if (this.unitInfo && this.unitInfo.extra && this.unitInfo.extra.permaRapid && this.status)
         {
            this.status.sRapidHeal = 100;
         }
         if (this.mov)
         {
            this.mov.resetMods();
         }
         this.applySurfaceEffects();
         this.updateRigAndLaser();
      }
      
      public function useKillstreak() : void
      {
         var _loc1_:NodeSpawn = null;
         var _loc2_:uint = 0;
         if (!this.canUseStreak || this.dead || !this.unitInfo || !this.unitInfo.streak)
         {
            return;
         }
         if (this.human && this.game && this.game.hud)
         {
            this.game.hud.mc_streakarrow.visible = false;
            this.game.hud.txt_streakready.text = this.unitInfo.streak.name + "\nin progress!";
         }
         this.canUseStreak = false;
         this.streakInProgress = true;
         if (this.game)
         {
            this.game.createEffect(x, y - 100, "useStreak");
            if (this.game.hud)
            {
               this.game.hud.addKillstreakFeed(this, this.unitInfo.streak);
            }
         }
         if (!this.unitInfo.streak.global)
         {
            switch (this.unitInfo.streak.id)
            {
               case "mine":
                  if (this.game && this.game.bullets && Stats_Guns.gunOb["mine"])
                  {
                     this.game.bullets.push(new Stats_Guns.gunOb["mine"].cls(this.game, this, this.aimRoation, x, y, 0, "mine"));
                  }
                  this.endKillstreak();
                  break;
               case "smoke":
                  if (this.game)
                  {
                     this.game.playScreenSound(S_Skill, x, y);
                     this.game.createEffect(x, y - 50, "smokeBomb", "idle", true);
                     if (this.game.arena && this.game.arena.spawns && this.game.arena.spawns.length > 0)
                     {
                        _loc2_ = 0;
                        do
                        {
                           _loc2_++;
                           _loc1_ = UT.randEl(this.game.arena.spawns);
                        }
                        while (_loc1_ && UT.getDist(x, y, _loc1_.x, _loc1_.y) < 80 && _loc2_ < 20);
                        if (_loc1_)
                        {
                           this.setAiSpawnNode(_loc1_);
                           x = _loc1_.x + UT.rand(-5, 5);
                           y = _loc1_.y;
                        }
                     }
                     if (this.mov)
                     {
                        this.mov.xVel = 0;
                        this.mov.yVel = 0;
                     }
                     this.game.createEffect(x, y - 50, "smokeBomb", "idle", true);
                     this.game.playScreenSound(S_Skill, x, y);
                  }
                  this.endKillstreak();
                  break;
               case "surge":
                  if (this.game) { this.game.playScreenSound(S_Skill, x, y); }
                  if (this.status) { this.status.sSurge = 150; }
                  if (this.game)
                  {
                     this.game.createEffect(x, y - 30, "surge");
                     if (this.game.arena) { this.game.arena.setShake(5, 5); }
                  }
                  break;
               case "mirror":
                  if (this.game)
                  {
                     this.game.playScreenSound(S_Skill, x, y);
                     this.game.playScreenSound(S_Ice, x, y);
                     this.game.createEffect(x, y - 30, "shieldHexBlue");
                  }
                  if (this.status) { this.status.sReflect = 150; }
                  break;
               case "fire":
                  if (this.game) { this.game.playScreenSound(S_Skill, x, y); }
                  if (this.status) { this.status.sFire = 300; }
                  if (this.game)
                  {
                     this.game.createEffect(x, y - 30, "surge");
                     if (this.game.arena) { this.game.arena.setShake(8, 8); }
                  }
                  break;
               case "vest":
                  if (!this.team)
                  {
                     this.getKevlar();
                  }
                  else
                  {
                     SH.playSound(S_Ice);
                     if (this.game && this.game.units)
                     {
                        _loc2_ = 0;
                        while (_loc2_ < this.game.units.length)
                        {
                           var _loc3_:Unit = this.game.units[_loc2_] as Unit;
                           if (_loc3_ && !_loc3_.dead && _loc3_.team == this.team)
                           {
                              _loc3_.getKevlar(false);
                           }
                           _loc2_++;
                        }
                     }
                  }
                  this.endKillstreak();
                  break;
               case "rapid":
                  if (!this.team)
                  {
                     if (this.game)
                     {
                        this.game.playScreenSound(S_Heal, x, y);
                        this.game.createEffect(x, y - 40, "heal");
                     }
                     if (this.status) { this.status.sRapidHeal = 300; }
                  }
                  else
                  {
                     SH.playSound(S_Heal);
                     if (this.game && this.game.units)
                     {
                        _loc2_ = 0;
                        while (_loc2_ < this.game.units.length)
                        {
                           var _loc4_:Unit = this.game.units[_loc2_] as Unit;
                           if (_loc4_ && !_loc4_.dead && _loc4_.team == this.team)
                           {
                              if (_loc4_.status) { _loc4_.status.sRapidHeal = 300; }
                              if (this.game) { this.game.createEffect(_loc4_.x, _loc4_.y - 40, "heal"); }
                           }
                           _loc2_++;
                        }
                     }
                  }
                  break;
            }
         }
         else if (this.game)
         {
            this.game.createKillstreak(this, this.unitInfo.streak.id);
         }
         if (this.human)
         {
            if (this.game && this.game.hud && this.unitInfo.streak.allyUse)
            {
               this.game.hud.setMsg(this, this.unitInfo.streak.allyUse);
            }
            if (this.unitInfo.streak.allySound)
            {
               SH.playVoice(this.unitInfo.streak.allySound);
            }
         }
         else if (this.team == 1 && this.unitInfo.streak.allyUse)
         {
            if (this.game && this.game.hud)
            {
               this.game.hud.setMsg(this, this.unitInfo.streak.allyUse);
            }
            if (this.unitInfo.streak.allySound)
            {
               SH.playVoice(this.unitInfo.streak.allySound);
            }
         }
         else if (this.team == 2 && this.unitInfo.streak.enemyUse)
         {
            if (this.game && this.game.hud)
            {
               this.game.hud.setMsgRandomTeammate(1, this.unitInfo.streak.enemyUse);
            }
            if (this.unitInfo.streak.enemySound)
            {
               SH.playVoice(this.unitInfo.streak.enemySound);
            }
         }
         else if (this.team == 0 && this.unitInfo.streak.enemyUse)
         {
            if (this.game && this.game.hud && this.game.player)
            {
               this.game.hud.setMsg(this.game.player, this.unitInfo.streak.enemyUse);
            }
            if (this.unitInfo.streak.enemySound)
            {
               SH.playVoice(this.unitInfo.streak.enemySound);
            }
         }
      }
      
      public function getKevlar(param1:Boolean = true) : void
      {
         if (this.game)
         {
            this.game.playScreenSound(S_Ice, x, y);
            this.game.createEffect(x, y - 30, "shieldHex");
         }
         if (this.status)
         {
            this.status.shCur = 100;
         }
      }
      
      public function startKillstreak() : void
      {
         this.canUseStreak = true;
         this.streakInProgress = false;
         if (this.game)
         {
            this.game.createParticle(x, y - 70, "slowText", 0, null, "bigText", "killstreak");
            this.game.createParticle(x, y - 60, "slowText", 0, null, "bigText", "ready");
         }
         if (this.human && this.game && this.game.hud && this.unitInfo && this.unitInfo.streak)
         {
            this.game.hud.txt_streakready.text = this.unitInfo.streak.name + " ready,\nPress E or Ctrl to use!";
            SH.playSound(S_Killstreak, true);
            this.game.hud.mc_streakarrow.visible = true;
         }
      }
      
      public function endKillstreak() : void
      {
         this.streakInProgress = false;
         this.canUseStreak = false;
         this.setKillstreakNum(0);
         if (this.human && this.game && this.game.hud)
         {
            this.game.hud.txt_streakready.text = "";
         }
      }
      
      public function setKillstreakNum(param1:uint) : void
      {
         if (!this.human || !this.game || !this.game.hud || !this.unitInfo || !this.unitInfo.streak)
         {
            return;
         }
         if (this.unitInfo.streak.id != "none")
         {
            var _loc2_:uint = this.unitInfo.skill && this.unitInfo.skill.id != "charisma"
               ? uint(this.unitInfo.streak.kills)
               : uint(this.unitInfo.streak.kills) - 1;
            this.game.hud.txt_streaknum.text = param1 + "/" + _loc2_;
         }
         else
         {
            this.game.hud.txt_streaknum.text = "";
         }
      }
      
      private function hitTestAll(param1:Number = 0, param2:Number = 0, param3:Boolean = false) : *
      {
         if (!this.game || !this.game.arena || !this.game.arena.wall)
         {
            return null;
         }
         var _loc5_:uint = 0;
         var _loc4_:uint = this.game.arena.wall.getPixel32(x + param1, y + param2);
         if (!(Boolean(_loc4_) && _loc4_.toString(16).substring(0, 2) == "ff"))
         {
            if (this.game.units)
            {
               _loc5_ = 0;
               while (_loc5_ < this.game.units.length)
               {
                  var _loc6_:Unit = this.game.units[_loc5_] as Unit;
                  if (_loc6_ && _loc6_ != this && !_loc6_.dead && !this.isSameTeam(_loc6_))
                  {
                     if (UT.inBox(x + param1, y + param2, _loc6_.x - 20, _loc6_.y - 80, 40, 80))
                     {
                        return _loc6_;
                     }
                  }
                  _loc5_++;
               }
            }
            if (param3 && this.game.physWorld && this.game.physWorld.actors)
            {
               _loc5_ = 0;
               while (_loc5_ < this.game.physWorld.actors.length)
               {
                  var _loc7_:* = this.game.physWorld.actors[_loc5_];
                  if (_loc7_ && _loc7_.rdBody && _loc7_.rdBody.GetDefinition() && _loc7_.rdBody.GetDefinition().userData)
                  {
                     var _loc8_:Object = _loc7_.rdBody.GetDefinition().userData;
                     if (UT.getDist(x + param1, y + param2, Number(_loc8_.x), Number(_loc8_.y)) < 30)
                     {
                        return _loc7_;
                     }
                  }
                  _loc5_++;
               }
            }
            return null;
         }
         return _loc4_.toString(16).substring(2);
      }
      
      protected function getPixel(param1:Number = 0, param2:Number = 0) : uint
      {
         if (!this.game || !this.game.arena || !this.game.arena.wall)
         {
            return 0;
         }
         return this.game.arena.wall.getPixel32(x + param1, y + param2);
      }
      
      internal function frame1() : *
      {
         stop();
      }
   }
}