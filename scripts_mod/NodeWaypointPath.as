package
{
   public class NodeWaypointPath
   {
      public var dist:Number;
      public var nodes:uint;
      public var path:String;

      public function NodeWaypointPath(param1:*, param2:Object)
      {
         super();
         this.path = (param1 != null) ? String(param1) : "";
         this.nodes = this.path.length;
         this.dist = 0;

         if(!param2 || this.nodes < 2 || (UT == null) || (UT.getDist == null))
         {
            return;
         }

         var _loc3_:uint = 0;
         while(_loc3_ < this.nodes - 1)
         {
            var _nA:* = param2[this.path.charAt(_loc3_)];
            var _nB:* = param2[this.path.charAt(_loc3_ + 1)];
            if(_nA && _nB)
            {
               var _segDist:Number = Number(UT.getDist(_nA.x, _nA.y, _nB.x, _nB.y));
               if(!isNaN(_segDist) && isFinite(_segDist))
               {
                  this.dist += _segDist;
               }
            }
            _loc3_++;
         }
      }
   }
}