package
{
   import Box2D.Collision.Shapes.b2PolygonShape;
   import Box2D.Common.Math.b2Vec2;
   import Box2D.Dynamics.b2Body;
   import Box2D.Dynamics.b2BodyDef;
   import Box2D.Dynamics.b2DebugDraw;
   import Box2D.Dynamics.b2FixtureDef;
   import Box2D.Dynamics.b2World;
   import flash.display.Sprite;

   public class PhysWorld extends Sprite
   {
      private static const PTM_RATIO:Number = 30;
      private static const HALF_PTM_RATIO:Number = 60;
      private static const GRAVITY_Y:Number = 10;
      private static const DEG_TO_RAD:Number = Math.PI / 180;
      private static const RAD_TO_DEG:Number = 180 / Math.PI;
      private static const HEAD_IMPULSE_MAG:Number = 8;
      private static const HEAD_OFFSET_Y:Number = 10;
      private static const SPLASH_OFFSET_Y:Number = 40;

      public var game:Game;
      public var m_world:b2World;
      public var m_velocityIterations:int = 10;
      public var m_positionIterations:int = 10;
      public var m_timeStep:Number = 1 / 30;

      private var body:b2Body;
      private var bodyDef:b2BodyDef;
      private var boxShape:b2PolygonShape;
      private var fixtureDef:b2FixtureDef;

      public var actors:Array;

      public function PhysWorld(param1:Game)
      {
         super();
         this.game = param1;
         this.actors = [];

         this.m_world = new b2World(new b2Vec2(0, GRAVITY_Y), true);
         var _loc1_debugDraw:b2DebugDraw = new b2DebugDraw();
         _loc1_debugDraw.SetSprite(this);
         _loc1_debugDraw.SetDrawScale(PTM_RATIO);
         _loc1_debugDraw.SetFillAlpha(0.3);
         _loc1_debugDraw.SetLineThickness(1);
         _loc1_debugDraw.SetFlags(b2DebugDraw.e_shapeBit | b2DebugDraw.e_jointBit);
         this.m_world.SetDebugDraw(_loc1_debugDraw);

         this.onPhysWorldInit();
      }

      protected function onPhysWorldInit() : void
      {
      }

      protected function onPhysWorldStep() : void
      {
      }

      protected function onPhysWorldDestroy() : void
      {
      }

      protected function onCorpseSpawned(pActor:PhysActor) : void
      {
      }

      public function generateWorld(param1:Array) : void
      {
         if(!param1 || !this.m_world)
         {
            return;
         }

         var _loc1_i:uint = 0;
         var _loc1_len:uint = param1.length;
         while(_loc1_i < _loc1_len)
         {
            var _loc2_box:* = param1[_loc1_i];
            if(_loc2_box)
            {
               var _loc3_rot:Number = Number(_loc2_box.rotation);
               _loc2_box.rotation = 0;

               this.bodyDef = new b2BodyDef();
               this.bodyDef.position.Set(Number(_loc2_box.x) / PTM_RATIO, Number(_loc2_box.y) / PTM_RATIO);
               this.boxShape = new b2PolygonShape();
               this.boxShape.SetAsBox(Number(_loc2_box.width) / HALF_PTM_RATIO, Number(_loc2_box.height) / HALF_PTM_RATIO);
               this.bodyDef.angle = _loc3_rot * DEG_TO_RAD;

               this.fixtureDef = new b2FixtureDef();
               this.fixtureDef.shape = this.boxShape;
               this.fixtureDef.friction = 0.3;
               this.fixtureDef.density = 0;

               this.body = this.m_world.CreateBody(this.bodyDef);
               if(this.body)
               {
                  this.body.CreateFixture(this.fixtureDef);
               }

               _loc2_box.rotation = _loc3_rot;
            }
            _loc1_i++;
         }
      }

      public function createCorpse(param1:Unit, param2:Unit, param3:Stats_Guns, param4:*) : PhysActor
      {
         if(!param1 || !this.actors)
         {
            return null;
         }

         var _loc1_actor:PhysActor = new PhysActor(this, param1, param2, param3, param4);
         this.actors.push(_loc1_actor);

         if(_loc1_actor.impulseAll != null)
         {
            _loc1_actor.impulseAll();
         }

         if(param1.mov && _loc1_actor.impulseBody != null)
         {
            _loc1_actor.impulseBody(new b2Vec2(Number(param1.mov.xVel), Number(param1.mov.yVel)));
         }

         var _loc2_force:Number = (param3 && param3.force != null) ? Number(param3.force) : 0;
         if(MatchSettings && MatchSettings.useMod == "sky9")
         {
            _loc2_force *= 3;
         }

         var _loc3_angle:Number = 0;
         if(_loc2_force)
         {
            if(param3 && param3.splash && param4)
            {
               if(Number(param4.hitX) == Number(param1.x) && Number(param4.hitY) == Number(param1.y))
               {
                  param4.hitY = Number(param4.hitY) + 1;
               }
               _loc3_angle = Number(UT.getRotation(Number(param4.hitX), Number(param4.hitY), Number(param1.x), Number(param1.y) - SPLASH_OFFSET_Y));
            }
            else if(param2)
            {
               if(Number(param2.x) == Number(param1.x) && Number(param2.y) == Number(param1.y))
               {
                  param1.y = Number(param1.y) - 2;
               }
               _loc3_angle = Number(UT.getRotation(Number(param2.x), Number(param2.y), Number(param1.x), Number(param1.y)));
            }

            if(_loc1_actor.impulseBody != null)
            {
               _loc1_actor.impulseBody(new b2Vec2(Number(UT.xMoveToRot(_loc3_angle, _loc2_force)), Number(UT.yMoveToRot(_loc3_angle, _loc2_force))));
            }
         }

         if(param4 && param4.headMult && param2)
         {
            if(Number(param2.x) == Number(param1.x) && Number(param2.y) == Number(param1.y) - HEAD_OFFSET_Y)
            {
               param1.y = Number(param1.y) - 1;
            }
            _loc3_angle = Number(UT.getRotation(Number(param2.x), Number(param2.y), Number(param1.x), Number(param1.y) - HEAD_OFFSET_Y));
            if(_loc1_actor.impulseHead != null)
            {
               _loc1_actor.impulseHead(new b2Vec2(Number(UT.xMoveToRot(_loc3_angle, HEAD_IMPULSE_MAG)), Number(UT.yMoveToRot(_loc3_angle, HEAD_IMPULSE_MAG))));
            }
         }

         this.onCorpseSpawned(_loc1_actor);
         return _loc1_actor;
      }

      public function hitCorpse(param1:PhysActor, param2:Unit, param3:Stats_Guns, param4:*) : void
      {
         if(!param1 || !param1.rdBody || !param1.rdBody.GetDefinition)
         {
            return;
         }

         var _loc1_def:* = param1.rdBody.GetDefinition();
         var _loc2_userData:* = _loc1_def ? _loc1_def.userData : null;
         if(!_loc2_userData)
         {
            return;
         }

         if(param1.impulseAll != null)
         {
            param1.impulseAll(null, -0.5, 0.5);
         }

         var _loc3_force:Number = (param3 && param3.force != null) ? Number(param3.force) : 0;
         if(MatchSettings && MatchSettings.useMod == "sky9")
         {
            _loc3_force *= 1.5;
         }

         if(_loc3_force)
         {
            var _loc4_angle:Number = 0;
            if(!param3 || !param3.splash)
            {
               if(!param2)
               {
                  return;
               }
               if(Number(param2.x) == Number(_loc2_userData.x) && Number(param2.y) == Number(_loc2_userData.y))
               {
                  _loc2_userData.y = Number(_loc2_userData.y) - 1;
               }
               _loc4_angle = Number(UT.getRotation(Number(param2.x), Number(param2.y), Number(_loc2_userData.x), Number(_loc2_userData.y)));
            }
            else
            {
               if(!param4)
               {
                  return;
               }
               if(Number(param4.hitX) == Number(_loc2_userData.x) && Number(param4.hitY) == Number(_loc2_userData.y))
               {
                  param4.hitY = Number(param4.hitY) + 1;
               }
               _loc4_angle = Number(UT.getRotation(Number(param4.hitX), Number(param4.hitY), Number(_loc2_userData.x), Number(_loc2_userData.y) - SPLASH_OFFSET_Y));
            }

            if(param1.impulseBody != null)
            {
               param1.impulseBody(new b2Vec2(Number(UT.xMoveToRot(_loc4_angle, _loc3_force)), Number(UT.yMoveToRot(_loc4_angle, _loc3_force))));
            }
         }
      }

      private function syncWorldBodies() : void
      {
         if(!this.m_world || !this.m_world.GetBodyList)
         {
            return;
         }

         var _loc1_body:b2Body = this.m_world.GetBodyList();
         while(_loc1_body)
         {
            var _loc2_userData:* = (_loc1_body.GetUserData != null) ? _loc1_body.GetUserData() : null;
            if(_loc2_userData is Sprite)
            {
               var _loc3_sprite:Sprite = _loc2_userData as Sprite;
               var _loc4_pos:b2Vec2 = (_loc1_body.GetPosition != null) ? _loc1_body.GetPosition() : null;
               if(_loc3_sprite && _loc4_pos)
               {
                  _loc3_sprite.x = Number(_loc4_pos.x) * PTM_RATIO;
                  _loc3_sprite.y = Number(_loc4_pos.y) * PTM_RATIO;
                  _loc3_sprite.rotation = Number(_loc1_body.GetAngle()) * RAD_TO_DEG;
               }
            }
            _loc1_body = (_loc1_body.GetNext != null) ? _loc1_body.GetNext() : null;
         }
      }

      private function updateActors() : void
      {
         if(!this.actors)
         {
            return;
         }

         var _loc1_i:int = 0;
         var _loc2_len:int = this.actors.length;
         while(_loc1_i < _loc2_len)
         {
            var _loc3_actor:* = this.actors[_loc1_i];
            if(_loc3_actor && _loc3_actor.EnterFrame != null)
            {
               _loc3_actor.EnterFrame();
            }
            _loc1_i++;
         }

         var _loc4_idx:int = this.actors.length - 1;
         while(_loc4_idx >= 0)
         {
            var _loc5_rem:* = this.actors[_loc4_idx];
            if(!_loc5_rem || _loc5_rem.remove)
            {
               this.actors.splice(_loc4_idx, 1);
            }
            _loc4_idx--;
         }
      }

      public function EnterFrame() : void
      {
         if(this.m_world && this.m_world.Step != null)
         {
            this.m_world.Step(this.m_timeStep, this.m_velocityIterations, this.m_positionIterations);
            this.syncWorldBodies();
         }

         this.updateActors();
         this.onPhysWorldStep();
      }

      public function destroy() : void
      {
         this.onPhysWorldDestroy();
         if(this.actors)
         {
            var _loc1_i:int = this.actors.length - 1;
            while(_loc1_i >= 0)
            {
               var _loc2_actor:PhysActor = this.actors[_loc1_i] as PhysActor;
               if(_loc2_actor && _loc2_actor.destroy != null)
               {
                  _loc2_actor.destroy();
               }
               _loc1_i--;
            }
            this.actors.length = 0;
         }
         this.body = null;
         this.bodyDef = null;
         this.boxShape = null;
         this.fixtureDef = null;
         this.m_world = null;
      }
   }
}