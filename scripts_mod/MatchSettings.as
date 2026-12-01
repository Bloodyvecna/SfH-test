package
{
   import flash.display.MovieClip;
   
   public class MatchSettings
   {
      public static var qmBotNames:Array;
      public static var qmMap:String;
      public static var qmMode:String;
      public static var qmSoldiers:int;
      public static var qmScore:uint;
      public static var qmMod:String;
      public static var qmSkills:Boolean;
      public static var qmStreaks:Boolean;
      public static var qmTeams:Boolean;
      public static var qmDiff:uint;
      public static var qmBots0:Array;
      public static var qmBots1:Array;
      public static var qmBots2:Array;
      public static var caStage:uint;
      public static var caType:uint;
      public static var caMap:String;
      public static var caMode:String;
      public static var caScore:uint;
      public static var caDiff:uint;
      public static var caSpecial:String;
      public static var caName:String;
      public static var caDesc:String;
      public static var caBots:Array;
      public static var caPlayer:Object;
      public static var preCutSong:*;
      public static var preCutFrames:Array;
      public static var postCutSong:*;
      public static var postCutFrames:Array;
      public static var useMap:Object;
      public static var useMode:String;
      public static var useSoldiers:int;
      public static var useScore:uint;
      public static var useMod:String;
      public static var useSkills:Boolean;
      public static var useStreaks:Boolean;
      public static var useBots:Array;
      public static var usePlayer:Object;
      public static var useTeams:Boolean;
      public static var useExtra:Object;
      public static var useSong:*;
      public static var isCampaign:Boolean;
      
      private var game:Game;
      private var initiated:Boolean = false;
      private var team0:Array;
      private var team1:Array;
      private var team2:Array;
      public var team1score:int = 0;
      public var team2score:int = 0;
      private var fc:uint = 0;
      
      public function MatchSettings(param1:Game)
      {
         this.game = param1;
         this.team0 = [];
         this.team1 = [];
         this.team2 = [];
      }
      
      protected static function onMatchSettingsInit() : void
      {
      }
      
      protected function onMatchTick() : void
      {
      }
      
      protected function onScoresUpdated() : void
      {
      }
      
      public static function Init() : void
      {
         qmBotNames = [];
         qmBotNames.push("GameBuilder15", "Mir", "Thrax", "R3taliate", "Dovahkiin", "Caboose", "Stg Don", "Sir", "Jack Krauser", "Theraze", "Noobkiller", "Chickitay", "Supa4ourz", "Vagueshade", "Yours Truly", "Bullish", "Masterfish", "Juice_Box", "Sundalo37", "Sgt. Sledge", "Hurmboy", "Captain Boehlke", "DB2016");
         qmBotNames.push("Rising Legend", "Standgrounding", "Ec10125", "Necro creed", "Ecks2579", "Vandroid X", "legend2012", "Cpt. Citrus", "Dr. Ducko", "Commandodude", "xXNutron101Xx", "The Operator", "Roland", "Malfurion", "myguy25", "Corporal Poy");
         qmBotNames.push("Sgt. Johnson");
         qmBotNames.push("J.A. Prufrock", "J. Locke", "J. Ramirez", "M. McFly", "P. North", "S. Claus", "T. Soprano", "M. Corleone", "C.F. Kane", "J. Milton", "A. Gold", "N. Thompson", "Pvt. Pile", "N. Stark", "J. McNulty", "R. Hazuki", "J.T. Kirk", "Mischief", "J. Matrix", "J. Bond", "J. Bourne", "J. Bauer");
         qmBotNames.push("JoeyJ", "Saint", "Morde", "Garen", "Goldeneye", "PeeWee", "Bravo", "Johnson", "MrMatrix", "Jeepers", "Polly", "Donut", "Raze");
         qmBotNames.push("MaestroRage", "WaterFlame", "NemesisTheory", "sonicmega");
         qmMap = "foundry";
         qmMode = "dm";
         qmTeams = false;
         qmSoldiers = 0;
         qmScore = 10;
         qmMod = "none";
         qmSkills = true;
         qmStreaks = true;
         qmDiff = 1;
         qmBots0 = [];
         qmBots1 = [];
         qmBots2 = [];
         onMatchSettingsInit();
      }
      
      private static function getQmBotArray(pTeam:uint) : Array
      {
         switch (pTeam)
         {
            case 0:
               if (!qmBots0) { qmBots0 = []; }
               return qmBots0;
            case 1:
               if (!qmBots1) { qmBots1 = []; }
               return qmBots1;
            case 2:
               if (!qmBots2) { qmBots2 = []; }
               return qmBots2;
            default:
               return null;
         }
      }
      
      private static function pickUniqueQmBotName(pRoster:Array) : String
      {
         if (!qmBotNames || qmBotNames.length == 0)
         {
            return "Bot";
         }
         var _loc1_tries:uint = 0;
         while (_loc1_tries < 50)
         {
            var _loc2_name:String = String(UT.randEl(qmBotNames));
            var _loc3_exists:Boolean = false;
            var _loc4_i:uint = 0;
            while (_loc4_i < pRoster.length)
            {
               if (pRoster[_loc4_i] && pRoster[_loc4_i].name == _loc2_name)
               {
                  _loc3_exists = true;
                  break;
               }
               _loc4_i++;
            }
            if (!_loc3_exists)
            {
               return _loc2_name;
            }
            _loc1_tries++;
         }
         return String(UT.randEl(qmBotNames));
      }
      
      public static function addBot(param1:uint) : void
      {
         var _loc1_roster:Array = getQmBotArray(param1);
         if (!_loc1_roster)
         {
            return;
         }
         var _loc2_name:String = pickUniqueQmBotName(_loc1_roster);
         var _loc3_bot:Object = {
            "name": _loc2_name,
            "skin": param1 ? param1 + 1 : UT.irand(1, 5),
            "team": param1,
            "level": 1,
            "extra": {}
         };
         _loc1_roster.push(_loc3_bot);
      }
      
      public static function remBot(param1:uint) : void
      {
         var _loc1_roster:Array = getQmBotArray(param1);
         if (_loc1_roster && _loc1_roster.length > 0)
         {
            _loc1_roster.pop();
         }
      }
      
      public static function setBotStats(param1:Object) : void
      {
         if (!param1)
         {
            return;
         }
         param1.diff = qmDiff;
         var _loc1_lvl:int = int(Stats_Classes.getAiLevel(qmDiff));
         param1.level = _loc1_lvl < 1 ? 1 : _loc1_lvl;
         param1.soldier = !useSoldiers ? UT.irand(1, 4) : useSoldiers;
         param1.primary = Stats_Guns.getRandPrimary(param1);
         param1.secondary = Stats_Guns.getRandSecondary(param1);
         param1._skill = Stats_Skills.getRandSkill(param1);
         param1._streak = Stats_Streaks.getRandStreak(param1);
      }
      
      public static function startQuickmatch() : void
      {
         isCampaign = false;
         useMap = Stats_Maps.getMap(qmMap);
         useMode = qmMode;
         useSoldiers = qmSoldiers;
         useScore = qmScore;
         useMod = qmMod;
         useSkills = qmSkills;
         useStreaks = qmStreaks;
         useTeams = qmTeams;
         useExtra = {};
         postCutFrames = [];
         preCutFrames = [];
         postCutSong = null;
         preCutSong = null;
         var _loc1_b0:Array = qmBots0 ? qmBots0 : [];
         var _loc2_b1:Array = qmBots1 ? qmBots1 : [];
         var _loc3_b2:Array = qmBots2 ? qmBots2 : [];
         if (!useTeams)
         {
            useBots = _loc1_b0.concat();
         }
         else
         {
            useBots = _loc2_b1.concat(_loc3_b2);
         }
         var _loc4_i:uint = 0;
         while (_loc4_i < useBots.length)
         {
            setBotStats(useBots[_loc4_i]);
            _loc4_i++;
         }
         updatePlayer();
      }
      
      public static function startCampaign() : void
      {
         isCampaign = true;
         useMap = Stats_Maps.getMap(caMap);
         useMode = caMode;
         useScore = caScore;
         useMod = "";
         useSkills = true;
         useStreaks = true;
         var _loc1_modeInfo:Object = Stats_Misc.getGameMode(useMode);
         useTeams = _loc1_modeInfo && _loc1_modeInfo.teams == 2;
         useBots = caBots ? caBots : [];
         if (!caPlayer || !caPlayer.soldier)
         {
            useSoldiers = 0;
         }
         else
         {
            useSoldiers = int(caPlayer.soldier);
         }
         updatePlayer();
      }
      
      private static function getClassSaveSafe(pSoldier:uint) : Object
      {
         if (!SD || !SD.classSaves || pSoldier >= SD.classSaves.length || !SD.classSaves[pSoldier])
         {
            return {
               "skin": 1,
               "skill": "none",
               "streak": "none",
               "primary": "none",
               "secondary": "none",
               "level": 1
            };
         }
         return SD.classSaves[pSoldier];
      }
      
      public static function updatePlayer() : void
      {
         var _loc1_soldier:uint = 0;
         var _loc2_save:Object = null;
         if (!isCampaign)
         {
            _loc1_soldier = !useSoldiers ? uint(SD ? SD.selClass : 0) : uint(useSoldiers);
            _loc2_save = getClassSaveSafe(_loc1_soldier);
            usePlayer = {
               "name": SD ? SD.name : "Player",
               "soldier": _loc1_soldier,
               "skin": !qmTeams ? _loc2_save.skin : 2,
               "team": !useTeams ? 0 : 1,
               "_skill": _loc2_save.skill,
               "_streak": _loc2_save.streak,
               "primary": _loc2_save.primary,
               "secondary": _loc2_save.secondary,
               "level": _loc2_save.level,
               "extra": {}
            };
         }
         else
         {
            var _loc3_ca:* = caPlayer ? caPlayer : {};
            _loc1_soldier = !_loc3_ca.soldier ? uint(SD ? SD.selClass : 0) : uint(_loc3_ca.soldier);
            _loc2_save = getClassSaveSafe(_loc1_soldier);
            usePlayer = {
               "name": !_loc3_ca.name ? (SD ? SD.name : "Player") : _loc3_ca.name,
               "soldier": _loc1_soldier,
               "skin": !_loc3_ca.skin ? _loc2_save.skin : _loc3_ca.skin,
               "team": _loc3_ca.team,
               "_skill": !_loc3_ca._skill ? _loc2_save.skill : _loc3_ca._skill,
               "_streak": !_loc3_ca._streak ? _loc2_save.streak : _loc3_ca._streak,
               "primary": !_loc3_ca.primary ? _loc2_save.primary : _loc3_ca.primary,
               "secondary": !_loc3_ca.secondary ? _loc2_save.secondary : _loc3_ca.secondary,
               "level": _loc2_save.level,
               "extra": _loc3_ca.extra ? _loc3_ca.extra : {}
            };
         }
         usePlayer.diff = 10;
      }
      
      private function getTeamArraySafe(pTeam:uint) : Array
      {
         switch (pTeam)
         {
            case 0:
               if (!this.team0) { this.team0 = []; }
               return this.team0;
            case 1:
               if (!this.team1) { this.team1 = []; }
               return this.team1;
            case 2:
               if (!this.team2) { this.team2 = []; }
               return this.team2;
            default:
               return null;
         }
      }
      
      public function Init() : void
      {
         this.initiated = true;
         this.team0 = [];
         this.team1 = [];
         this.team2 = [];
         if (!this.game || !this.game.units)
         {
            return;
         }
         if (useTeams)
         {
            var _loc1_i:uint = 0;
            while (_loc1_i < this.game.units.length)
            {
               var _loc2_u:* = this.game.units[_loc1_i];
               if (_loc2_u)
               {
                  var _loc3_bucket:Array = getTeamArraySafe(uint(_loc2_u.team));
                  if (_loc3_bucket)
                  {
                     _loc3_bucket.push(_loc2_u);
                  }
               }
               _loc1_i++;
            }
            if (this.game.hud && this.game.hud.setScoreBar)
            {
               this.game.hud.setScoreBar(1, 0, 2, 0);
            }
         }
         else
         {
            this.team0 = this.game.units.concat();
            if (this.game.hud && this.game.hud.setScoreBar && this.game.player)
            {
               var _loc4_rival:* = this.game.units.length > 1 ? this.game.units[1] : this.game.player;
               this.game.hud.setScoreBar(
                  this.game.player.team,
                  this.game.player.pscore,
                  _loc4_rival ? _loc4_rival.team : 0,
                  _loc4_rival ? _loc4_rival.pscore : 0
               );
            }
         }
         this.updateScores();
      }
      
      public function EnterFrame() : void
      {
         ++this.fc;
         if (useMode == "dom" && this.fc % 90 == 0)
         {
            if (this.game && this.game.arena && this.game.arena.holdpoints)
            {
               var _loc1_hpList:Array = this.game.arena.holdpoints;
               var _loc2_i:uint = 0;
               while (_loc2_i < _loc1_hpList.length)
               {
                  var _loc3_hp:* = _loc1_hpList[_loc2_i];
                  if (_loc3_hp && _loc3_hp.curTeam && _loc3_hp.unitCaptured)
                  {
                     _loc3_hp.unitCaptured.pscore = Number(_loc3_hp.unitCaptured.pscore) + 1;
                  }
                  _loc2_i++;
               }
            }
            this.updateScores();
         }
         this.onMatchTick();
      }
      
      public function updateScores() : void
      {
         if (!this.initiated || !this.game)
         {
            return;
         }
         var _loc1_i:uint = 0;
         switch (useMode)
         {
            case "dm":
            case "zom":
            case "jug":
               var _loc2_topBot:* = null;
               if (!this.team0)
               {
                  this.team0 = [];
               }
               _loc1_i = 0;
               while (_loc1_i < this.team0.length)
               {
                  var _loc3_u0:* = this.team0[_loc1_i];
                  if (_loc3_u0)
                  {
                     if (!_loc3_u0.human && (!_loc2_topBot || _loc3_u0.pscore > _loc2_topBot.pscore))
                     {
                        _loc2_topBot = _loc3_u0;
                     }
                     if (_loc3_u0.pscore >= useScore)
                     {
                        _loc3_u0.pscore = useScore;
                        if (this.game.endGame)
                        {
                           this.game.endGame(Boolean(_loc3_u0.human));
                        }
                     }
                  }
                  _loc1_i++;
               }
               if (this.game.hud && this.game.hud.setScoreBar && this.game.player)
               {
                  var _loc4_oppTeam:uint = _loc2_topBot ? uint(_loc2_topBot.team) : uint(this.game.player.team);
                  var _loc5_oppScore:Number = _loc2_topBot ? Number(_loc2_topBot.pscore) : 0;
                  this.game.hud.setScoreBar(this.game.player.team, this.game.player.pscore, _loc4_oppTeam, _loc5_oppScore);
               }
               break;
            case "tdm":
            case "dom":
            case "ctf":
               if (!this.team1) { this.team1 = []; }
               if (!this.team2) { this.team2 = []; }
               this.team1.sortOn("pscore", Array.NUMERIC | Array.DESCENDING);
               this.team2.sortOn("pscore", Array.NUMERIC | Array.DESCENDING);
               this.team1score = 0;
               _loc1_i = 0;
               while (_loc1_i < this.team1.length)
               {
                  if (this.team1[_loc1_i])
                  {
                     this.team1score += int(this.team1[_loc1_i].pscore);
                  }
                  _loc1_i++;
               }
               this.team2score = 0;
               _loc1_i = 0;
               while (_loc1_i < this.team2.length)
               {
                  if (this.team2[_loc1_i])
                  {
                     this.team2score += int(this.team2[_loc1_i].pscore);
                  }
                  _loc1_i++;
               }
               if (this.team1score >= int(useScore))
               {
                  this.team1score = int(useScore);
                  if (this.game.endGame)
                  {
                     this.game.endGame(true);
                  }
               }
               else if (this.team2score >= int(useScore))
               {
                  this.team2score = int(useScore);
                  if (this.game.endGame)
                  {
                     this.game.endGame(false);
                  }
               }
               if (this.game.hud && this.game.hud.setScoreBar)
               {
                  this.game.hud.setScoreBar(1, this.team1score, 2, this.team2score);
               }
               break;
         }
         this.onScoresUpdated();
      }
      
      private function isUnitNoSpawn(pUnit:*) : Boolean
      {
         if (!pUnit || !pUnit.unitInfo || !pUnit.unitInfo.extra)
         {
            return false;
         }
         return Boolean(pUnit.unitInfo.extra.noSpawn);
      }
      
      public function showScores(param1:MovieClip) : void
      {
         if (!param1)
         {
            return;
         }
         var _loc1_y:Number = 0;
         param1.addChild(new ScoreBar(_loc1_y, null, "top"));
         var _loc2_i:uint = 0;
         if (useTeams)
         {
            if (!this.team1) { this.team1 = []; }
            if (!this.team2) { this.team2 = []; }
            this.team1.sortOn("pscore", Array.NUMERIC | Array.DESCENDING);
            this.team2.sortOn("pscore", Array.NUMERIC | Array.DESCENDING);
            this.team1score = 0;
            _loc2_i = 0;
            while (_loc2_i < this.team1.length)
            {
               if (this.team1[_loc2_i])
               {
                  this.team1score += int(this.team1[_loc2_i].pscore);
               }
               _loc2_i++;
            }
            this.team2score = 0;
            _loc2_i = 0;
            while (_loc2_i < this.team2.length)
            {
               if (this.team2[_loc2_i])
               {
                  this.team2score += int(this.team2[_loc2_i].pscore);
               }
               _loc2_i++;
            }
            if (this.team1score > int(useScore))
            {
               this.team1score = int(useScore);
            }
            if (this.team2score > int(useScore))
            {
               this.team2score = int(useScore);
            }
            var _loc3_firstTeam:uint = this.team1score < this.team2score ? 2 : 1;
            var _loc4_secondTeam:uint = _loc3_firstTeam == 1 ? 2 : 1;
            var _loc5_firstRoster:Array = _loc3_firstTeam == 1 ? this.team1 : this.team2;
            var _loc6_secondRoster:Array = _loc4_secondTeam == 1 ? this.team1 : this.team2;
            var _loc7_firstScore:int = _loc3_firstTeam == 1 ? this.team1score : this.team2score;
            var _loc8_secondScore:int = _loc4_secondTeam == 1 ? this.team1score : this.team2score;
            _loc1_y += 20;
            param1.addChild(new ScoreBar(_loc1_y, null, "team" + _loc3_firstTeam + "_player", (_loc3_firstTeam != 1 ? "Orange" : "Blue") + " Team", _loc7_firstScore));
            _loc2_i = 0;
            while (_loc2_i < _loc5_firstRoster.length)
            {
               if (!isUnitNoSpawn(_loc5_firstRoster[_loc2_i]))
               {
                  _loc1_y += 20;
                  param1.addChild(new ScoreBar(_loc1_y, _loc5_firstRoster[_loc2_i]));
               }
               _loc2_i++;
            }
            _loc1_y += 20;
            param1.addChild(new ScoreBar(_loc1_y, null, "team" + _loc4_secondTeam + "_player", (_loc4_secondTeam != 1 ? "Orange" : "Blue") + " Team", _loc8_secondScore));
            _loc2_i = 0;
            while (_loc2_i < _loc6_secondRoster.length)
            {
               if (!isUnitNoSpawn(_loc6_secondRoster[_loc2_i]))
               {
                  _loc1_y += 20;
                  param1.addChild(new ScoreBar(_loc1_y, _loc6_secondRoster[_loc2_i]));
               }
               _loc2_i++;
            }
         }
         else
         {
            if (!this.team0)
            {
               this.team0 = [];
            }
            this.team0.sortOn("pscore", Array.NUMERIC | Array.DESCENDING);
            _loc2_i = 0;
            while (_loc2_i < this.team0.length)
            {
               if (!isUnitNoSpawn(this.team0[_loc2_i]))
               {
                  _loc1_y += 20;
                  param1.addChild(new ScoreBar(_loc1_y, this.team0[_loc2_i]));
               }
               _loc2_i++;
            }
         }
      }
   }
}