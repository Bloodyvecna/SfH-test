package
{
   import flash.display.BitmapData;
   import flash.display.DisplayObject;
   import flash.display.MovieClip;
   import flash.geom.Rectangle;

   [Embed(source="/_assets/assets.swf", symbol="symbol1413")]
   public class Arena extends MovieClip
   {
      private static const HOLDPOINT_LETTERS:Array = ["A", "B", "C", "D", "E"];
      private static const SHAKE_DECAY:Number = 0.2;
      private static const CAM_LERP:Number = 0.7;
      private static const CAM_OFFSET_Y:Number = 20;
      private static const DEAD_CAM_OFFSET_Y:Number = 50;

      public var f_dg:NodeWaypoint;
      public var j_ihkn:NodeWaypoint;
      public var g_fhie:NodeWaypoint;
      public var o_ab:NodeWaypoint;
      public var m_ngjl:NodeWaypoint;
      public var d_0:NodeSpawn;
      public var ammobig_10:NodePickup;
      public var l_kdm:NodeWaypoint;
      public var l_kpjm:NodeWaypoint;
      public var j_ilm:NodeWaypoint;
      public var e_2:NodeSpawn;
      public var g_fnmh:NodeWaypoint;
      public var j_a:NodeAiAction;
      public var ammo_10:NodePickup;
      public var a__1:NodeCtfFlag;
      public var g_0:NodeSpawn;
      public var b_qp:NodeWaypoint;
      public var fd_hkgjeil:NodeAiAction;
      public var j_p:NodeAiAction;
      public var d_2:NodeSpawn;
      public var h_gbil:NodeWaypoint;
      public var b_ach:NodeWaypoint;
      public var j_b:NodeAiAction;
      public var e_df:NodeWaypoint;
      public var f_0:NodeSpawn;
      public var p_bcn:NodeWaypoint;
      public var downarrow3:DownArrow;
      public var m_lf:NodeWaypoint;
      public var g_fhdl:NodeWaypoint;
      public var f_egm:NodeWaypoint;
      public var n_mj:NodeWaypoint;
      public var a_bm:NodeWaypoint;
      public var i_hfkj:NodeWaypoint;
      public var p_0:NodeSpawn;
      public var a_0:NodeSpawn;
      public var g_2:NodeSpawn;
      public var fc_bapqn:NodeAiAction;
      public var j_c:NodeAiAction;
      public var healthbig_10:NodePickup;
      public var b_ac:NodeWaypoint;
      public var g__2:NodeCtfFlag;
      public var i_hgk:NodeWaypoint;
      public var f_2:NodeSpawn;
      public var a_1:NodeSpawn;
      public var g_fh:NodeWaypoint;
      public var j_d:NodeAiAction;
      public var a_2:NodeSpawn;
      public var d_cbel:NodeWaypoint;
      public var waterMC:MovieClip;
      public var p_2:NodeSpawn;
      public var f_decgn:NodeWaypoint;
      public var j_e:NodeAiAction;
      public var j_fe:NodeAiAction;
      public var c_0:NodeSpawn;
      public var q_abn:NodeWaypoint;
      public var wallMC:MovieClip;
      public var c_1:NodeSpawn;
      public var f_egik:NodeWaypoint;
      public var e__2:NodeCtfFlag;
      public var j_f:NodeAiAction;
      public var ammo_15:NodePickup;
      public var health_15:NodePickup;
      public var b_0:NodeSpawn;
      public var m_ldno:NodeWaypoint;
      public var h_igk:NodeWaypoint;
      public var c_pd:NodeWaypoint;
      public var midCont:MovieClip;
      public var botCont:MovieClip;
      public var downarrow7:DownArrow;
      public var c_2:NodeSpawn;
      public var z_h:NodeWaypoint;
      public var h_i:NodeWaypoint;
      public var door:MovieClip;
      public var b_ock:NodeWaypoint;
      public var j_g:NodeAiAction;
      public var m_0:NodeSpawn;
      public var b_1:NodeSpawn;
      public var b_2:NodeSpawn;
      public var i_eh:NodeWaypoint;
      public var l_n:NodeWaypoint;
      public var m_1:NodeSpawn;
      public var k_jil:NodeWaypoint;
      public var e_dcfg:NodeWaypoint;
      public var a_b:NodeWaypoint;
      public var j__2:NodeCtfFlag;
      public var l_0:NodeSpawn;
      public var a_q:NodeWaypoint;
      public var j_h:NodeAiAction;
      public var health_10:NodePickup;
      public var downarrow8:DownArrow;
      public var h__1:NodeCtfFlag;
      public var b_acde:NodeWaypoint;
      public var m_2:NodeSpawn;
      public var p_lob:NodeWaypoint;
      public var m_jln:NodeWaypoint;
      public var k_ifl:NodeWaypoint;
      public var c_bd:NodeWaypoint;
      public var j_i:NodeAiAction;
      public var o_0:NodeSpawn;
      public var c_a:NodeAiAction;
      public var a_bc:NodeWaypoint;
      public var b_a:NodeWaypoint;
      public var g_f:NodeWaypoint;
      public var d_cbf:NodeWaypoint;
      public var m_lan:NodeWaypoint;
      public var c_lk:NodeAiAction;
      public var h__2:NodeCtfFlag;
      public var n_0:NodeSpawn;
      public var o_1:NodeSpawn;
      public var p_cd:NodeWaypoint;
      public var h_gi:NodeWaypoint;
      public var n_qpm:NodeWaypoint;
      public var j_kil:NodeWaypoint;
      public var j_j:NodeAiAction;
      public var d_cb:NodeWaypoint;
      public var n_gh:NodeWaypoint;
      public var k_l:NodeWaypoint;
      public var h_gij:NodeWaypoint;
      public var h_ig:NodeWaypoint;
      public var n_cfgm:NodeWaypoint;
      public var i_0:NodeSpawn;
      public var n_1:NodeSpawn;
      public var j_k:NodeAiAction;
      public var i_1:NodeSpawn;
      public var a_be:NodeWaypoint;
      public var d_ceg:NodeWaypoint;
      public var o_pn:NodeWaypoint;
      public var b_apc:NodeWaypoint;
      public var o__1:NodeCtfFlag;
      public var h_0:NodeSpawn;
      public var o_ma:NodeWaypoint;
      public var j_l:NodeAiAction;
      public var downarrow12:DownArrow;
      public var healthbig_9999:NodePickup;
      public var h_1:NodeSpawn;
      public var c_bpf:NodeWaypoint;
      public var a_ok:NodeWaypoint;
      public var light:MovieClip;
      public var k_0:NodeSpawn;
      public var i_2:NodeSpawn;
      public var l_kjcm:NodeWaypoint;
      public var k_lefgh:NodeWaypoint;
      public var j_ki:NodeAiAction;
      public var j_m:NodeAiAction;
      public var elevator:MovieClip;
      public var e_abi:NodeWaypoint;
      public var j_il:NodeWaypoint;
      public var c_f:NodeAiAction;
      public var k_1:NodeSpawn;
      public var k_ajbl:NodeWaypoint;
      public var j_lmik:NodeWaypoint;
      public var j_0:NodeSpawn;
      public var h_2:NodeSpawn;
      public var d_ce:NodeWaypoint;
      public var j_n:NodeAiAction;
      public var downarrow10:DownArrow;
      public var j_1:NodeSpawn;
      public var i_hak:NodeWaypoint;
      public var b__1:NodeCtfFlag;
      public var c_bde:NodeWaypoint;
      public var b_acd:NodeWaypoint;
      public var n_mpo:NodeWaypoint;
      public var c_g:NodeAiAction;
      public var d_pfe:NodeWaypoint;
      public var e_dfk:NodeWaypoint;
      public var fp_hkgjeil:NodeAiAction;
      public var j_o:NodeAiAction;
      public var a_bi:NodeWaypoint;
      public var e_0:NodeSpawn;
      public var l_bkjm:NodeWaypoint;
      public var i_jh:NodeWaypoint;
      public var j_2:NodeSpawn;
      public var i_hj:NodeWaypoint;
      public var f_eg:NodeWaypoint;

      private var game:Game;
      public var wall:BitmapData;
      private var wallClearRect:Rectangle;

      private var camFocus:*;
      private var camIntenseX:Number = 0.5;
      private var camIntenseY:Number = 0.5;
      private var useAim:Boolean = true;

      public var refData:BitmapData;
      public var refData2:BitmapData;

      private var shakeX:Number = 0;
      private var shakeY:Number = 0;
      private var shkOffX:Number = 0;
      private var shkOffY:Number = 0;

      public var spawns:Array;
      public var spawnsT1:Array;
      public var spawnsT2:Array;
      public var waypoints:Array;
      public var wpOb:Object;
      public var aiactions:Array;
      public var physboxes:Array;
      public var pickups:Array;
      public var holdpoints:Array;
      public var ctfflags:Array;
      public var lights:Array;
      public var downarrows:Array;

      public var flag1:NodeCtfFlag;
      public var flag2:NodeCtfFlag;

      public function Arena(param1:Game)
      {
         super();
         this.game = param1;
         this.wallClearRect = new Rectangle(0, 0, 1, 1);

         addFrameScript(
            1, this.frame2,
            2, this.frame3,
            3, this.frame4,
            4, this.frame5,
            5, this.frame6,
            6, this.frame7,
            7, this.frame8,
            8, this.frame9,
            9, this.frame10
         );

         var _loc1_map:* = (MatchSettings != null) ? MatchSettings.useMap : null;
         if(_loc1_map)
         {
            try
            {
               gotoAndStop(_loc1_map.map);
            }
            catch(e:Error)
            {
            }
            if(this.game)
            {
               if(this.game.bg1 && this.game.bg1.gotoAndStop != null)
               {
                  try { this.game.bg1.gotoAndStop(_loc1_map.bg1); } catch(e:Error) {}
               }
               if(this.game.bg2 && this.game.bg2.gotoAndStop != null)
               {
                  try { this.game.bg2.gotoAndStop(_loc1_map.bg2); } catch(e:Error) {}
               }
               if(this.game.bgSky && this.game.bgSky.gotoAndStop != null)
               {
                  try { this.game.bgSky.gotoAndStop(_loc1_map.sky); } catch(e:Error) {}
               }
            }
         }
      }

      protected function onArenaInit() : void
      {
      }

      protected function onArenaTick() : void
      {
      }

      protected function onArenaDestroy() : void
      {
      }

      protected function onArenaCameraUpdated(pX:Number, pY:Number) : void
      {
      }

      public function changeWallFrame(param1:uint = 1, param2:Boolean = false) : void
      {
         if(!this.wallMC || !this.wall)
         {
            return;
         }

         var _loc1_targetFrame:uint = param2 ? uint(this.wallMC.currentFrame + 1) : param1;
         try
         {
            this.wallMC.gotoAndStop(_loc1_targetFrame);
         }
         catch(e:Error)
         {
         }
         if(!this.wallClearRect)
         {
            this.wallClearRect = new Rectangle(0, 0, this.wall.width, this.wall.height);
         }
         else
         {
            this.wallClearRect.x = 0;
            this.wallClearRect.y = 0;
            this.wallClearRect.width = this.wall.width;
            this.wallClearRect.height = this.wall.height;
         }
         this.wall.fillRect(this.wallClearRect, 0);
         try
         {
            this.wall.draw(this.wallMC);
         }
         catch(e:Error)
         {
         }
      }

      private function collectSceneNodes(pT1Team:uint, pT2Team:uint) : void
      {
         var _loc1_i:int = 0;
         var _loc1_count:int = numChildren;
         var _loc2_mode:String = (MatchSettings != null && MatchSettings.useMode != null) ? String(MatchSettings.useMode) : "";

         while(_loc1_i < _loc1_count)
         {
            var _loc2_child:DisplayObject = getChildAt(_loc1_i);
            if(_loc2_child)
            {
               if(_loc2_child.name == "light")
               {
                  this.lights.push(_loc2_child);
               }
               if(_loc2_child is DownArrow)
               {
                  this.downarrows.push(_loc2_child);
                  _loc2_child.visible = false;
               }
               if(_loc2_child is NodeSpawn)
               {
                  var _loc3_sp:NodeSpawn = NodeSpawn(_loc2_child);
                  if(_loc3_sp.team == 0)
                  {
                     this.spawns.push(_loc3_sp);
                  }
                  if(_loc3_sp.team == pT1Team)
                  {
                     this.spawnsT1.push(_loc3_sp);
                  }
                  if(_loc3_sp.team == pT2Team)
                  {
                     this.spawnsT2.push(_loc3_sp);
                  }
               }
               if(_loc2_child is NodeWaypoint)
               {
                  this.waypoints.push(_loc2_child);
               }
               if(_loc2_child is NodeAiAction)
               {
                  this.aiactions.push(_loc2_child);
               }
               if(_loc2_child is NodePhysBox)
               {
                  this.physboxes.push(_loc2_child);
               }
               if(_loc2_child is NodePickup)
               {
                  this.pickups.push(_loc2_child);
               }
               if(_loc2_child is NodeHoldpoint)
               {
                  if(_loc2_mode != "dom")
                  {
                     _loc2_child.visible = false;
                  }
                  else
                  {
                     this.holdpoints.push(_loc2_child);
                  }
               }
               if(_loc2_child is NodeCtfFlag)
               {
                  if(_loc2_mode == "ctf")
                  {
                     var _loc4_flag:NodeCtfFlag = NodeCtfFlag(_loc2_child);
                     this.ctfflags.push(_loc4_flag);
                     if(_loc4_flag.team != 1)
                     {
                        this["flag" + pT2Team] = _loc4_flag;
                        _loc4_flag.setTeam(pT2Team);
                     }
                     else
                     {
                        this["flag" + pT1Team] = _loc4_flag;
                        _loc4_flag.setTeam(pT1Team);
                     }
                  }
                  else
                  {
                     _loc2_child.visible = false;
                  }
               }
            }
            _loc1_i++;
         }
      }

      private function wireWaypointsAndActions() : void
      {
         this.holdpoints.sortOn("x", Array.NUMERIC);
         var _loc1_i:uint = 0;
         var _loc1_len:uint = this.holdpoints.length;
         while(_loc1_i < _loc1_len)
         {
            if(this.holdpoints[_loc1_i] && UT && UT.getEl != null)
            {
               this.holdpoints[_loc1_i].letter = String(UT.getEl(_loc1_i, HOLDPOINT_LETTERS));
            }
            _loc1_i++;
         }

         this.wpOb = {};
         _loc1_i = 0;
         _loc1_len = this.waypoints.length;
         while(_loc1_i < _loc1_len)
         {
            var _loc2_wp:NodeWaypoint = this.waypoints[_loc1_i] as NodeWaypoint;
            if(_loc2_wp)
            {
               this.wpOb[_loc2_wp.id] = _loc2_wp;
               _loc2_wp.arena = this;
            }
            _loc1_i++;
         }

         _loc1_i = 0;
         _loc1_len = this.waypoints.length;
         while(_loc1_i < _loc1_len)
         {
            var _loc3_wp:NodeWaypoint = this.waypoints[_loc1_i] as NodeWaypoint;
            if(_loc3_wp && _loc3_wp.setConnectors != null)
            {
               _loc3_wp.setConnectors(this.wpOb);
            }
            _loc1_i++;
         }

         _loc1_i = 0;
         _loc1_len = this.aiactions.length;
         while(_loc1_i < _loc1_len)
         {
            var _loc4_act:NodeAiAction = this.aiactions[_loc1_i] as NodeAiAction;
            if(_loc4_act && _loc4_act.con)
            {
               var _loc5_c:uint = 0;
               var _loc5_cLen:uint = _loc4_act.con.length;
               while(_loc5_c < _loc5_cLen)
               {
                  var _loc6_key:String = _loc4_act.con.charAt(_loc5_c);
                  if(this.wpOb[_loc6_key] && this.wpOb[_loc6_key].setActionBox != null)
                  {
                     this.wpOb[_loc6_key].setActionBox(_loc4_act);
                  }
                  _loc5_c++;
               }
            }
            _loc1_i++;
         }

         _loc1_i = 0;
         _loc1_len = this.spawns.length;
         while(_loc1_i < _loc1_len)
         {
            if(this.spawns[_loc1_i] && this.spawns[_loc1_i].setWaypoint != null)
            {
               this.spawns[_loc1_i].setWaypoint(this.wpOb[this.spawns[_loc1_i].id]);
            }
            _loc1_i++;
         }

         _loc1_i = 0;
         _loc1_len = this.spawnsT1.length;
         while(_loc1_i < _loc1_len)
         {
            if(this.spawnsT1[_loc1_i] && this.spawnsT1[_loc1_i].setWaypoint != null)
            {
               this.spawnsT1[_loc1_i].setWaypoint(this.wpOb[this.spawnsT1[_loc1_i].id]);
            }
            _loc1_i++;
         }

         _loc1_i = 0;
         _loc1_len = this.spawnsT2.length;
         while(_loc1_i < _loc1_len)
         {
            if(this.spawnsT2[_loc1_i] && this.spawnsT2[_loc1_i].setWaypoint != null)
            {
               this.spawnsT2[_loc1_i].setWaypoint(this.wpOb[this.spawnsT2[_loc1_i].id]);
            }
            _loc1_i++;
         }

         _loc1_i = 0;
         _loc1_len = this.pickups.length;
         while(_loc1_i < _loc1_len)
         {
            if(this.pickups[_loc1_i])
            {
               this.pickups[_loc1_i].game = this.game;
            }
            _loc1_i++;
         }
      }

      protected function Init() : void
      {
         if(this.wallMC)
         {
            var _loc1_w:int = Math.max(1, int(this.wallMC.width));
            var _loc2_h:int = Math.max(1, int(this.wallMC.height));
            this.wall = new BitmapData(_loc1_w, _loc2_h, true, 0);
            try
            {
               this.wall.draw(this.wallMC);
            }
            catch(e:Error)
            {
            }
            this.wallMC.visible = false;
         }

         this.shakeX = 0;
         this.shakeY = 0;
         this.shkOffX = 0;
         this.shkOffY = 0;

         if(this.waterMC && this.game && this.game.water)
         {
            if(!MatchSettings || !MatchSettings.useMap || !MatchSettings.useMap.water)
            {
               if(this.game.water.disableWater != null)
               {
                  this.game.water.disableWater(this.waterMC);
               }
            }
            else if(this.game.water.setWater != null)
            {
               this.game.water.setWater(this.waterMC);
            }
         }

         this.spawns = [];
         this.spawnsT1 = [];
         this.spawnsT2 = [];
         this.waypoints = [];
         this.aiactions = [];
         this.physboxes = [];
         this.pickups = [];
         this.holdpoints = [];
         this.ctfflags = [];
         this.lights = [];
         this.downarrows = [];

         var _loc3_t1:uint = 1;
         var _loc4_t2:uint = 2;
         if(MatchSettings && MatchSettings.useMode == "ctf" && Math.random() < 0.5)
         {
            _loc3_t1 = 2;
            _loc4_t2 = 1;
         }

         this.collectSceneNodes(_loc3_t1, _loc4_t2);
         this.wireWaypointsAndActions();

         if(this.game && this.game.physWorld && this.game.physWorld.generateWorld != null)
         {
            this.game.physWorld.generateWorld(this.physboxes);
         }

         this.toggleLights();
         this.onArenaInit();

         if(this.game && this.game.InitGame != null)
         {
            this.game.InitGame(this);
         }
      }

      public function toggleLights() : void
      {
         if(!this.lights)
         {
            return;
         }

         var _loc1_i:uint = 0;
         var _loc1_len:uint = this.lights.length;
         var _loc2_vis:Boolean = (SD != null) ? Boolean(SD.graphLights) : true;
         while(_loc1_i < _loc1_len)
         {
            if(this.lights[_loc1_i])
            {
               this.lights[_loc1_i].visible = _loc2_vis;
            }
            _loc1_i++;
         }
      }

      public function setShake(param1:Number, param2:Number) : void
      {
         if(SD && !SD.screenShake)
         {
            return;
         }

         if(param1 > this.shakeX)
         {
            this.shakeX = param1;
         }
         if(param2 > this.shakeY)
         {
            this.shakeY = param2;
         }
      }

      public function setFocus(param1:*, param2:Boolean = true, param3:Number = 0.5) : void
      {
         this.camFocus = param1;
         this.useAim = param2;
         this.camIntenseX = param3;
         this.camIntenseY = param3;
      }

      private function updateShake() : void
      {
         if(!this.shakeX || !UT || UT.rand == null)
         {
            this.shkOffX = 0;
         }
         else
         {
            this.shkOffX = Number(UT.rand(-this.shakeX, this.shakeX));
            this.shakeX -= SHAKE_DECAY;
            if(this.shakeX < 0)
            {
               this.shakeX = 0;
            }
         }

         if(!this.shakeY || !UT || UT.rand == null)
         {
            this.shkOffY = 0;
         }
         else
         {
            this.shkOffY = Number(UT.rand(-this.shakeY, this.shakeY));
            this.shakeY -= SHAKE_DECAY;
            if(this.shakeY < 0)
            {
               this.shakeY = 0;
            }
         }
      }

      private function updateCamera() : void
      {
         if(!this.camFocus || !this.wall)
         {
            return;
         }

         var _loc1_focusX:Number = Number(this.camFocus.x);
         var _loc2_focusY:Number = Number(this.camFocus.y);

         if(this.camFocus.dead && this.camFocus.dead.rdBody && this.camFocus.dead.rdBody.GetDefinition != null)
         {
            var _loc3_def:* = this.camFocus.dead.rdBody.GetDefinition();
            if(_loc3_def && _loc3_def.userData)
            {
               _loc1_focusX = Number(_loc3_def.userData.x);
               _loc2_focusY = Number(_loc3_def.userData.y) + DEAD_CAM_OFFSET_Y;
            }
         }

         var _loc4_targetX:Number = 0;
         var _loc5_targetY:Number = 0;

         if(!this.useAim || !this.game)
         {
            _loc4_targetX = Main.WIDTH * 0.5 - _loc1_focusX;
            _loc5_targetY = Main.HEIGHT * 0.5 - _loc2_focusY + CAM_OFFSET_Y;
         }
         else
         {
            _loc4_targetX = Main.WIDTH * 0.5 - _loc1_focusX - (Number(this.game.mouseX) - Main.WIDTH * 0.5) * this.camIntenseX;
            _loc5_targetY = Main.HEIGHT * 0.5 - _loc2_focusY - (Number(this.game.mouseY) - Main.HEIGHT * 0.5) * this.camIntenseY + CAM_OFFSET_Y;
         }

         x += (_loc4_targetX - x) * CAM_LERP;
         y += (_loc5_targetY - y) * CAM_LERP;

         if(x > 0)
         {
            x = 0;
         }
         if(y > 5)
         {
            y = 0;
         }

         var _loc6_minX:Number = -Number(this.wall.width) + Main.WIDTH;
         var _loc7_minY:Number = -Number(this.wall.height) + Main.HEIGHT;

         if(x < _loc6_minX)
         {
            x = _loc6_minX;
         }
         if(y < _loc7_minY)
         {
            y = _loc7_minY;
         }

         this.onArenaCameraUpdated(x, y);
      }

      private function updateParallax() : void
      {
         if(!this.game || !this.wall)
         {
            return;
         }

         var _loc1_denomX:Number = Main.WIDTH - Number(this.wall.width);
         var _loc2_denomY:Number = Main.HEIGHT - Number(this.wall.height);
         var _loc3_ratioX:Number = (_loc1_denomX != 0) ? (x / _loc1_denomX) : 0;
         var _loc4_ratioY:Number = (_loc2_denomY != 0) ? (y / _loc2_denomY) : 0;

         if(this.game.bg1 && this.game.bg1.usebox)
         {
            this.game.bg1.x = (Main.WIDTH - Number(this.game.bg1.usebox.width)) * _loc3_ratioX;
            this.game.bg1.y = (Main.HEIGHT - Number(this.game.bg1.usebox.height)) * _loc4_ratioY;
         }

         if(this.game.bg2 && this.game.bg2.usebox)
         {
            this.game.bg2.x = (Main.WIDTH - Number(this.game.bg2.usebox.width)) * _loc3_ratioX;
            this.game.bg2.y = (Main.HEIGHT - Number(this.game.bg2.usebox.height)) * _loc4_ratioY;
         }
      }

      public function EnterFrame() : void
      {
         this.updateShake();
         this.updateCamera();
         this.updateParallax();

         x += this.shkOffX;
         y += this.shkOffY;

         this.onArenaTick();
      }

      public function destroy() : void
      {
         this.onArenaDestroy();
         if(this.wall)
         {
            this.wall.dispose();
            this.wall = null;
         }
         this.wallClearRect = null;
      }

      internal function frame2() : *
      {
         this.Init();
      }

      internal function frame3() : *
      {
         this.Init();
      }

      internal function frame4() : *
      {
         this.Init();
      }

      internal function frame5() : *
      {
         this.Init();
      }

      internal function frame6() : *
      {
         this.Init();
      }

      internal function frame7() : *
      {
         this.Init();
      }

      internal function frame8() : *
      {
         this.Init();
      }

      internal function frame9() : *
      {
         this.Init();
      }

      internal function frame10() : *
      {
         this.Init();
      }
   }
}