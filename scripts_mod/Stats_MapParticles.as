package
{
   public class Stats_MapParticles
   {
      private var game:Game;
      private var map:String;
      private var fc:uint = 0;
      private var graphPart1:uint = 0;
      private var graphPart2:uint = 0;

      public function Stats_MapParticles(param1:Game, param2:String)
      {
         this.game = param1;
         this.map = (param2 != null) ? String(param2) : "";
         this.fc = 0;
      }

      protected function onMapParticlesInit() : void
      {
      }

      protected function onMapParticlesTick() : void
      {
      }

      protected function onMapParticlesReset() : void
      {
      }

      public function mapInit() : void
      {
         switch(this.map)
         {
            case "foundry":
               break;
         }
         this.onMapParticlesInit();
      }

      private function spawnBurst(pX:Number, pY:Number, pBehave:String, pHitFrame:uint, pExtra:Object, pName:String, pMinCount:int, pMaxCount:int) : void
      {
         if(!this.game || this.game.createParticle == null)
         {
            return;
         }
         var _loc1_total:int = int(UT.irand(pMinCount, pMaxCount));
         var _loc2_i:int = 0;
         while(_loc2_i < _loc1_total)
         {
            this.game.createParticle(pX, pY, pBehave, pHitFrame, pExtra, pName);
            _loc2_i++;
         }
      }

      public function EnterFrame() : void
      {
         ++this.fc;

         if(!this.game || this.game.createParticle == null)
         {
            this.onMapParticlesTick();
            return;
         }

         switch(this.map)
         {
            case "foundry":
               if(Math.random() < 0.1)
               {
                  this.spawnBurst(274, 501, "spark", 0, null, "ember", 5, 15);
               }
               if(Math.random() < 0.1)
               {
                  this.spawnBurst(1140, 16, "spark", 30, null, "ember", 5, 15);
               }
               if(Math.random() < 0.1)
               {
                  this.spawnBurst(2352, 6, "spark", 30, null, "ember", 5, 15);
               }
               if(this.fc % 15 == 0)
               {
                  this.game.createParticle(987, 444, "waterdrop", 10, null, "waterdrop");
               }
               if(this.fc % 12 == 0)
               {
                  this.game.createParticle(923, 459, "waterdrop", 10, null, "waterdrop");
               }
               if(this.fc % 18 == 0)
               {
                  this.game.createParticle(805, 454, "waterdrop", 10, null, "waterdrop");
               }
               if(this.fc % 13 == 0)
               {
                  this.game.createParticle(815, 454, "waterdrop", 10, null, "waterdrop");
               }
               if(this.fc % 16 == 0)
               {
                  this.game.createParticle(830, 454, "waterdrop", 10, null, "waterdrop");
               }
               break;

            case "train":
               this.game.createParticle(250, 1760, "move", 0, {
                  "xspd": -8,
                  "yspd": -1
               }, "fire");
               if(Math.random() < 0.1)
               {
                  this.spawnBurst(1111, 1686, "spark", 0, null, "ember", 3, 10);
               }
               if(Math.random() < 0.5)
               {
                  this.game.createParticle(Number(UT.rand(350, 2800)), Number(UT.rand(1100, 1900)), "move", 0, {
                     "xspd": -50,
                     "yspd": 0
                  }, "wind");
               }
               break;

            case "plane":
               this.game.createParticle(1385, 816, "move", 0, {
                  "xspd": -8,
                  "yspd": -1
               }, "fire");
               this.game.createParticle(1714, 520, "move", 0, {
                  "xspd": -8,
                  "yspd": -1
               }, "fire");
               this.game.createParticle(2482, 774, "move", 0, {
                  "xspd": -8,
                  "yspd": -1
               }, "fire");
               if(Math.random() < 0.3)
               {
                  this.spawnBurst(2403, 614, "spark", 0, null, "ember", 3, 5);
               }
               if(Math.random() < 0.3)
               {
                  this.spawnBurst(1769, 812, "spark", 0, null, "ember", 3, 5);
               }
               if(Math.random() < 0.7)
               {
                  this.game.createParticle(Number(UT.rand(128, 2800)), Number(UT.rand(114, 1282)), "move", 0, {
                     "xspd": -50,
                     "yspd": 0
                  }, "wind");
               }
               break;

            case "swamp":
               if(this.fc % 15 == 0)
               {
                  this.game.createParticle(1045, 946, "waterdrop", 10, null, "waterdrop");
                  this.game.createParticle(1844, 951, "waterdrop", 10, null, "waterdrop");
               }
               if(Math.random() < 0.1)
               {
                  this.game.createParticle(Number(UT.rand(144, 277)), 236, "leaf", 0, null, "leaf", "idle", uint(UT.rand(1, 3)));
               }
               if(Math.random() < 0.1)
               {
                  this.game.createParticle(Number(UT.rand(2341, 2429)), 238, "leaf", 0, null, "leaf", "idle", uint(UT.rand(1, 3)));
               }
               break;

            case "dropship":
               if(Math.random() < 0.7)
               {
                  this.game.createParticle(Number(UT.rand(128, 2800)), Number(UT.rand(114, 1282)), "move", 0, {
                     "xspd": -50,
                     "yspd": 0
                  }, "wind");
               }
               break;

            case "cave":
               if(this.fc % 15 == 0)
               {
                  this.game.createParticle(652, 1071, "waterdrop", 10, null, "waterdrop");
                  this.game.createParticle(2150, 1073, "waterdrop", 10, null, "waterdrop");
               }
               if(Math.random() < 0.1)
               {
                  this.game.createParticle(Number(UT.rand(144, 277)), 236, "leaf", 0, null, "leaf", "idle", uint(UT.rand(1, 3)));
               }
               if(Math.random() < 0.1)
               {
                  this.game.createParticle(Number(UT.rand(2341, 2429)), 238, "leaf", 0, null, "leaf", "idle", uint(UT.rand(1, 3)));
               }
               this.game.createParticle(1380, 1100, "geiser", 0, {
                  "xSpd": Number(UT.rand(-1, 1)),
                  "ySpd": Number(UT.rand(-15, -10))
               }, "geiser");
               this.game.createParticle(1380, 1100, "geiser", 0, {
                  "xSpd": Number(UT.rand(-1, 1)),
                  "ySpd": Number(UT.rand(-15, -10))
               }, "geiser");
               break;

            case "tut":
               this.game.createParticle(1020, 520, "move", 0, {
                  "xspd": 0,
                  "yspd": -2
               }, "fire");
               if(Stats_Campaign.sn <= 3)
               {
                  this.game.createParticle(1035, 700, "move", 0, {
                     "xspd": 0,
                     "yspd": -2
                  }, "fire");
               }
               if(this.fc % 2 == 0)
               {
                  this.game.createParticle(405, 805, "waterdrop", 10, null, "waterdrop");
               }
               if(this.fc % 3 == 0)
               {
                  this.game.createParticle(815, 805, "waterdrop", 10, null, "waterdrop");
               }
               if(this.fc % 4 == 0)
               {
                  this.game.createParticle(686, 1170, "waterdrop", 10, null, "waterdrop");
               }
               if(Math.random() < 0.1)
               {
                  this.spawnBurst(1050, 535, "spark", 0, null, "ember", 2, 10);
               }
               if(Math.random() < 0.1)
               {
                  this.spawnBurst(2540, 575, "spark", 0, null, "ember", 3, 8);
               }
               this.game.createParticle(1370, 1230, "move", 0, {
                  "xspd": -1,
                  "yspd": -3
               }, "fire");
               this.game.createParticle(1070, 1160, "move", 0, {
                  "xspd": -1,
                  "yspd": -3
               }, "fire");
               break;
         }

         this.onMapParticlesTick();
      }
   }
}