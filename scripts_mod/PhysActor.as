package
{
   import Box2D.Collision.Shapes.b2CircleShape;
   import Box2D.Collision.Shapes.b2PolygonShape;
   import Box2D.Common.Math.b2Vec2;
   import Box2D.Common.b2Settings;
   import Box2D.Dynamics.Joints.b2RevoluteJointDef;
   import Box2D.Dynamics.b2Body;
   import Box2D.Dynamics.b2BodyDef;
   import Box2D.Dynamics.b2FixtureDef;
   import flash.display.DisplayObject;

   public class PhysActor
   {
      private static const PTM_RATIO:Number = 30;
      private static const HALF_PTM_RATIO:Number = 60;
      private static const CORPSE_OFFSET_Y:Number = 40;
      private static const CORPSE_LIFETIME_FRAMES:uint = 150;
      private static const TRAIN_FALL_Y_LIMIT:Number = 1920;
      private static const FULL_CIRCLE_DEG:Number = 360;

      private var physWorld:PhysWorld;
      public var unit:Unit;
      private var weapon:Stats_Guns;

      private var x:Number = 0;
      private var y:Number = 0;

      private var body:b2Body;
      private var bodyDef:b2BodyDef;
      private var boxShape:b2PolygonShape;
      private var circleShape:b2CircleShape;
      private var fixtureDef:b2FixtureDef;

      private var skin:uint = 1;
      public var parts:Array;

      public var rdBody:b2Body;
      public var rdHead:b2Body;

      private var physMod:String = "";
      private var evaporate:Boolean = false;
      private var alpha:Number = 1;
      private var destroyed:Boolean = false;

      public var flip:int = 1;
      public var fc:uint = 0;

      public function PhysActor(param1:PhysWorld, param2:Unit, param3:Unit, param4:Stats_Guns, param5:Object)
      {
         super();
         this.physWorld = param1;
         this.unit = param2;
         this.weapon = param4;
         this.parts = [];
         this.fc = 0;
         this.alpha = 1;
         this.evaporate = false;
         this.destroyed = false;

         if(this.unit)
         {
            this.x = Number(this.unit.x);
            this.y = Number(this.unit.y) - CORPSE_OFFSET_Y;
            if(this.unit.MC)
            {
               this.flip = (Number(this.unit.MC.scaleX) < 0) ? -1 : 1;
               this.skin = (uint(this.unit.MC.curSkin) > 0) ? uint(this.unit.MC.curSkin) : 1;
            }
         }

         this.physMod = (MatchSettings && MatchSettings.useMap && MatchSettings.useMap.phys != null) ? String(MatchSettings.useMap.phys) : "";
         this.fixtureDef = new b2FixtureDef();

         this.buildRagdoll();
         this.attachPartsToWorld();
         this.applyMapSpawnMod();
         this.onPhysActorInit();
      }

      protected function onPhysActorInit() : void
      {
      }

      protected function onPhysActorTick() : void
      {
      }

      protected function onPhysActorDestroy() : void
      {
      }

      protected function onPhysJointCreated(pJointDef:b2RevoluteJointDef) : void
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

      private function syncPartVisualFrame(pBody:b2Body, pSourceClip:*) : void
      {
         if(!pBody || !pSourceClip || !pSourceClip.visible || !pBody.GetDefinition)
         {
            return;
         }
         var _loc1_def:* = pBody.GetDefinition();
         var _loc2_userData:* = _loc1_def ? _loc1_def.userData : null;
         if(_loc2_userData && _loc2_userData.gun && _loc2_userData.gun.gotoAndStop != null)
         {
            _loc2_userData.gun.gotoAndStop(pSourceClip.currentFrame);
         }
      }

      private function buildRagdoll() : void
      {
         var _loc1_mc:* = (this.unit) ? this.unit.MC : null;

         var _loc2_torso:b2Body = this.createPart(0, 0, 0.1, 0.8, PhysBody, true);
         if(_loc1_mc && _loc1_mc.gun)
         {
            this.syncPartVisualFrame(_loc2_torso, _loc1_mc.gun);
         }

         var _loc3_head:b2Body = this.createPart(5, -14, 0.05, 1, PhysHead, false);
         this.createJoint(_loc2_torso, _loc3_head, this.createVec(2, 0), -0.1, 0.03);

         var _loc4_legUp1:b2Body = this.createPart(-2, 17, 0, 0.6, PhysUpperLeg, true);
         this.createJoint(_loc2_torso, _loc4_legUp1, this.createVec(-1, 10), -0.5, 0.2);
         if(_loc1_mc && _loc1_mc.legup1 && _loc1_mc.legup1.gun)
         {
            this.syncPartVisualFrame(_loc4_legUp1, _loc1_mc.legup1.gun);
         }

         var _loc5_legLow1:b2Body = this.createPart(-2, 28, 0, 0.6, PhysLowerLeg, true);
         this.createJoint(_loc4_legUp1, _loc5_legLow1, this.createVec(-2, 20), 0, 0.5);

         var _loc6_foot1:b2Body = this.createPart(-2, 34, 0, 1, PhysFoot, true);
         this.createJoint(_loc5_legLow1, _loc6_foot1, this.createVec(-3, 34), -0.1, 0.2);

         var _loc7_legUp2:b2Body = this.createPart(-2, 17, 0, 0.6, PhysUpperLeg, true);
         this.createJoint(_loc2_torso, _loc7_legUp2, this.createVec(-1, 10), -0.5, 0.2);

         var _loc8_legLow2:b2Body = this.createPart(-2, 28, 0, 0.6, PhysLowerLeg, true);
         this.createJoint(_loc7_legUp2, _loc8_legLow2, this.createVec(-2, 20), 0, 0.5);

         var _loc9_foot2:b2Body = this.createPart(-2, 34, 0, 1, PhysFoot, true);
         this.createJoint(_loc8_legLow2, _loc9_foot2, this.createVec(-3, 34), -0.1, 0.2);

         var _loc10_armUp1:b2Body = this.createPart(1, 1, -0.2, 0.5, PhysUpperArm, true);
         this.createJoint(_loc2_torso, _loc10_armUp1, this.createVec(-1, -4), 0, 0);

         var _loc11_armLow1:b2Body = this.createPart(11, 8, -0.5, 0.6, PhysLowerArm, true);
         this.createJoint(_loc10_armUp1, _loc11_armLow1, this.createVec(7, 8), -0.4, 0.3);

         var _loc12_hand1:b2Body = this.createPart(19, 8, 0, 1, PhysHand, false);
         this.createJoint(_loc11_armLow1, _loc12_hand1, this.createVec(17, 8), -0.2, 0.2);

         var _loc13_armUp2:b2Body = this.createPart(1, 1, -0.2, 0.5, PhysUpperArm, true);
         this.createJoint(_loc2_torso, _loc13_armUp2, this.createVec(-1, -4), 0, 0);

         var _loc14_armLow2:b2Body = this.createPart(11, 8, -0.5, 0.6, PhysLowerArm, true);
         this.createJoint(_loc13_armUp2, _loc14_armLow2, this.createVec(7, 8), -0.4, 0.3);

         var _loc15_hand2:b2Body = this.createPart(19, 8, 0, 1, PhysHand, false);
         this.createJoint(_loc14_armLow2, _loc15_hand2, this.createVec(17, 8), -0.2, 0.2);

         this.parts.push(_loc15_hand2, _loc14_armLow2, _loc13_armUp2);
         this.parts.push(_loc9_foot2, _loc8_legLow2, _loc7_legUp2);
         this.parts.push(_loc6_foot1, _loc5_legLow1, _loc4_legUp1);
         this.parts.push(_loc2_torso);
         this.parts.push(_loc3_head);
         this.parts.push(_loc12_hand1, _loc11_armLow1, _loc10_armUp1);

         this.rdBody = _loc2_torso;
         this.rdHead = _loc3_head;
      }

      private function attachPartsToWorld() : void
      {
         if(!this.physWorld || !this.parts)
         {
            return;
         }

         var _loc1_i:uint = 0;
         var _loc1_len:uint = this.parts.length;
         while(_loc1_i < _loc1_len)
         {
            var _loc2_part:b2Body = this.parts[_loc1_i] as b2Body;
            if(_loc2_part && _loc2_part.GetDefinition)
            {
               var _loc3_def:* = _loc2_part.GetDefinition();
               var _loc4_disp:DisplayObject = (_loc3_def && _loc3_def.userData) ? (_loc3_def.userData as DisplayObject) : null;
               if(_loc4_disp)
               {
                  this.physWorld.addChild(_loc4_disp);
               }
            }
            _loc1_i++;
         }
      }

      private function applyMapSpawnMod() : void
      {
         if(this.physMod == "sky")
         {
            this.forceAll(-4, -1.5);
         }
      }

      private function updateMapFrameMod() : void
      {
         if(this.physMod != "train" || !this.rdBody || !this.rdBody.GetDefinition)
         {
            return;
         }

         var _loc1_def:* = this.rdBody.GetDefinition();
         var _loc2_userData:* = _loc1_def ? _loc1_def.userData : null;
         if(_loc2_userData && Number(_loc2_userData.y) > TRAIN_FALL_Y_LIMIT)
         {
            this.physMod = "";
            this.forceAll(-8, 4);
            this.impulseAll(new b2Vec2(-9, 1));
         }
      }

      public function EnterFrame() : void
      {
         if(this.destroyed)
         {
            return;
         }

         ++this.fc;
         this.updateMapFrameMod();
         this.onPhysActorTick();

         if(this.fc == CORPSE_LIFETIME_FRAMES)
         {
            if(this.physWorld && this.physWorld.actors)
            {
               var _loc1_idx:int = this.physWorld.actors.indexOf(this);
               if(_loc1_idx != -1)
               {
                  this.physWorld.actors.splice(_loc1_idx, 1);
               }
            }
            this.destroy();
         }
      }

      public function destroy() : void
      {
         if(this.destroyed)
         {
            return;
         }
         this.destroyed = true;
         this.onPhysActorDestroy();

         if(this.parts)
         {
            var _loc1_i:uint = 0;
            var _loc1_len:uint = this.parts.length;
            while(_loc1_i < _loc1_len)
            {
               var _loc2_part:b2Body = this.parts[_loc1_i] as b2Body;
               if(_loc2_part)
               {
                  if(_loc2_part.GetDefinition && this.physWorld)
                  {
                     var _loc3_def:* = _loc2_part.GetDefinition();
                     var _loc4_disp:DisplayObject = (_loc3_def && _loc3_def.userData) ? (_loc3_def.userData as DisplayObject) : null;
                     if(_loc4_disp && this.physWorld.contains(_loc4_disp))
                     {
                        this.physWorld.removeChild(_loc4_disp);
                     }
                  }
                  if(this.physWorld && this.physWorld.m_world && this.physWorld.m_world.DestroyBody != null)
                  {
                     this.physWorld.m_world.DestroyBody(_loc2_part);
                  }
               }
               _loc1_i++;
            }
            this.parts.length = 0;
         }

         this.rdBody = null;
         this.rdHead = null;
         this.body = null;
      }

      public function impulseBody(param1:b2Vec2) : void
      {
         if(this.destroyed || !this.rdBody || !param1)
         {
            return;
         }
         this.rdBody.ApplyImpulse(param1, this.rdBody.GetWorldCenter());
      }

      public function impulseHead(param1:b2Vec2) : void
      {
         if(this.destroyed || !this.rdHead || !this.rdBody || !param1)
         {
            return;
         }
         this.rdHead.ApplyImpulse(param1, this.rdBody.GetWorldCenter());
      }

      public function impulseAll(param1:b2Vec2 = null, param2:Number = -1, param3:Number = 1) : void
      {
         if(this.destroyed || !this.parts)
         {
            return;
         }

         var _loc1_i:uint = 0;
         var _loc1_len:uint = this.parts.length;
         while(_loc1_i < _loc1_len)
         {
            var _loc2_part:b2Body = this.parts[_loc1_i] as b2Body;
            if(_loc2_part)
            {
               if(!param1)
               {
                  var _loc3_ix:Number = Number(UT.rand(param2, param3));
                  var _loc4_iy:Number = Number(UT.rand(param2, param3));
                  _loc2_part.ApplyImpulse(new b2Vec2(_loc3_ix, _loc4_iy), _loc2_part.GetWorldCenter());
               }
               else
               {
                  _loc2_part.ApplyImpulse(param1, _loc2_part.GetWorldCenter());
               }
            }
            _loc1_i++;
         }
      }

      public function forceAll(param1:Number, param2:Number) : void
      {
         if(this.destroyed || !this.parts)
         {
            return;
         }

         var _loc1_i:uint = 0;
         var _loc1_len:uint = this.parts.length;
         while(_loc1_i < _loc1_len)
         {
            var _loc2_part:b2Body = this.parts[_loc1_i] as b2Body;
            if(_loc2_part)
            {
               _loc2_part.ApplyForce(new b2Vec2(param1, param2), _loc2_part.GetWorldCenter());
            }
            _loc1_i++;
         }
      }

      public function createVec(param1:Number, param2:Number) : b2Vec2
      {
         var _loc1_vx:Number = (this.x + param1 * this.flip) / PTM_RATIO;
         var _loc2_vy:Number = (this.y + param2) / PTM_RATIO;
         return new b2Vec2(_loc1_vx, _loc2_vy);
      }

      public function createJoint(param1:b2Body, param2:b2Body, param3:b2Vec2, param4:Number, param5:Number) : void
      {
         if(this.destroyed || !param1 || !param2 || !param3 || !this.physWorld || !this.physWorld.m_world)
         {
            return;
         }
         if(MatchSettings && MatchSettings.useMod == "bodypop")
         {
            return;
         }

         var _loc1_bodBreak:Number = (this.weapon && this.weapon.bodBreak != null) ? Number(this.weapon.bodBreak) : 0;
         if(Math.random() < _loc1_bodBreak && SD && SD.blood == 2)
         {
            return;
         }

         var _loc2_lower:Number = param4;
         var _loc3_upper:Number = param5;
         if(this.flip == -1)
         {
            var _loc4_tmp:Number = _loc2_lower;
            _loc2_lower = _loc3_upper * this.flip;
            _loc3_upper = _loc4_tmp * this.flip;
         }

         _loc2_lower = this.normalizeAngleDelta(_loc2_lower * FULL_CIRCLE_DEG) / FULL_CIRCLE_DEG;
         _loc3_upper = this.normalizeAngleDelta(_loc3_upper * FULL_CIRCLE_DEG) / FULL_CIRCLE_DEG;

         var _loc5_jointDef:b2RevoluteJointDef = new b2RevoluteJointDef();
         _loc5_jointDef.Initialize(param1, param2, param3);
         _loc5_jointDef.lowerAngle = _loc2_lower * b2Settings.b2_pi;
         _loc5_jointDef.upperAngle = _loc3_upper * b2Settings.b2_pi;
         _loc5_jointDef.enableLimit = (_loc2_lower != 0) || (_loc3_upper != 0);
         _loc5_jointDef.maxMotorTorque = 0.02;
         _loc5_jointDef.motorSpeed = 0;
         _loc5_jointDef.enableMotor = true;

         this.physWorld.m_world.CreateJoint(_loc5_jointDef);
         this.onPhysJointCreated(_loc5_jointDef);
      }

      public function createPart(param1:Number, param2:Number, param3:Number, param4:Number, param5:*, param6:Boolean) : b2Body
      {
         if(this.destroyed || !param5 || !this.physWorld || !this.physWorld.m_world)
         {
            return null;
         }

         var _loc1_px:Number = param1 * this.flip + this.x;
         var _loc2_py:Number = param2 + this.y;
         var _loc3_rotMult:Number = param3 * this.flip;

         this.bodyDef = new b2BodyDef();
         this.bodyDef.type = b2Body.b2_dynamicBody;
         this.bodyDef.position.x = _loc1_px / PTM_RATIO;
         this.bodyDef.position.y = _loc2_py / PTM_RATIO;
         this.bodyDef.angle = _loc3_rotMult * b2Settings.b2_pi;

         var _loc4_partMC:* = new param5();
         if(!_loc4_partMC)
         {
            return null;
         }

         if(_loc4_partMC.gotoAndStop != null)
         {
            _loc4_partMC.gotoAndStop(this.skin);
         }
         _loc4_partMC.scaleX = this.flip;

         var _loc5_w:Number = Number(_loc4_partMC.width);
         var _loc6_h:Number = Number(_loc4_partMC.height);

         if(!this.fixtureDef)
         {
            this.fixtureDef = new b2FixtureDef();
         }

         if(!param6)
         {
            this.circleShape = new b2CircleShape((_loc5_w * 0.8) * param4 / HALF_PTM_RATIO);
            this.fixtureDef.shape = this.circleShape;
         }
         else
         {
            this.boxShape = new b2PolygonShape();
            this.boxShape.SetAsBox(_loc5_w * 0.8 * param4 / HALF_PTM_RATIO, _loc6_h * 0.8 / HALF_PTM_RATIO);
            this.fixtureDef.shape = this.boxShape;
         }

         this.fixtureDef.density = (!(param5 is PhysBody)) ? 1 : 1.5;
         this.fixtureDef.friction = 0.5;
         this.fixtureDef.restitution = 0.2;
         this.fixtureDef.filter.groupIndex = -1;

         this.bodyDef.userData = _loc4_partMC;
         _loc4_partMC.rotation = _loc3_rotMult * FULL_CIRCLE_DEG;
         _loc4_partMC.x = _loc1_px;
         _loc4_partMC.y = _loc2_py;

         this.body = this.physWorld.m_world.CreateBody(this.bodyDef);
         if(this.body)
         {
            this.body.CreateFixture(this.fixtureDef);
         }

         return this.body;
      }
   }
}