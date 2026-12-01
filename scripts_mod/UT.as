package
{
   import flash.geom.Point;
   import flash.text.TextField;
   import flash.utils.getDefinitionByName;

   public class UT
   {
      public function UT()
      {
         super();
      }

      protected static function onUtError(pContext:String, pDetail:String = "") : void
      {
      }

      public static function rotateDirection(param1:Number, param2:Number) : int
      {
         return fixRotation(param2 - param1) <= 0 ? -1 : 1;
      }

      public static function fixRotation(param1:Number) : Number
      {
         var _loc2_angle:Number = (param1 + 180) % 360;
         if(_loc2_angle < 0)
         {
            _loc2_angle += 360;
         }
         return _loc2_angle - 180;
      }

      public static function fixRotation360(param1:Number) : Number
      {
         var _loc2_angle:Number = param1 % 360;
         if(_loc2_angle < 0)
         {
            _loc2_angle += 360;
         }
         return _loc2_angle;
      }

      public static function rotateDistance(param1:Number, param2:Number) : Number
      {
         return fixRotation(param2 - param1);
      }

      public static function getDist(param1:Number, param2:Number, param3:Number, param4:Number) : Number
      {
         var _loc5_:Number = param1 - param3;
         var _loc6_:Number = param2 - param4;
         return Math.sqrt(_loc5_ * _loc5_ + _loc6_ * _loc6_);
      }

      public static function getRotation(param1:Number, param2:Number, param3:Number, param4:Number) : Number
      {
         var _loc5_:Number = param1 - param3;
         var _loc6_:Number = param2 - param4;
         var _loc7_:Number = Math.sqrt(_loc5_ * _loc5_ + _loc6_ * _loc6_);
         if(_loc7_ == 0)
         {
            return fixRotation(-90);
         }
         var _loc8_:Number = (_loc6_ >= 0) ? Math.acos(_loc5_ / _loc7_) : (Math.PI * 2 - Math.acos(_loc5_ / _loc7_));
         return fixRotation(_loc8_ * 180 / Math.PI - 90);
      }

      public static function randLinePoint(param1:Number, param2:Number, param3:Number, param4:Number) : Point
      {
         var _loc5_:Point = new Point();
         _loc5_.x = rand(param1, param3);
         var _loc6_dx:Number = param3 - param1;
         _loc5_.y = (_loc6_dx != 0) ? (param2 + (_loc5_.x - param1) / _loc6_dx * (param4 - param2)) : param2;
         return _loc5_;
      }

      public static function rand(param1:Number, param2:Number) : Number
      {
         return Math.random() * (param2 - param1) + param1;
      }

      public static function irand(param1:int, param2:int) : int
      {
         if(param2 < param1)
         {
            var _loc3_tmp:int = param1;
            param1 = param2;
            param2 = _loc3_tmp;
         }
         return param1 + int(Math.random() * (param2 - param1 + 1));
      }

      public static function getOrdinal(param1:uint) : String
      {
         var _loc2_:String = "th";
         var _loc3_mod100:uint = param1 % 100;
         if(_loc3_mod100 <= 10 || _loc3_mod100 >= 14)
         {
            switch(param1 % 10)
            {
               case 1:
                  _loc2_ = "st";
                  break;
               case 2:
                  _loc2_ = "nd";
                  break;
               case 3:
                  _loc2_ = "rd";
                  break;
               default:
                  _loc2_ = "th";
                  break;
            }
         }
         return String(param1) + _loc2_;
      }

      public static function fixFloat(param1:Number) : Number
      {
         return int(Math.round(param1 * 10)) / 10;
      }

      public static function getRatio(param1:int, param2:int) : String
      {
         if((!param1 && !param2) || param1 == param2)
         {
            return "1 : 1";
         }
         if(param1 != 0 && !param2)
         {
            return String(param1) + " : 0";
         }
         if(!param1 && param2 != 0)
         {
            return "0 : " + String(param2);
         }
         if(param1 < param2)
         {
            return "1 : " + String(Math.round(param2 / param1 * 100) / 100);
         }
         return String(Math.round(param1 / param2 * 100) / 100) + " : 1";
      }

      public static function inBox(param1:Number, param2:Number, param3:Number, param4:Number, param5:Number, param6:Number) : Boolean
      {
         var _loc7_minX:Number = Math.min(param3, param3 + param5);
         var _loc8_maxX:Number = Math.max(param3, param3 + param5);
         var _loc9_minY:Number = Math.min(param4, param4 + param6);
         var _loc10_maxY:Number = Math.max(param4, param4 + param6);
         return param1 > _loc7_minX && param1 < _loc8_maxX && param2 > _loc9_minY && param2 < _loc10_maxY;
      }

      public static function xMoveToRot(param1:Number, param2:Number) : Number
      {
         if(param1 == 0 || param1 == 180 || param1 == -180)
         {
            return 0;
         }
         return Math.sin(param1 * (Math.PI / 180)) * param2;
      }

      public static function yMoveToRot(param1:Number, param2:Number) : Number
      {
         if(param1 == 90 || param1 == -90)
         {
            return 0;
         }
         return Math.cos(param1 * (Math.PI / 180)) * -param2;
      }

      public static function randEl(param1:Array) : *
      {
         if(!param1 || param1.length == 0)
         {
            return undefined;
         }
         var _loc2_idx:uint = uint(Math.random() * param1.length);
         if(_loc2_idx >= param1.length)
         {
            _loc2_idx = uint(param1.length - 1);
         }
         return param1[_loc2_idx];
      }

      public static function getPosNegSign(param1:*) : int
      {
         return (Number(param1) < 0) ? -1 : 1;
      }

      public static function wordWrap(param1:String, param2:TextField) : String
      {
         if(!param2 || param1 == null)
         {
            return (param1 != null) ? param1 : "";
         }
         param2.text = param1;
         var _loc3_:uint = 0;
         var _loc4_:uint = 0;
         var _loc5_lines:int = param2.numLines - 1;
         while(_loc4_ < _loc5_lines)
         {
            _loc3_ += uint(param2.getLineLength(int(_loc4_)));
            var _loc6_pos:int = int(_loc3_ + _loc4_);
            if(_loc6_pos >= 0 && _loc6_pos <= param1.length)
            {
               param1 = param1.substring(0, _loc6_pos) + "\n" + param1.substring(_loc6_pos);
            }
            _loc4_++;
         }
         param2.text = "";
         return param1;
      }

      public static function rotBounceOff(param1:Number, param2:Number, param3:Number, param4:Number, param5:Number) : Number
      {
         var _loc6_:Number = getRotation(param2, param3, param4, param5);
         var _loc7_:Number = fixRotation(param1 - _loc6_);
         return fixRotation(param1 - _loc7_ + 180);
      }

      public static function getSideFacing(param1:Number) : String
      {
         param1 = fixRotation(param1);
         if(param1 >= -45 && param1 <= 45)
         {
            return "up";
         }
         if(param1 >= -135 && param1 < -45)
         {
            return "left";
         }
         if(param1 > 45 && param1 <= 135)
         {
            return "right";
         }
         return "down";
      }

      public static function getTimeString(param1:uint, param2:Boolean) : String
      {
         var _loc3_:uint = uint((param1 / 30) % 60);
         var _loc4_:uint = uint((param1 / 30) / 60);
         var _loc5_mins:String = (param2 && _loc4_ < 10) ? ("0" + String(_loc4_)) : String(_loc4_);
         var _loc6_secs:String = (_loc3_ >= 10) ? String(_loc3_) : ("0" + String(_loc3_));
         return _loc5_mins + ":" + _loc6_secs;
      }

      public static function replaceString(param1:String, param2:String, param3:String = "") : String
      {
         if(param1 == null || !param2)
         {
            return (param1 != null) ? param1 : "";
         }
         var _loc4_rep:String = (param3 != null) ? param3 : "";
         while(param1.indexOf(param2) != -1)
         {
            param1 = param1.split(param2).join(_loc4_rep);
         }
         return param1;
      }

      public static function mergeObject(param1:Object, param2:Object) : void
      {
         if(!param1 || !param2)
         {
            return;
         }
         var _loc3_:String = null;
         for(_loc3_ in param2)
         {
            param1[_loc3_] = param2[_loc3_];
         }
      }

      public static function cloneObject(param1:Object) : Object
      {
         var _loc2_:Object = {};
         if(!param1)
         {
            return _loc2_;
         }
         var _loc3_:String = null;
         for(_loc3_ in param1)
         {
            _loc2_[_loc3_] = param1[_loc3_];
         }
         return _loc2_;
      }

      public static function addNumCommas(param1:uint) : String
      {
         var _loc2_:String = String(param1);
         var _loc3_:int = int(_loc2_.length) - 3;
         while(_loc3_ > 0)
         {
            _loc2_ = _loc2_.substring(0, _loc3_) + "," + _loc2_.substring(_loc3_);
            _loc3_ -= 3;
         }
         return _loc2_;
      }

      public static function getEl(param1:uint, param2:Array) : *
      {
         if(!param2 || param1 >= param2.length)
         {
            return undefined;
         }
         return param2[param1];
      }

      public static function getNextEl(param1:*, param2:Boolean, param3:Array) : *
      {
         if(!param3 || param3.length == 0)
         {
            return undefined;
         }
         var _loc4_:int = param3.indexOf(param1);
         if(_loc4_ == -1)
         {
            _loc4_ = param2 ? 0 : (param3.length - 1);
            return param3[_loc4_];
         }
         _loc4_ = _loc4_ + (!param2 ? -1 : 1);
         if(_loc4_ >= param3.length)
         {
            _loc4_ = 0;
         }
         if(_loc4_ < 0)
         {
            _loc4_ = param3.length - 1;
         }
         return param3[_loc4_];
      }

      public static function roundToDecimal(param1:Number, param2:uint) : Number
      {
         var _loc3_:Number = Math.pow(10, param2);
         return Math.round(param1 * _loc3_) / _loc3_;
      }

      public static function getPythagorean(param1:Number, param2:Number) : Number
      {
         return Math.sqrt(param1 * param1 + param2 * param2);
      }

      public static function coinFlip(param1:*, param2:*) : *
      {
         return (Math.random() >= 0.5) ? param2 : param1;
      }

      public static function stringToClass(param1:String) : Class
      {
         if(!param1)
         {
            return null;
         }
         try
         {
            return getDefinitionByName(param1) as Class;
         }
         catch(e:Error)
         {
            onUtError("stringToClass", param1);
         }
         return null;
      }
   }
}