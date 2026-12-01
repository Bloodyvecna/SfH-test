package
{
   public class Stats_Campaign
   {
      private static var showStatsOnly:Boolean = false;
      public static var sn:uint = 0;
      public static var fc:uint = 0;

      public function Stats_Campaign()
      {
      }

      protected static function onCampaignMatchConfigured(pType:uint, pStage:uint) : void
      {
      }

      protected static function onCampaignScriptTick(pGame:Game) : void
      {
      }

      protected static function onCampaignStageReset(pMode:String, pMap:String) : void
      {
      }

      protected static function onCampaignBotAdded(pBot:Object) : void
      {
      }

      public static function setMatch(param1:uint, param2:Boolean = false) : void
      {
         if(!MatchSettings)
         {
            return;
         }

         MatchSettings.caStage = param1;
         showStatsOnly = param2;

         if(MatchSettings.caType == 0)
         {
            switch(MatchSettings.caStage)
            {
               case 1:
                  setCutscene(M_Slow, [1, 2, 3], null, [4, 5, 35]);
                  setLvl("tdm", 15, "tut", 1, null, "Under Siege", "A research facility is being attacked. You hold very vital information, escape with your life!\n\n[Tutorial Level]", "Play as Scientist", {});
                  setPlr(1, "Scientist", "medic", 7, "M4", "USP", "none", "none", 0, {
                     "285": null,
                     "noAim": true
                  });
                  addBot(2, "Unknown", "tank", 5, "Beretta", "USP", "none", "none", 0, {
                     "spawn": {
                        "x": 1530,
                        "y": 695,
                        "node": "a"
                     }
                  });
                  addBot(2, "Unknown", "soldier", 5, "Socom", "USP", "none", "none", 0, {
                     "spawn": {
                        "x": 1760,
                        "y": 695,
                        "node": "a"
                     },
                     "aimReverse": true
                  });
                  addBot(2, "Unknown", "medic", 5, "USP", "USP", "none", "none", 0, {
                     "spawn": {
                        "x": 1790,
                        "y": 695,
                        "node": "a"
                     },
                     "aimReverse": true
                  });
                  addBot(1, "Soldier", "soldier", 1, "Saw", "USP", "none", "none", 7, {"noSpawn": true});
                  break;

               case 2:
                  setCutscene(M_Slow, [6, 7], null, null);
                  setLvl("tdm", 20, "swamp", 2, M_Rocket, "Rebellion", "Rebels are setting up camp near a civilian dig site in South America, put an end to it.", "", {});
                  setPlr(1, "", "", 1, "", "", "", "", 0, {});
                  addBot(1, "Toad", "medic", 1, "", "", "regen", "rapid", 3, {});
                  addBot(1, "Bull", "tank", 1, "", "", "will", "vest", 3, {});
                  addBot(1, "Riggs", "soldier", 1, "", "", "resist", "gas", 3, {});
                  addBot(1, "Shadow", "sniper", 1, "", "", "vital", "radar", 3, {});
                  addBot(2, "Rebel", "sniper", 3, "", "", "none", "none", 2, {});
                  addBot(2, "Rebel", "medic", 3, "", "", "none", "none", 2, {});
                  addBot(2, "Rebel", "soldier", 3, "", "", "none", "none", 2, {});
                  break;

               case 3:
                  setCutscene(M_Plane, [8, 9], null, [10]);
                  setLvl("tdm", 25, "plane", 2, null, "Hijacked", "On the plane trip back you're attacked by an unknown enemy force... Why?", "", {});
                  setPlr(1, "", "", 1, "", "", "", "", 0, {});
                  addBot(1, "Jenkins", "sniper", 2, "", "", "none", "none", 3, {});
                  addBot(1, "Toad", "medic", 1, "", "", "regen", "rapid", 3, {});
                  addBot(1, "Bull", "tank", 1, "", "", "will", "vest", 3, {});
                  addBot(1, "Riggs", "soldier", 1, "", "", "resist", "gas", 3, {});
                  addBot(1, "Shadow", "sniper", 1, "", "", "vital", "radar", 3, {});
                  addBot(2, "Unknown", "medic", 5, "", "", "none", "none", 3, {});
                  addBot(2, "Unknown", "tank", 5, "", "", "none", "none", 3, {});
                  addBot(2, "Unknown", "soldier", 5, "", "", "none", "none", 3, {});
                  addBot(2, "Unknown", "sniper", 5, "", "", "none", "none", 3, {});
                  break;

               case 4:
                  setCutscene(null, null, null, null);
                  setLvl("dm", 15, "cave", 3, M_Slow, "Infection", "You have crash landed on an island near a reasearch facility. Some of your friends are here, but something's wrong...", "", {});
                  setPlr(1, "", "", 1, "", "", "", "", 0, {
                     "spawn": {
                        "x": 368,
                        "y": 81,
                        "node": "a"
                     },
                     "parachute": true,
                     "constAnim": "parachute1",
                     "paraOnce": true
                  });
                  addBot(1, "Jenkins", "sniper", 2, "", "", "none", "none", 4, {});
                  addBot(0, "Miller", "sniper", 6, "", "", "none", "none", 3, {});
                  addBot(0, "Tomson", "medic", 6, "", "", "none", "none", 3, {});
                  addBot(0, "Carter", "soldier", 6, "", "", "none", "none", 3, {});
                  addBot(0, "McCoy", "tank", 6, "", "", "none", "none", 3, {});
                  break;

               case 5:
                  setCutscene(M_Train, [11], M_Slow, [40, 12, 13, 14, 41, 15, 16]);
                  setLvl("tdm", 15, "tut", 3, null, "Siege Under", "A nearby building seems to be under attack. Investigate and rescue any survivors.", "", {});
                  setPlr(1, "", "", 1, "", "", "", "", 0, {
                     "spawn": {
                        "x": 1010,
                        "y": 160,
                        "node": "a"
                     },
                     "noShoot": true
                  });
                  addBot(2, "Unknown", "tank", 5, "Beretta", "USP", "none", "none", 4, {});
                  addBot(2, "Unknown", "soldier", 5, "Socom", "USP", "none", "none", 4, {});
                  addBot(2, "Unknown", "medic", 5, "USP", "USP", "none", "none", 4, {});
                  addBot(1, "Scientist", "medic", 7, "M4", "USP", "none", "none", 5, {});
                  break;

               case 6:
                  setCutscene(null, null, null, [17, 18]);
                  setLvl("dom", 100, "swamp2", 4, M_Slow, "The Cure", "Search the swamps for the special plants for the toxin cure.", "", {});
                  setPlr(1, "", "", 1, "", "", "", "", 0, {});
                  addBot(1, "Toad", "medic", 1, "", "", "regen", "rapid", 4, {});
                  addBot(1, "Bull", "tank", 1, "", "", "will", "vest", 4, {});
                  addBot(1, "Riggs", "soldier", 1, "", "", "resist", "gas", 4, {});
                  addBot(1, "Shadow", "sniper", 1, "", "", "vital", "radar", 4, {});
                  addBot(2, "Unknown", "medic", 5, "", "", "none", "none", 4, {"noSpawn": true});
                  addBot(2, "Unknown", "tank", 5, "", "", "none", "none", 4, {"noSpawn": true});
                  addBot(2, "Unknown", "soldier", 5, "", "", "none", "none", 4, {"noSpawn": true});
                  addBot(2, "Unknown", "sniper", 5, "", "", "none", "none", 4, {"noSpawn": true});
                  break;

               case 7:
                  setCutscene(null, null, M_Slow, [34, 19]);
                  setLvl("ctf", 3, "foundry", 4, M_Rocket, "Intelligence", "We have the headquarters location of our unknown enemies. Infiltrate their base and see what you can find.", "", {});
                  setPlr(1, "", "", 1, "", "", "", "", 0, {});
                  addBot(1, "Toad", "medic", 1, "", "", "regen", "rapid", 4, {});
                  addBot(1, "Bull", "tank", 1, "", "", "will", "vest", 4, {});
                  addBot(1, "Riggs", "soldier", 1, "", "", "resist", "gas", 4, {});
                  addBot(1, "Shadow", "sniper", 1, "", "", "vital", "radar", 4, {});
                  addBot(2, "Unknown", "medic", 5, "", "", "none", "none", 4, {});
                  addBot(2, "Unknown", "tank", 5, "", "", "none", "none", 4, {});
                  addBot(2, "Unknown", "soldier", 5, "", "", "none", "none", 4, {});
                  addBot(2, "Unknown", "sniper", 5, "", "", "none", "none", 4, {});
                  break;

               case 8:
                  setCutscene(M_Plane, [20], null, null);
                  setLvl("tdm", 20, "cave2", 5, null, "Tropic Thunder", "Globex is assaulting the research facility: stop them at once! We need that facility intact for the cure; it's our only hope!", "", {});
                  setPlr(1, "", "", 1, "", "", "", "", 0, {});
                  addBot(1, "Toad", "medic", 1, "", "", "regen", "rapid", 5, {});
                  addBot(1, "Bull", "tank", 1, "", "", "will", "vest", 5, {});
                  addBot(1, "Riggs", "soldier", 1, "", "", "resist", "gas", 5, {});
                  addBot(1, "Shadow", "sniper", 1, "", "", "vital", "radar", 5, {});
                  addBot(2, "Globex", "medic", 5, "", "", "none", "none", 5, {});
                  addBot(2, "Globex", "tank", 5, "", "", "none", "none", 5, {});
                  addBot(2, "Globex", "soldier", 5, "", "", "none", "none", 5, {});
                  addBot(2, "Globex", "sniper", 5, "", "", "none", "none", 5, {});
                  break;

               case 9:
                  setCutscene(null, null, null, [21]);
                  setLvl("dom", 100, "tut", 5, M_Slow, "Hide and Seek", "The facility is destroyed and overrun with the infected, secure all of the remaining data.", "", {});
                  setPlr(1, "", "", 1, "", "", "", "", 0, {});
                  addBot(1, "Bull", "tank", 1, "", "", "will", "vest", 6, {});
                  addBot(2, "Infected", "tank", 6, "", "", "health", "surge", 4, {});
                  addBot(2, "Infected", "medic", 6, "", "", "health", "surge", 4, {});
                  addBot(2, "Infected", "soldier", 6, "", "", "health", "surge", 4, {});
                  addBot(2, "Infected", "sniper", 6, "", "", "health", "surge", 4, {});
                  break;

               case 10:
                  setCutscene(null, null, null, [22]);
                  setLvl("tdm", 30, "foundry2", 6, M_Boss, "The Return", "Globex won't give up their assault... We need to find out all of what they know.", "", {});
                  setPlr(1, "", "", 1, "", "", "", "", 0, {});
                  addBot(1, "Toad", "medic", 1, "", "", "regen", "rapid", 6, {});
                  addBot(1, "Bull", "tank", 1, "", "", "will", "vest", 6, {});
                  addBot(1, "Riggs", "soldier", 1, "", "", "resist", "gas", 6, {});
                  addBot(2, "Globex", "medic", 5, "", "", "charisma", "rapid", 5, {});
                  addBot(2, "Globex", "tank", 5, "", "", "charisma", "vest", 5, {});
                  addBot(2, "Globex", "soldier", 5, "", "", "charisma", "mine", 5, {});
                  addBot(2, "Globex", "sniper", 5, "", "", "charisma", "mine", 7, {"noSpawn": true});
                  addBot(2, "Globex", "tank", 5, "", "", "charisma", "mine", 8, {"noSpawn": true});
                  break;

               case 11:
                  setCutscene(null, null, null, null);
                  setLvl("tdm", 20, "train2", 6, M_Slow, "Plan B", "Globex is planning on launching a nuke to stop the infection from spreading. Stop them at all costs.", "", {});
                  setPlr(1, "", "", 1, "", "", "", "", 0, {});
                  addBot(1, "Toad", "medic", 1, "", "", "regen", "rapid", 6, {});
                  addBot(1, "Bull", "tank", 1, "", "", "will", "vest", 6, {});
                  addBot(1, "Riggs", "soldier", 1, "", "", "resist", "gas", 6, {});
                  addBot(1, "Shadow", "sniper", 1, "", "", "vital", "radar", 6, {});
                  addBot(2, "Globex", "tank", 5, "", "", "none", "rapid", 6, {});
                  addBot(2, "Globex", "tank", 5, "", "", "none", "vest", 6, {});
                  addBot(2, "Globex", "tank", 5, "", "", "none", "chopper", 6, {});
                  addBot(2, "Globex", "tank", 5, "", "", "none", "airstrike", 6, {});
                  break;

               case 12:
                  setCutscene(null, null, null, [23, 24]);
                  setLvl("dom", 100, "train", 7, M_Train, "On Rails", "The train is in motion, we can't stop it. We need more time to distribute the cure. Disable that nuke!", "", {});
                  setPlr(1, "", "", 1, "", "", "", "", 0, {});
                  addBot(1, "Toad", "medic", 1, "", "", "regen", "rapid", 7, {});
                  addBot(1, "Bull", "tank", 1, "", "", "will", "vest", 7, {});
                  addBot(1, "Riggs", "soldier", 1, "", "", "resist", "gas", 7, {});
                  addBot(1, "Shadow", "sniper", 1, "", "", "vital", "radar", 7, {});
                  addBot(2, "Globex", "medic", 5, "", "", "none", "rapid", 7, {});
                  addBot(2, "Globex", "tank", 5, "", "", "none", "vest", 7, {});
                  addBot(2, "Globex", "soldier", 5, "", "", "none", "chopper", 7, {});
                  addBot(2, "Globex", "sniper", 5, "", "", "none", "airstrike", 7, {});
                  break;

               case 13:
                  setCutscene(M_Plane, [25], null, [26]);
                  setLvl("tdm", 15, "dropship", 7, null, "Boarding Action", "Intercept the nuke before it reaches it's target! But beware, you're not alone in the sky...", "", {"expmod": 0.4});
                  setPlr(1, "", "", 1, "", "", "", "", 0, {"teamSpawn": true});
                  addBot(2, "Paratrooper", "soldier", 5, "", "", "", "none", 6, {
                     "noSpawn": true,
                     "teamSpawn": true,
                     "parachute": true,
                     "constAnim": "parachute2"
                  });
                  addBot(2, "Paratrooper", "tank", 5, "", "", "", "none", 6, {
                     "noSpawn": true,
                     "teamSpawn": true,
                     "parachute": true,
                     "constAnim": "parachute2"
                  });
                  addBot(2, "Paratrooper", "medic", 5, "", "", "", "none", 6, {
                     "noSpawn": true,
                     "teamSpawn": true,
                     "parachute": true,
                     "constAnim": "parachute2"
                  });
                  addBot(2, "Paratrooper", "sniper", 5, "", "", "", "none", 6, {
                     "noSpawn": true,
                     "teamSpawn": true,
                     "parachute": true,
                     "constAnim": "parachute2"
                  });
                  break;

               case 14:
                  setCutscene(null, null, null, null);
                  setLvl("dom", 100, "missile", 8, M_Rocket, "One Final Effort", "Replace the warhead of the nuke with the cure before it explodes.", "", {});
                  setPlr(1, "", "", 1, "", "", "", "", 0, {
                     "teamSpawn": true,
                     "parachute": true,
                     "constAnim": "parachute1"
                  });
                  addBot(2, "Globex", "soldier", 5, "", "", "", "none", 4, {
                     "teamSpawn": true,
                     "parachute": true,
                     "constAnim": "parachute2"
                  });
                  addBot(2, "Globex", "tank", 5, "", "", "", "none", 5, {
                     "teamSpawn": true,
                     "parachute": true,
                     "constAnim": "parachute2"
                  });
                  addBot(2, "Globex", "medic", 5, "", "", "", "none", 5, {
                     "teamSpawn": true,
                     "parachute": true,
                     "constAnim": "parachute2"
                  });
                  addBot(2, "Globex", "sniper", 5, "", "", "", "none", 4, {
                     "teamSpawn": true,
                     "parachute": true,
                     "constAnim": "parachute2"
                  });
                  break;

               case 15:
                  setCutscene(M_Slow, [27, 43], null, [28, 29, 30, 31, 32, 36, 37, 38, 39, 44]);
                  setLvl("tdm", 15, "missile2", 8, M_Boss, "The Final Showdown", "The leader of Globex has boarded the nuke in an attempt to stop you. Defeat him!", "", {});
                  setPlr(1, "", "", 1, "", "", "", "", 0, {});
                  addBot(2, "Globex Leader", "soldier", 7, "Mini Gun", "Socom", "blur", "none", 7, {
                     "hp": 240,
                     "forcePistol": true
                  });
                  break;
            }
         }
         else if(MatchSettings.caType == 1)
         {
            setCutscene(null, null, null, null);
            switch(MatchSettings.caStage)
            {
               case 1:
                  setLvl("tdm", 15, "cave", 8, M_Rocket, "Double Agent", "Every 10 seconds, both teams are completely randomized!", "", {"randomTeam": 300});
                  setPlr(1, "", "", 2, "", "", "", "", 0, {});
                  addBot(1, "", "", 2, "", "", "", "", 7, {});
                  addBot(1, "", "", 2, "", "", "", "", 7, {});
                  addBot(1, "", "", 2, "", "", "", "", 7, {});
                  addBot(2, "", "", 3, "", "", "", "", 7, {});
                  addBot(2, "", "", 3, "", "", "", "", 7, {});
                  addBot(2, "", "", 3, "", "", "", "", 7, {});
                  addBot(2, "", "", 3, "", "", "", "", 7, {});
                  break;

               case 2:
                  setLvl("dm", 30, "plane", 8, M_Plane, "Kevlar", "Each kill grants you a brand new Kevlar vest, but beware, the enemies get this bonus too!", "Killstreaks Disabled", {"kevlarKill": true});
                  setPlr(0, "", "", 0, "", "", "", "none", 0, {});
                  addBot(0, "", "", 0, "", "", "", "none", 7, {});
                  addBot(0, "", "", 0, "", "", "", "none", 7, {});
                  addBot(0, "", "", 0, "", "", "", "none", 7, {});
                  addBot(0, "", "", 0, "", "", "", "none", 7, {});
                  addBot(0, "", "", 0, "", "", "", "none", 7, {});
                  addBot(0, "", "", 0, "", "", "", "none", 7, {});
                  break;

               case 3:
                  setLvl("tdm", 25, "tut", 9, M_Slow, "Man with the Golden Gun", "Fight an elite group of assassins with an experimental weapon.", "Weapon: Golden Gun", {"expmod": 0.2});
                  setPlr(1, "", "", 0, "Golden Gun", "none", "", "", 0, {});
                  addBot(2, "Assassin", "soldier", 5, "M4", "", "vital", "", 9, {});
                  addBot(2, "Assassin", "soldier", 5, "M4", "", "vital", "", 9, {});
                  addBot(2, "Assassin", "soldier", 5, "M4", "", "vital", "", 9, {});
                  addBot(2, "Assassin", "soldier", 5, "M4", "", "vital", "", 9, {});
                  break;

               case 4:
                  setLvl("dm", 20, "train", 9, M_Train, "Rocket Race", "Explosives only on a speeding train.", "Skills Disabled", {"expmod": 0.8});
                  setPlr(0, "", "", 0, "RPG", "Thumper", "none", "", 0, {});
                  addBot(0, "", "", 0, "RPG", "Thumper", "none", "", 8, {});
                  addBot(0, "", "", 0, "RPG", "Thumper", "none", "", 8, {});
                  addBot(0, "", "", 0, "RPG", "Thumper", "none", "", 8, {});
                  addBot(0, "", "", 0, "RPG", "Thumper", "none", "", 8, {});
                  break;

               case 5:
                  setLvl("dm", 15, "foundry", 10, M_Rocket, "Prepared", "Grenade launchers and highly reflective shields. What more could you want?", "Weapons: Custom, Skills Disabled", {"expmod": 0.8});
                  setPlr(0, "", "", 0, "Siegius", "Lawnchair", "none", "", 0, {"expmod": 0.8});
                  addBot(0, "", "", 0, "Siegius", "Lawnchair", "none", "", 8, {});
                  addBot(0, "", "", 0, "Siegius", "Lawnchair", "none", "", 8, {});
                  addBot(0, "", "", 0, "Siegius", "Lawnchair", "none", "", 8, {});
                  addBot(0, "", "", 0, "Siegius", "Lawnchair", "none", "", 8, {});
                  break;

               case 6:
                  setLvl("tdm", 25, "swamp", 10, M_Theme, "Norris, Chuck", "As an unstoppable Super Soldier, you prefer to make fights more even by using only a butter knife.\nYou have only 1 life.", "Character: Super Soldier", {"expmod": 0.2});
                  setPlr(1, "", "soldier", 4, "Butter Knife", "none", "adren", "none", 0, {"hp": 700});
                  addBot(2, "", "", 3, "", "", "", "none", 10, {"kills": 4});
                  addBot(2, "", "", 3, "", "", "", "none", 10, {"kills": 4});
                  addBot(2, "", "", 3, "", "", "", "none", 10, {"kills": 4});
                  addBot(2, "", "", 3, "", "", "", "none", 10, {"kills": 4});
                  addBot(2, "", "", 3, "", "", "", "none", 10, {"kills": 4});
                  addBot(2, "", "", 3, "", "", "", "none", 10, {"kills": 4});
                  break;

               case 7:
                  setLvl("tdm", 20, "dropship", 11, M_Plane, "Golf Season", "Angry golfers are falling from the sky, kill them before they get too close!", "", {"expmod": 0.2});
                  setPlr(1, "", "", 0, "", "", "", "", 0, {"teamSpawn": true});
                  addBot(2, "Angry Golfer", "soldier", 6, "Nine Iron", "", "", "none", 10, {
                     "teamSpawn": true,
                     "parachute": true,
                     "constAnim": "parachute1",
                     "kills": 2
                  });
                  addBot(2, "Angry Golfer", "tank", 6, "Nine Iron", "", "", "none", 10, {
                     "teamSpawn": true,
                     "parachute": true,
                     "constAnim": "parachute1",
                     "kills": 2
                  });
                  addBot(2, "Angry Golfer", "medic", 6, "Nine Iron", "", "", "none", 10, {
                     "teamSpawn": true,
                     "parachute": true,
                     "constAnim": "parachute1",
                     "kills": 2
                  });
                  addBot(2, "Angry Golfer", "sniper", 6, "Nine Iron", "", "", "none", 10, {
                     "teamSpawn": true,
                     "parachute": true,
                     "constAnim": "parachute1",
                     "kills": 2
                  });
                  addBot(2, "Angry Golfer", "soldier", 6, "Nine Iron", "", "", "none", 10, {
                     "teamSpawn": true,
                     "parachute": true,
                     "constAnim": "parachute1",
                     "kills": 2
                  });
                  addBot(2, "Angry Golfer", "tank", 6, "Nine Iron", "", "", "none", 10, {
                     "teamSpawn": true,
                     "parachute": true,
                     "constAnim": "parachute1",
                     "kills": 2
                  });
                  addBot(2, "Angry Golfer", "medic", 6, "Nine Iron", "", "", "none", 10, {
                     "teamSpawn": true,
                     "parachute": true,
                     "constAnim": "parachute1",
                     "kills": 2
                  });
                  addBot(2, "Angry Golfer", "sniper", 6, "Nine Iron", "", "", "none", 10, {
                     "teamSpawn": true,
                     "parachute": true,
                     "constAnim": "parachute1",
                     "kills": 2
                  });
                  break;

               case 8:
                  setLvl("tdm", 25, "plane2", 11, M_Boss, "Ninja Assault", "Ninja's have boarded your plane, eliminate them!", "", {"expmod": 0.8});
                  setPlr(1, "", "", 0, "", "", "", "radar", 0, {});
                  addBot(2, "Ninja", "sniper", 5, "Katana", "Knife", "shadow2", "none", 10, {});
                  addBot(2, "Ninja", "sniper", 5, "Katana", "Knife", "shadow2", "none", 10, {});
                  addBot(2, "Ninja", "sniper", 5, "Katana", "Knife", "shadow2", "none", 10, {});
                  addBot(2, "Ninja", "sniper", 5, "Katana", "Knife", "shadow2", "none", 10, {});
                  addBot(2, "Ninja", "sniper", 5, "Katana", "Knife", "shadow2", "none", 10, {});
                  addBot(2, "Ninja", "sniper", 5, "Katana", "Knife", "shadow2", "none", 10, {});
                  break;

               case 9:
                  setLvl("jug", 20, "cave2", 12, M_Train, "Poison", "A deadly poison is spreading that only infects Juggernauts.", "", {"jugDrain": true});
                  setPlr(0, "", "", 0, "", "", "", "", 0, {});
                  addBot(0, "", "", 0, "", "", "", "", 8, {});
                  addBot(0, "", "", 0, "", "", "", "", 8, {});
                  addBot(0, "", "", 0, "", "", "", "", 8, {});
                  addBot(0, "", "", 0, "", "", "", "", 8, {});
                  addBot(0, "", "", 0, "", "", "", "", 8, {});
                  addBot(0, "", "", 0, "", "", "", "", 8, {});
                  break;

               case 10:
                  setLvl("tdm", 12, "train", 12, M_Boss, "Big Brother", "There's no weapons, but everyone has permanent air support, protect your ally!", "Custom: No weapon/skill/killstreak", {"expmod": 0.6});
                  setPlr(1, "", "", 0, "none", "none", "none", "chopper", 0, {"permaStreak": true});
                  addBot(1, "", "", 0, "none", "none", "none", "chopper", 15, {"permaStreak": true});
                  addBot(2, "", "", 0, "none", "none", "none", "chopper", 15, {
                     "permaStreak": true,
                     "kills": 3
                  });
                  addBot(2, "", "", 0, "none", "none", "none", "chopper", 15, {
                     "permaStreak": true,
                     "kills": 3
                  });
                  break;

               case 11:
                  setLvl("ctf", 7, "tut", 13, M_Slow, "Self Experiments", "Scientists have been experimenting on themselves with strange chemicals. We need their intel!", "", {});
                  setPlr(1, "", "", 4, "", "", "", "", 0, {});
                  addBot(1, "", "", 4, "", "", "", "", 9, {});
                  addBot(1, "", "", 4, "", "", "", "", 9, {});
                  addBot(2, "Scientist", "medic", 7, "", "", "", "none", 8, {"permaRapid": true});
                  addBot(2, "Scientist", "medic", 7, "", "", "", "none", 8, {"permaRapid": true});
                  addBot(2, "Scientist", "medic", 7, "", "", "", "none", 8, {"permaRapid": true});
                  break;

               case 12:
                  setLvl("tdm", 20, "swamp", 13, M_Slow, "Knife to a Gunfight", "Enemies have been spotted in the jungle with knives. Take them out from a distance but beware, they're heavily armored.", "Soldier: Assassin", {"expmod": 0.8});
                  setPlr(1, "", "sniper", 1, "", "", "", "", 0, {});
                  addBot(1, "", "sniper", 1, "", "", "", "", 10, {});
                  addBot(1, "", "sniper", 1, "", "", "", "", 10, {});
                  addBot(2, "", "tank", 4, "Katana", "none", "", "", 10, {"hp": 400});
                  addBot(2, "", "tank", 4, "Machete", "none", "", "", 10, {"hp": 400});
                  addBot(2, "", "tank", 4, "Knife", "none", "", "", 10, {"hp": 400});
                  break;

               case 13:
                  setLvl("tdm", 15, "swamp2", 14, M_Slow, "Hide and Seek", "Stay in the shadows and pick your fights wisely.", "Skill: Improved Shadowblend", {"expmod": 0.8});
                  setPlr(1, "", "", 5, "", "", "shadow2", "", 0, {});
                  addBot(2, "", "", 1, "", "", "", "none", 15, {"kills": 2});
                  addBot(2, "", "", 1, "", "", "", "none", 15, {"kills": 2});
                  addBot(2, "", "", 1, "", "", "", "none", 15, {"kills": 2});
                  addBot(2, "", "", 1, "", "", "", "none", 15, {"kills": 2});
                  addBot(2, "", "", 1, "", "", "", "none", 15, {"kills": 2});
                  addBot(2, "", "", 1, "", "", "", "none", 15, {"kills": 2});
                  break;

               case 14:
                  setLvl("dm", 20, "swamp", 14, M_Rocket, "Vampire", "The hot sun damages all vampires. Kill enemies to regain some health.", "", {"vampire": true});
                  setPlr(0, "", "", 0, "", "", "", "", 0, {});
                  addBot(0, "", "", 0, "", "", "", "", 9, {});
                  addBot(0, "", "", 0, "", "", "", "", 9, {});
                  addBot(0, "", "", 0, "", "", "", "", 9, {});
                  addBot(0, "", "", 0, "", "", "", "", 9, {});
                  addBot(0, "", "", 0, "", "", "", "", 9, {});
                  addBot(0, "", "", 0, "", "", "", "", 9, {});
                  break;

               case 15:
                  setLvl("tdm", 15, "tut", 15, M_Rocket, "Meet Your Makers", "Fight those who created you.", "", {"expmod": 1.2});
                  setPlr(1, "", "", 0, "", "", "", "", 0, {});
                  addBot(2, "Justin", "soldier", 8, "Mini Gun", "Machete", "blur", "rapid", 11, {"level": 60});
                  addBot(2, "Mike", "tank", 8, "Siegius", "SPAS 12", "will", "vest", 8, {"level": 60});
                  break;
            }
         }

         onCampaignMatchConfigured(uint(MatchSettings.caType), uint(MatchSettings.caStage));
      }

      private static function getUnitSafe(pGame:Game, pIndex:uint) : *
      {
         if(!pGame || !pGame.units || pIndex >= pGame.units.length)
         {
            return null;
         }
         return pGame.units[pIndex];
      }

      private static function getScore1Safe(pGame:Game) : Number
      {
         if(!pGame || !pGame.matchSettings || pGame.matchSettings.team1score == null)
         {
            return 0;
         }
         return Number(pGame.matchSettings.team1score);
      }

      private static function playMusicSafe(pSong:*) : void
      {
         if(pSong != null && SH && SH.playMusic != null)
         {
            SH.playMusic(pSong);
         }
      }

      private static function playSoundSafe(pSound:*) : void
      {
         if(pSound != null && SH && SH.playSound != null)
         {
            SH.playSound(pSound);
         }
      }

      private static function setUnitMsgSafe(pHud:*, pUnit:*, pText:String, pDuration:Number, pShow:Boolean, pVoice:*) : void
      {
         if(pHud && pHud.setMsg != null && pUnit)
         {
            pHud.setMsg(pUnit, pText, pDuration, pShow, pVoice);
         }
      }

      private static function setCharMsgSafe(pHud:*, pClassName:String, pSkin:uint, pName:String, pText:String, pDuration:Number, pShow:Boolean, pVoice:*) : void
      {
         if(pHud && pHud.setCharMsg != null)
         {
            pHud.setCharMsg(pClassName, pSkin, pName, pText, pDuration, pShow, pVoice);
         }
      }

      private static function setHudFrameSafe(pHud:*, pFrame:*) : void
      {
         if(pHud && pHud.gotoAndStop != null)
         {
            pHud.gotoAndStop(pFrame);
         }
      }

      private static function spawnUnitSafe(pUnit:*, pX:* = null, pY:* = null, pNode:* = null) : void
      {
         if(!pUnit || pUnit.spawn == null)
         {
            return;
         }
         if(pX != null)
         {
            pUnit.spawn(pX, pY, pNode);
         }
         else
         {
            pUnit.spawn();
         }
      }

      public static function runScripts(param1:Game) : void
      {
         if(!param1 || !MatchSettings)
         {
            return;
         }

         var _loc1_hud:* = param1.hud;
         var _loc2_plr:* = param1.player;
         var _loc3_score1:Number = getScore1Safe(param1);

         if(MatchSettings.caType == 0)
         {
            switch(MatchSettings.caStage)
            {
               case 1:
                  if(sn == 1)
                  {
                     if(fc == 0 && _loc2_plr && _loc2_plr.gun && _loc2_plr.gun.setGuns != null)
                     {
                        _loc2_plr.gun.setGuns("none", "none");
                     }
                     if(fc == 20)
                     {
                        setUnitMsgSafe(_loc1_hud, _loc2_plr, "They're here! I have to escape!", 4, true, V_Ca1_1);
                     }
                     if(fc == 90)
                     {
                        setHudFrameSafe(_loc1_hud, "tutmove");
                     }
                  }
                  if(sn == 14)
                  {
                     var _loc4_u4:* = getUnitSafe(param1, 4);
                     if(fc == 150)
                     {
                        setUnitMsgSafe(_loc1_hud, _loc2_plr, "Oh dear...", 3, true, V_Ca1_11);
                     }
                     if(fc == 360)
                     {
                        spawnUnitSafe(_loc4_u4, 770, 870, "z");
                        setUnitMsgSafe(_loc1_hud, _loc4_u4, "Sorry I'm late.", 4, true, V_Ca1_12);
                        playMusicSafe(M_Theme);
                     }
                     if(fc == 450)
                     {
                        setUnitMsgSafe(_loc1_hud, _loc2_plr, "What? I don't know who you are, but help me!", 5, true, V_Ca1_13);
                     }
                     if(fc == 600)
                     {
                        setUnitMsgSafe(_loc1_hud, _loc4_u4, "Don't worry I've got you.", 4, true, V_Ca1_14);
                     }
                     if(_loc3_score1 >= 6)
                     {
                        setUnitMsgSafe(_loc1_hud, _loc4_u4, "Hehehah, take some of this!", 5, true, V_Ca1_15);
                        ++sn;
                     }
                  }
                  else if(_loc3_score1 >= 9 && sn == 15)
                  {
                     setUnitMsgSafe(_loc1_hud, _loc2_plr, "I'm very sorry for killing you!", 4, true, V_Ca1_16);
                     ++sn;
                  }
                  else if(_loc3_score1 >= 12 && sn == 16)
                  {
                     setUnitMsgSafe(_loc1_hud, getUnitSafe(param1, 1), "Their firepower is too strong... Aeuughh!", 5, true, V_Ca1_17);
                     ++sn;
                  }
                  else if(_loc3_score1 >= 14 && sn == 17)
                  {
                     setUnitMsgSafe(_loc1_hud, getUnitSafe(param1, 4), "These guys are smalltime!", 5, true, V_Ca1_18);
                     ++sn;
                  }
                  break;

               case 2:
                  if(fc == 150)
                  {
                     setUnitMsgSafe(_loc1_hud, _loc2_plr, "This should be a quick mission. Eliminate the Rebels and move out.", 6, true, V_Ca2_1);
                  }
                  if(fc == 300)
                  {
                     setUnitMsgSafe(_loc1_hud, getUnitSafe(param1, 3), "Roger that.", 4, true, V_Ca2_2);
                  }
                  if(fc == 1050)
                  {
                     setUnitMsgSafe(_loc1_hud, getUnitSafe(param1, 2), "Ah, I'm hit!", 4, true, V_Ca2_3);
                  }
                  if(fc == 1170)
                  {
                     setUnitMsgSafe(_loc1_hud, _loc2_plr, "Oh it's just a flesh wound, you'll live!", 5, true, V_Ca2_4);
                  }
                  if(fc == 1320)
                  {
                     setUnitMsgSafe(_loc1_hud, getUnitSafe(param1, 2), "Yes sir!", 4, true, V_Ca2_5);
                  }
                  break;

               case 3:
                  if(fc == 30)
                  {
                     playSoundSafe(S_Jet);
                  }
                  if(fc == 90)
                  {
                     setUnitMsgSafe(_loc1_hud, _loc2_plr, "Jenkins, what's going on here?", 4, true, V_Ca3_1);
                  }
                  if(fc == 210)
                  {
                     setUnitMsgSafe(_loc1_hud, getUnitSafe(param1, 1), "They just attacked out of nowhere... I have no idea sir! ", 6, true, V_Ca3_2);
                  }
                  if(fc == 360)
                  {
                     setUnitMsgSafe(_loc1_hud, _loc2_plr, "Well we have 30,000 feet to find out!", 6, true, V_Ca3_3);
                  }
                  break;

               case 4:
                  var _loc13_u1:* = getUnitSafe(param1, 1);
                  if(fc == 150)
                  {
                     setUnitMsgSafe(_loc1_hud, _loc13_u1, "Sir, thank god you're here! Something's wrong with these soldiers...", 6, true, V_Ca4_1);
                  }
                  if(fc == 330)
                  {
                     setUnitMsgSafe(_loc1_hud, _loc2_plr, "What do you me-- Whoa, hey, watch your fire!", 4, true, V_Ca4_2);
                  }
                  if(fc == 720)
                  {
                     setUnitMsgSafe(_loc1_hud, _loc13_u1, "Sir, I don't feel so...auugh!", 6, true, V_Ca4_3);
                  }
                  if(fc == 750 && _loc13_u1)
                  {
                     if(_loc13_u1.changeTeam != null)
                     {
                        _loc13_u1.changeTeam(0);
                     }
                     if(_loc13_u1.changeSkin != null)
                     {
                        _loc13_u1.changeSkin(2);
                     }
                  }
                  if(fc == 900)
                  {
                     setUnitMsgSafe(_loc1_hud, _loc2_plr, "Jenkins! Friendly Fire!", 4, true, V_Ca4_4);
                  }
                  if(fc == 1020)
                  {
                     setUnitMsgSafe(_loc1_hud, _loc13_u1, "YAAGHH--AARRAAAUGH!", 4, true, V_Ca4_5);
                  }
                  if(fc == 1200)
                  {
                     setUnitMsgSafe(_loc1_hud, _loc2_plr, "What the hell is this place...", 4, true, V_Ca4_6);
                  }
                  break;

               case 5:
                  if(sn == 1 && fc == 60)
                  {
                     setCharMsgSafe(_loc1_hud, "sniper", 7, "Shadow", "Sir, whatever was out there must have come from this place. Goodluck.", 6, true, V_Ca5_1);
                  }
                  if(sn == 3)
                  {
                     var _loc14_u4:* = getUnitSafe(param1, 4);
                     if(fc == 150)
                     {
                        setUnitMsgSafe(_loc1_hud, _loc14_u4, "What? I don't know who you are, but help me!", 5, true, V_Ca1_13);
                     }
                     if(fc == 300)
                     {
                        setUnitMsgSafe(_loc1_hud, _loc2_plr, "Don't worry I've got you.", 4, true, V_Ca1_14);
                     }
                     if(_loc3_score1 >= 6)
                     {
                        setUnitMsgSafe(_loc1_hud, _loc2_plr, "Hehehah, take some of this!", 5, true, V_Ca1_15);
                        ++sn;
                     }
                  }
                  else if(_loc3_score1 >= 9 && sn == 4)
                  {
                     setUnitMsgSafe(_loc1_hud, getUnitSafe(param1, 4), "I'm very sorry for killing you!", 4, true, V_Ca1_16);
                     ++sn;
                  }
                  else if(_loc3_score1 >= 12 && sn == 5)
                  {
                     setUnitMsgSafe(_loc1_hud, getUnitSafe(param1, 1), "Their firepower is too strong... Aeuughh!", 5, true, V_Ca1_17);
                     ++sn;
                  }
                  else if(_loc3_score1 >= 14 && sn == 6)
                  {
                     setUnitMsgSafe(_loc1_hud, _loc2_plr, "These guys are smalltime!", 5, true, V_Ca1_18);
                     ++sn;
                  }
                  break;

               case 6:
                  if(sn == 1)
                  {
                     if(fc == 90)
                     {
                        setUnitMsgSafe(_loc1_hud, _loc2_plr, "Alright men, let's spread out and find all those plants.", 6, true, V_Ca6_1);
                     }
                     if(fc == 270)
                     {
                        setUnitMsgSafe(_loc1_hud, getUnitSafe(param1, 3), "Sir! I think I heard something.", 4, true, V_Ca6_2);
                     }
                     if(fc == 420)
                     {
                        setUnitMsgSafe(_loc1_hud, _loc2_plr, "Stay alert, remember our priority is those plants.", 6, true, V_Ca6_3);
                     }
                     if(_loc3_score1 >= 25)
                     {
                        playMusicSafe(M_Train);
                        setUnitMsgSafe(_loc1_hud, getUnitSafe(param1, 1), "AMBUSH!", 5, true, V_Ca6_4);
                        var _loc19_idx:uint = 5;
                        while(_loc19_idx <= 8)
                        {
                           spawnUnitSafe(getUnitSafe(param1, _loc19_idx));
                           _loc19_idx++;
                        }
                        ++sn;
                     }
                  }
                  if(_loc3_score1 >= 75 && sn == 3)
                  {
                     ++sn;
                     fc = 0;
                  }
                  if(sn == 4)
                  {
                     if(fc == 90)
                     {
                        setUnitMsgSafe(_loc1_hud, getUnitSafe(param1, 2), "Sir we're almost done for the sample!", 6, true, V_Ca6_5);
                     }
                     if(fc == 270)
                     {
                        setUnitMsgSafe(_loc1_hud, _loc2_plr, "Right, clear the area and I'll call for evac.", 6, true, V_Ca6_6);
                     }
                  }
                  break;

               case 7:
                  if(sn == 1)
                  {
                     if(fc == 90)
                     {
                        setUnitMsgSafe(_loc1_hud, _loc2_plr, "It's time to find out who these guys are. Gather as much intel as you can!", 6, true, V_Ca7_1);
                     }
                     if(fc == 360)
                     {
                        setUnitMsgSafe(_loc1_hud, getUnitSafe(param1, 5), "They're out for our intel, stop them!", 5, true, V_Ca7_2);
                     }
                     if(_loc3_score1 >= 1)
                     {
                        ++sn;
                        fc = 0;
                     }
                  }
                  if(sn == 2)
                  {
                     if(fc == 90)
                     {
                        setUnitMsgSafe(_loc1_hud, getUnitSafe(param1, 1), "I've analyzed some of the intel. They're an organization called \"Globex\".", 6, true, V_Ca7_3);
                     }
                     if(fc == 270)
                     {
                        setUnitMsgSafe(_loc1_hud, getUnitSafe(param1, 2), "Globex? I don't like the sound of that. It sounds...global.", 6, true, V_Ca7_4);
                     }
                  }
                  break;

               case 8:
                  if(fc == 90)
                  {
                     setUnitMsgSafe(_loc1_hud, _loc2_plr, "We have to stop Globex from destroying the research facility. We need that cure!", 7, true, V_Ca8_1);
                  }
                  if(fc == 360)
                  {
                     setUnitMsgSafe(_loc1_hud, getUnitSafe(param1, 5), "The facility needs to be destroyed, continue the assault!", 6, true, V_Ca8_2);
                  }
                  break;

               case 9:
                  if(sn == 2)
                  {
                     if(fc == 150)
                     {
                        setUnitMsgSafe(_loc1_hud, _loc2_plr, "Ok men, we need to secure that research before it's destroyed!", 6, true, V_Ca9_1);
                     }
                     if(fc == 330)
                     {
                        setUnitMsgSafe(_loc1_hud, getUnitSafe(param1, 1), "Roger that.", 4, true, V_Ca9_2);
                     }
                     if(_loc3_score1 >= 25)
                     {
                        ++sn;
                        fc = 0;
                     }
                  }
                  if(sn == 3)
                  {
                     if(fc == 90)
                     {
                        setUnitMsgSafe(_loc1_hud, getUnitSafe(param1, 1), "What are these things? Zombies?!", 6, true, V_Ca9_3);
                     }
                     if(fc == 270)
                     {
                        setUnitMsgSafe(_loc1_hud, _loc2_plr, "Keep your head straight! Whatever they are, they're dangerous.", 6, true, V_Ca9_4);
                     }
                     if(_loc3_score1 >= 50)
                     {
                        ++sn;
                        fc = 0;
                     }
                  }
                  if(sn == 4)
                  {
                     if(fc == 90)
                     {
                        setUnitMsgSafe(_loc1_hud, getUnitSafe(param1, 3), "Brraaagh!", 4, true, V_Ca9_5);
                     }
                     if(fc == 270)
                     {
                        setUnitMsgSafe(_loc1_hud, getUnitSafe(param1, 1), "What, did he just say BRAINS??", 6, true, V_Ca9_6);
                     }
                     if(_loc3_score1 >= 75)
                     {
                        setUnitMsgSafe(_loc1_hud, _loc2_plr, "We've almost secured all of the research. That cure is ours!", 5, true, V_Ca9_7);
                        ++sn;
                     }
                  }
                  break;

               case 10:
                  if(fc == 90)
                  {
                     setUnitMsgSafe(_loc1_hud, _loc2_plr, "All that's left is the intel on that main terminal.", 6, true, V_Ca10_1);
                  }
                  if(fc == 210)
                  {
                     setUnitMsgSafe(_loc1_hud, _loc2_plr, "But we'll need to eliminate them all to get to it.", 6, true, V_Ca10_2);
                  }
                  if(fc == 390)
                  {
                     setUnitMsgSafe(_loc1_hud, getUnitSafe(param1, 1), "Yes sir!", 4, true, V_Ca10_3);
                  }
                  if(_loc3_score1 >= 14 && sn == 1)
                  {
                     setUnitMsgSafe(_loc1_hud, getUnitSafe(param1, 5), "Requesting backup! Use your landmines!", 6, true, V_Ca10_4);
                     spawnUnitSafe(getUnitSafe(param1, 7));
                     ++sn;
                  }
                  if(_loc3_score1 >= 22 && sn == 2)
                  {
                     setUnitMsgSafe(_loc1_hud, getUnitSafe(param1, 5), "More backup! We need all forces, now!", 6, true, V_Ca10_5);
                     spawnUnitSafe(getUnitSafe(param1, 8));
                     ++sn;
                  }
                  break;

               case 11:
                  if(fc == 90)
                  {
                     setUnitMsgSafe(_loc1_hud, _loc2_plr, "We have to stop that missile, take out all the guards!", 6, true, V_Ca11_1);
                  }
                  break;

               case 12:
                  if(sn == 1)
                  {
                     if(fc == 90)
                     {
                        setUnitMsgSafe(_loc1_hud, _loc2_plr, "We've got to stop this train!", 5, true, V_Ca12_1);
                     }
                     if(fc == 270)
                     {
                        setUnitMsgSafe(_loc1_hud, getUnitSafe(param1, 1), "Maybe if we can find some sort of access panel...", 6, true, V_Ca12_2);
                     }
                     if(_loc3_score1 >= 50)
                     {
                        ++sn;
                        fc = 0;
                     }
                  }
                  if(sn == 2)
                  {
                     if(fc == 90)
                     {
                        setUnitMsgSafe(_loc1_hud, getUnitSafe(param1, 3), "They've blown the brakes, we can't stop the train!", 6, true, V_Ca12_3);
                     }
                     if(fc == 270)
                     {
                        setUnitMsgSafe(_loc1_hud, _loc2_plr, "Keep looking! There's got to be a way to stop this launch!", 6, true, V_Ca12_4);
                     }
                  }
                  break;

               case 13:
                  if(fc == 90)
                  {
                     setCharMsgSafe(_loc1_hud, "sniper", 7, "Shadow", "Sir I'm spotting multiple enemy MiG's on the radar.", 4, true, V_Ca13_1);
                  }
                  if(fc == 210)
                  {
                     playSoundSafe(S_Jet);
                  }
                  if(fc == 270)
                  {
                     spawnUnitSafe(getUnitSafe(param1, 1));
                     spawnUnitSafe(getUnitSafe(param1, 2));
                     setUnitMsgSafe(_loc1_hud, _loc2_plr, "Ahehehehe, like fish in a barrel!", 6, true, V_Ca13_2);
                  }
                  if(fc == 510)
                  {
                     spawnUnitSafe(getUnitSafe(param1, 3));
                     spawnUnitSafe(getUnitSafe(param1, 4));
                  }
                  if(_loc3_score1 >= 13 && sn == 1)
                  {
                     setCharMsgSafe(_loc1_hud, "sniper", 7, "Shadow", "We're approaching the missile, you'll have to jump!", 6, true, V_Ca13_3);
                     ++sn;
                  }
                  break;

               case 14:
                  if(sn == 1)
                  {
                     if(fc == 90)
                     {
                        setHudFrameSafe(_loc1_hud, "tutparachute");
                     }
                     if(fc == 180)
                     {
                        setUnitMsgSafe(_loc1_hud, _loc2_plr, "So I have to replace the warhead with the cure...", 6, true, V_Ca14_1);
                     }
                     if(fc == 360)
                     {
                        setCharMsgSafe(_loc1_hud, "sniper", 7, "Shadow", "I hope you know what you're doing.", 4, true, V_Ca14_2);
                        setHudFrameSafe(_loc1_hud, "idle");
                     }
                     if(_loc3_score1 >= 40)
                     {
                        ++sn;
                        fc = 0;
                     }
                  }
                  if(sn == 2)
                  {
                     if(fc == 90)
                     {
                        setCharMsgSafe(_loc1_hud, "sniper", 7, "Shadow", "Be careful not to alter the guidance system.", 6, true, V_Ca14_3);
                     }
                     if(fc == 270)
                     {
                        setUnitMsgSafe(_loc1_hud, _loc2_plr, "Damn it, this isn't brain surgery, it's rocket science!", 6, true, V_Ca14_4);
                     }
                     if(_loc3_score1 >= 70)
                     {
                        ++sn;
                        fc = 0;
                     }
                  }
                  if(sn == 3)
                  {
                     if(fc == 90)
                     {
                        setUnitMsgSafe(_loc1_hud, _loc2_plr, "So do I cut the red wire or the blue wire?", 6, true, V_Ca14_5);
                     }
                     if(fc == 270)
                     {
                        setCharMsgSafe(_loc1_hud, "sniper", 7, "Shadow", "The uh... the green one!", 6, true, V_Ca14_6);
                     }
                  }
                  break;

               case 15:
                  var _loc41_boss:* = getUnitSafe(param1, 1);
                  if(sn == 1)
                  {
                     if(fc == 90)
                     {
                        setUnitMsgSafe(_loc1_hud, _loc41_boss, "This nuke is going to wipe that toxin off the face of the earth!", 5, true, V_Ca15_1);
                     }
                     if(fc == 270)
                     {
                        setUnitMsgSafe(_loc1_hud, _loc2_plr, "You're insane! Millions will die!", 5, true, V_Ca15_2);
                     }
                     if(_loc3_score1 >= 4)
                     {
                        if(_loc41_boss && _loc41_boss.unitInfo)
                        {
                           _loc41_boss.unitInfo.secondary = "Desert Eagle";
                        }
                        ++sn;
                        fc = 0;
                     }
                  }
                  if(sn == 2)
                  {
                     if(fc == 90)
                     {
                        setUnitMsgSafe(_loc1_hud, _loc41_boss, "And who do you think is at fault here?", 5, true, V_Ca15_3);
                     }
                     if(fc == 270)
                     {
                        setUnitMsgSafe(_loc1_hud, _loc2_plr, "Hey! We've been trying to cure the infection!", 5, true, V_Ca15_4);
                     }
                     if(_loc3_score1 >= 7)
                     {
                        if(_loc41_boss && _loc41_boss.unitInfo && _loc41_boss.unitInfo.extra)
                        {
                           _loc41_boss.unitInfo.extra.forcePistol = false;
                        }
                        ++sn;
                        fc = 0;
                     }
                  }
                  if(sn == 3)
                  {
                     if(fc == 90)
                     {
                        setUnitMsgSafe(_loc1_hud, _loc41_boss, "It's not that simple you see, things aren't exactly what they seem...", 6, true, V_Ca15_5);
                     }
                     if(fc == 270)
                     {
                        setUnitMsgSafe(_loc1_hud, _loc2_plr, "No, this ends now!", 4, true, V_Ca15_6);
                     }
                     if(_loc3_score1 >= 10)
                     {
                        ++sn;
                        fc = 0;
                     }
                  }
                  if(sn == 4)
                  {
                     if(fc == 90)
                     {
                        setUnitMsgSafe(_loc1_hud, _loc41_boss, "Ha ha ha ha ha ha ha!", 4, true, V_Ca15_7);
                     }
                     if(_loc41_boss && _loc41_boss.unitInfo && _loc41_boss.unitInfo.extra)
                     {
                        _loc41_boss.unitInfo.extra.permaSurge = true;
                     }
                  }
                  break;
            }
         }

         onCampaignScriptTick(param1);
         ++fc;
      }

      private static function resolveClassIndex(pClassName:String, pEmptyValue:int) : int
      {
         if(!pClassName || pClassName == "")
         {
            return pEmptyValue;
         }
         if(Stats_Classes && Stats_Classes.classNums)
         {
            return Stats_Classes.classNums.indexOf(pClassName);
         }
         return pEmptyValue;
      }

      private static function setPlr(param1:uint, param2:String, param3:String, param4:uint, param5:String, param6:String, param7:String, param8:String, param9:uint, param10:Object) : *
      {
         if(showStatsOnly || !MatchSettings)
         {
            return null;
         }
         MatchSettings.caPlayer = {};
         MatchSettings.caPlayer.team = param1;
         MatchSettings.caPlayer.name = param2;
         MatchSettings.caPlayer.soldier = resolveClassIndex(param3, 0);
         MatchSettings.caPlayer.skin = param4;
         MatchSettings.caPlayer.primary = param5;
         MatchSettings.caPlayer.secondary = param6;
         MatchSettings.caPlayer._skill = param7;
         MatchSettings.caPlayer._streak = param8;
         MatchSettings.caPlayer.level = param9;
         MatchSettings.caPlayer.extra = param10 ? param10 : {};
         return MatchSettings.caPlayer;
      }

      private static function pickUniqueBotName() : String
      {
         if(!MatchSettings || !MatchSettings.qmBotNames || MatchSettings.qmBotNames.length == 0)
         {
            return "Bot";
         }
         if(!MatchSettings.caBots)
         {
            MatchSettings.caBots = [];
         }

         var _loc1_tries:uint = 0;
         var _loc4_len:uint = MatchSettings.caBots.length;
         while(_loc1_tries < 40)
         {
            var _loc2_candidate:String = String(UT.randEl(MatchSettings.qmBotNames));
            var _loc3_used:Boolean = false;
            var _loc4_i:uint = 0;
            while(_loc4_i < _loc4_len)
            {
               if(MatchSettings.caBots[_loc4_i] && MatchSettings.caBots[_loc4_i].name == _loc2_candidate)
               {
                  _loc3_used = true;
                  break;
               }
               _loc4_i++;
            }
            if(!_loc3_used)
            {
               return _loc2_candidate;
            }
            _loc1_tries++;
         }
         return String(UT.randEl(MatchSettings.qmBotNames));
      }

      private static function addBot(param1:uint, param2:String, param3:String, param4:uint, param5:String, param6:String, param7:String, param8:String, param9:uint, param10:Object) : *
      {
         if(showStatsOnly || !MatchSettings)
         {
            return null;
         }
         if(!MatchSettings.caBots)
         {
            MatchSettings.caBots = [];
         }

         var _loc1_botName:String = (!param2 || param2 == "") ? pickUniqueBotName() : param2;
         var _loc2_bot:Object = {};
         _loc2_bot.team = param1;
         _loc2_bot.name = _loc1_botName;
         _loc2_bot.diff = param9;
         _loc2_bot.level = (Stats_Classes && Stats_Classes.getAiLevel != null) ? Stats_Classes.getAiLevel(param9) : param9;
         _loc2_bot.extra = param10 ? param10 : {};

         if(param3 != "")
         {
            _loc2_bot.soldier = resolveClassIndex(param3, 1);
         }
         else
         {
            _loc2_bot.soldier = UT.irand(1, 4);
         }

         if(param4 != 0)
         {
            _loc2_bot.skin = param4;
         }
         else
         {
            _loc2_bot.skin = UT.irand(1, 5);
         }

         if(param5 != "")
         {
            _loc2_bot.primary = param5;
         }
         else
         {
            _loc2_bot.primary = (Stats_Guns && Stats_Guns.getRandPrimary != null) ? Stats_Guns.getRandPrimary(_loc2_bot) : "none";
         }

         if(param6 != "")
         {
            _loc2_bot.secondary = param6;
         }
         else
         {
            _loc2_bot.secondary = (Stats_Guns && Stats_Guns.getRandSecondary != null) ? Stats_Guns.getRandSecondary(_loc2_bot) : "none";
         }

         if(param7 != "")
         {
            _loc2_bot._skill = param7;
         }
         else
         {
            _loc2_bot._skill = (Stats_Skills && Stats_Skills.getRandSkill != null) ? Stats_Skills.getRandSkill(_loc2_bot) : "none";
         }

         if(param8 != "")
         {
            _loc2_bot._streak = param8;
         }
         else
         {
            _loc2_bot._streak = (Stats_Streaks && Stats_Streaks.getRandStreak != null) ? Stats_Streaks.getRandStreak(_loc2_bot) : "none";
         }

         MatchSettings.caBots.push(_loc2_bot);
         onCampaignBotAdded(_loc2_bot);
         return _loc2_bot;
      }

      private static function setLvl(param1:String, param2:uint, param3:String, param4:uint, param5:*, param6:String, param7:String, param8:String, param9:Object) : void
      {
         if(!MatchSettings)
         {
            return;
         }
         sn = 1;
         fc = 0;
         MatchSettings.caMode = param1;
         MatchSettings.caScore = param2;
         MatchSettings.caMap = param3;
         MatchSettings.caBots = [];
         MatchSettings.caName = param6;
         MatchSettings.caDesc = param7;
         MatchSettings.caSpecial = param8;
         MatchSettings.caDiff = param4;
         MatchSettings.useSong = param5;
         MatchSettings.useExtra = param9;
         onCampaignStageReset(param1, param3);
      }

      private static function setCutscene(param1:*, param2:Array, param3:*, param4:Array) : void
      {
         if(showStatsOnly || !MatchSettings)
         {
            return;
         }
         MatchSettings.preCutSong = param1;
         MatchSettings.preCutFrames = param2;
         MatchSettings.postCutSong = param3;
         MatchSettings.postCutFrames = param4;
      }
   }
}