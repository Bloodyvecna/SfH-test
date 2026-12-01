package
{
   public class Stats_Maps
   {
      private static const WATER_SWAMP_ARGB:uint = 0x666600;
      private static const WATER_CAVE_ARGB:uint = 0x66CCFF;

      public static var mapOrder:Array;

      public function Stats_Maps()
      {
      }

      protected static function onMapsInit() : void
      {
      }

      protected static function onMapResolved(pMapObj:Object) : void
      {
      }

      protected static function onMapOrderBuilt(pOrder:Array) : void
      {
      }

      public static function Init() : void
      {
         mapOrder = ["tut", "foundry", "foundry2", "train", "train2", "plane", "plane2", "swamp", "swamp2", "cave", "cave2"];
         onMapOrderBuilt(mapOrder);
         onMapsInit();
      }

      private static function createMapEntry(
         pId:String,
         pMap:String,
         pBg1:String,
         pBg2:String,
         pSky:String,
         pParticles:String,
         pName:String,
         pDesc:String,
         pPhys:String,
         pExtra:String,
         pOutdoors:Boolean,
         pWater:uint
      ) : Object
      {
         return {
            "id": pId,
            "map": pMap,
            "bg1": pBg1,
            "bg2": pBg2,
            "sky": pSky,
            "particles": pParticles,
            "name": pName,
            "desc": pDesc,
            "phys": pPhys,
            "extra": pExtra,
            "outdoors": pOutdoors,
            "water": pWater
         };
      }

      public static function getMap(param1:String) : Object
      {
         var _loc1_id:String = (param1 != null) ? String(param1) : "";
         var _loc2_mapObj:Object = null;

         switch(_loc1_id)
         {
            case "foundry":
               _loc2_mapObj = createMapEntry(
                  _loc1_id, "foundry", "foundry", "foundryb", "foundry", "foundry",
                  "Foundry", "A large smelting plant that houses a dark secret. Beware the lava down pour.",
                  "", "", false, 0
               );
               break;

            case "foundry2":
               _loc2_mapObj = createMapEntry(
                  _loc1_id, "foundry", "foundry2", "foundryb2", "foundry", "foundry",
                  "Foundry (Night)", "A large smelting plant that houses a dark secret. Beware the lava down pour.",
                  "", "", false, 0
               );
               break;

            case "train":
               _loc2_mapObj = createMapEntry(
                  _loc1_id, "train", "desert", "desertb", "desert", "train",
                  "Speeding Train", "A speeding train carrying a live nuclear missile.",
                  "train", "train", true, 0
               );
               break;

            case "train2":
               _loc2_mapObj = createMapEntry(
                  _loc1_id, "train2", "desert2", "desertb2", "desert2", "",
                  "Dormant Train", "A dormant train carrying a live nuclear missile.",
                  "", "", true, 0
               );
               break;

            case "plane":
               _loc2_mapObj = createMapEntry(
                  _loc1_id, "plane", "clouds", "cloudssmall", "sky", "plane",
                  "Hijack", "A 747 cargo plane that was ambushed and shot down by enemies.",
                  "sky", "plane", true, 0
               );
               break;

            case "plane2":
               _loc2_mapObj = createMapEntry(
                  _loc1_id, "plane", "desert", "desertb", "plane_dusk", "plane",
                  "Hijack (Dawn)", "A 747 cargo plane that was ambushed and shot down by enemies.",
                  "sky", "plane", true, 0
               );
               break;

            case "swamp":
               _loc2_mapObj = createMapEntry(
                  _loc1_id, "swamp", "jungle2", "jungleb2", "sky", "swamp",
                  "Village", "A once thriving village in South East Asia, now completely abandoned.",
                  "", "", true, WATER_SWAMP_ARGB
               );
               break;

            case "swamp2":
               _loc2_mapObj = createMapEntry(
                  _loc1_id, "swamp", "jungle", "jungleb", "night", "swamp",
                  "Village (Night)", "A once thriving village in South East Asia, now completely abandoned.",
                  "", "", true, WATER_SWAMP_ARGB
               );
               break;

            case "cave":
               _loc2_mapObj = createMapEntry(
                  _loc1_id, "cave", "cave", "caveb", "sky", "cave",
                  "Caverns", "A tropical cove outside a secret research facility.",
                  "", "", true, WATER_CAVE_ARGB
               );
               break;

            case "cave2":
               _loc2_mapObj = createMapEntry(
                  _loc1_id, "cave", "cave2", "caveb2", "dusk", "cave",
                  "Caverns (Dusk)", "A tropical cove outside a secret research facility.",
                  "", "", true, WATER_CAVE_ARGB
               );
               break;

            case "tut":
               _loc2_mapObj = createMapEntry(
                  _loc1_id, "tut", "cave", "caveb", "night", "tut",
                  "Facility", "A secret research facility located on an island far off in the ocean.",
                  "", "", false, 0
               );
               break;

            case "dropship":
               _loc2_mapObj = createMapEntry(
                  _loc1_id, "dropship", "clouds2", "cloudssmall2", "sky", "dropship",
                  "Dropship", "A secret research facility located on an island far off in the ocean.",
                  "sky", "plane", true, 0
               );
               break;

            case "missile":
               _loc2_mapObj = createMapEntry(
                  _loc1_id, "missile", "clouds2", "cloudssmall2", "sky", "dropship",
                  "The Nuke", "A secret research facility located on an island far off in the ocean.",
                  "sky", "plane", true, 0
               );
               break;

            case "missile2":
               _loc2_mapObj = createMapEntry(
                  _loc1_id, "missile", "clouds2", "cloudssmall2", "dusk", "dropship",
                  "The Nuke (Dawn)", "A secret research facility located on an island far off in the ocean.",
                  "sky", "plane", true, 0
               );
               break;

            default:
               _loc2_mapObj = {"id": _loc1_id};
               break;
         }

         onMapResolved(_loc2_mapObj);
         return _loc2_mapObj;
      }
   }
}