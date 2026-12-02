package
{
   public class Stats_Guns
   {
      private static const CLASS_BUCKET_COUNT:uint = 6;

      public static var gunOb:Object;
      public static var gunAr:Array;
      public static var classAr:Array;

      public var id:String;
      public var sprite:String;
      public var name:String;
      public var typeName:String;
      public var cost:int;
      public var lvlReq:uint;
      public var shotSound:*;
      public var hitSound:*;
      public var type:uint;
      public var dmg:Number;
      public var force:Number;
      public var bodBreak:Number;
      public var splash:Number;
      public var splashMult:Number;
      public var clipSize:uint;
      public var clipSpare:uint;
      public var range:uint;
      public var recoil:Number;
      public var autoFire:Boolean;
      public var shootDelay:Number;
      public var effShoot:String;
      public var effHit:String;
      public var effShell:String;
      public var effHudBullet:String;
      public var params:Array;
      public var frameIdle:String;
      public var frameFire:String;
      public var frameReload:String;
      public var cls:*;
      public var extra:Object;
      public var desc:String;
      public var xOff:uint;
      public var yOff:int;

      public function Stats_Guns()
      {
         super();
      }

      private static function registerGun(
         pType:uint,
         pId:String,
         pSprite:String,
         pName:String,
         pTypeName:String,
         pCostOverride:int,
         pLvlReq:uint,
         pDmg:Number,
         pForce:Number,
         pBodBreakRaw:Number,
         pSplash:Number,
         pSplashMult:Number,
         pClipSize:uint,
         pClipSpare:uint,
         pRange:uint,
         pRecoil:Number,
         pAutoFire:Boolean,
         pShootDelay:Number,
         pXOff:uint,
         pYOff:int,
         pEffShoot:String,
         pEffHit:String,
         pEffShell:String,
         pEffHudBullet:String,
         pFrameIdle:String,
         pFrameFire:String,
         pFrameReload:String,
         pShotSound:*,
         pHitSound:*,
         pCls:*,
         pParams:*,
         pExtra:*,
         pDesc:String
      ) : void
      {
         var _loc1_:Stats_Guns = new Stats_Guns();
         _loc1_.type = pType;
         _loc1_.id = pId;
         _loc1_.sprite = !pSprite ? pId : pSprite;
         _loc1_.name = !pName ? pId : pName;
         _loc1_.typeName = pTypeName || "";
         _loc1_.lvlReq = pLvlReq;
         _loc1_.dmg = pDmg;
         _loc1_.force = pForce;
         _loc1_.bodBreak = pBodBreakRaw * 0.2;
         _loc1_.splash = pSplash;
         _loc1_.splashMult = pSplashMult;
         _loc1_.clipSize = pClipSize;
         _loc1_.clipSpare = pClipSpare;
         _loc1_.range = pRange;
         _loc1_.recoil = pRecoil;
         _loc1_.autoFire = pAutoFire;
         _loc1_.shootDelay = pShootDelay;
         _loc1_.xOff = pXOff;
         _loc1_.yOff = pYOff;
         _loc1_.effShoot = pEffShoot || "";
         _loc1_.effHit = pEffHit || "";
         _loc1_.effShell = pEffShell || "";
         _loc1_.effHudBullet = pEffHudBullet || "";
         _loc1_.frameIdle = pFrameIdle || "";
         _loc1_.frameFire = pFrameFire || "";
         _loc1_.frameReload = pFrameReload || "";
         _loc1_.shotSound = pShotSound;
         _loc1_.hitSound = pHitSound;
         _loc1_.cls = pCls;
         _loc1_.params = (pParams is Array) ? pParams : [];
         _loc1_.extra = (pExtra != null) ? pExtra : {};
         _loc1_.desc = pDesc || "";

         var _computedCost:int = 0;
         if(pCostOverride > 0)
         {
            _computedCost = pCostOverride;
         }
         else if(Stats_Classes && Stats_Classes.getItemCost != null)
         {
            try
            {
               _computedCost = int(Stats_Classes.getItemCost(pLvlReq));
            }
            catch(e:Error)
            {
               _computedCost = 0;
            }
         }
         _loc1_.cost = _computedCost;

         if(!(gunOb is Object) || gunOb == null)
         {
            gunOb = {};
         }
         if(pId)
         {
            gunOb[pId] = _loc1_;
         }

         if(!(gunAr is Array))
         {
            gunAr = [];
         }
         gunAr.push(_loc1_);

         if(!(classAr is Array))
         {
            classAr = [];
         }
         while(classAr.length <= pType)
         {
            classAr.push([]);
         }
         if(!(classAr[pType] is Array))
         {
            classAr[pType] = [];
         }
         (classAr[pType] as Array).push(_loc1_);

         onGunRegistered(_loc1_, pType);
      }

      public static function Init() : void
      {
         gunOb = {};
         gunAr = [];
         classAr = [];

         var _loc1_:uint = 0;
         while(_loc1_ < CLASS_BUCKET_COUNT)
         {
            classAr.push([]);
            _loc1_++;
         }

         var _loc2_:Array = [true, 3.5, 16777156, 0.3, 1.5, 16777156, 0.6];
         var _loc3_:Array = [false, 3.5, 16777156, 0.3, 1.5, 16777156, 0.6];

         registerGun(0, "USP", "", "", "Pistol", 0, 1, 15, 3, 0, 0, 0, 12, 5, 66, 3, false, 0.25, 8, -8, "smoke", "bulletspark", "pistol", "pistol", "pistol", "pistol", "pistol", S_pistolFire, null, Bullet_Line_Basic, _loc2_, {}, "");
         registerGun(0, "Uzi", "", "", "Machine-Pistol", 0, 3, 6, 3, 0, 0, 0, 18, 4, 40, 7, true, 0.12, 10, -8, "gas_small", "bulletspark", "pistol", "pistol", "mpistol", "mpistol", "mpistol", S_uziFire, null, Bullet_Line_Basic, _loc2_, {}, "");
         registerGun(0, "MP5", "", "", "SMG", 0, 7, 8, 3, 0, 0, 0, 30, 3, 54, 5, true, 0.16, 6, 0, "gas_small", "bulletspark", "pistol", "pistol", "rifle", "rifle", "rifle", S_mp5, null, Bullet_Line_Basic, _loc2_, {}, "");
         registerGun(0, "Beretta", "", "", "Pistol", 0, 9, 21, 3, 0, 0, 0, 12, 5, 66, 3, false, 0.25, 8, -8, "smoke", "bulletspark", "pistol", "pistol", "pistol", "pistol", "pistol", S_uziFire, null, Bullet_Line_Basic, _loc2_, {}, "");
         registerGun(0, "Skorpion", "", "", "Machine-Pistol", 0, 13, 7, 3, 0, 0, 0, 22, 4, 38, 6, true, 0.09, 10, -8, "gas_small", "bulletspark", "pistol", "pistol", "rifle", "rifle", "rifle", S_pistolFire, null, Bullet_Line_Basic, _loc2_, {}, "");
         registerGun(0, "Vector", "", "", "SMG", 0, 15, 9, 3, 0, 0, 0, 32, 3, 50, 5, true, 0.12, 6, 0, "gas_small", "bulletspark", "pistol", "pistol", "rifle", "rifle", "rifle", S_uziFire, null, Bullet_Line_Basic, _loc2_, {}, "");
         registerGun(0, "Socom", "", "", "Pistol", 0, 18, 27, 5, 0, 0, 0, 12, 5, 66, 3, false, 0.25, 8, -8, "smoke", "bulletspark", "pistol", "pistol", "pistol", "pistol", "pistol", S_uziFire, null, Bullet_Line_Basic, _loc2_, {}, "");
         registerGun(0, "Patriot", "", "", "Machine-Pistol", 0, 21, 10, 3, 0, 0, 0, 16, 4, 42, 7, true, 0.12, 10, -8, "gas_small", "bulletspark", "pistol", "pistol", "mpistol", "mpistol", "mpistol", S_pistolFire, null, Bullet_Line_Basic, _loc2_, {}, "");
         registerGun(0, "UMP", "", "", "SMG", 0, 24, 15, 3, 0, 0, 0, 32, 3, 58, 4, true, 0.19, 6, 0, "gas_small", "bulletspark", "pistol", "pistol", "rifle", "rifle", "rifle", S_mp5, null, Bullet_Line_Basic, _loc2_, {}, "");
         registerGun(0, "M1911", "", "", "Pistol", 0, 27, 36, 8, 0, 0, 0, 12, 5, 66, 3, false, 0.25, 8, -8, "smoke", "bulletspark", "pistol", "pistol", "pistol", "pistol", "pistol", S_ar2, null, Bullet_Line_Basic, _loc2_, {}, "");
         registerGun(0, "Glock 18", "Glock 18v", "", "Machine-Pistol", 0, 30, 11, 3, 0, 0, 0, 22, 4, 40, 8, true, 0.1, 10, -8, "gas_small", "bulletspark", "pistol", "pistol", "mpistol", "mpistol", "mpistol", S_uziFire, null, Bullet_Line_Basic, _loc2_, {}, "");
         registerGun(0, "Phantom", "", "", "SMG", 0, 33, 13, 3, 0, 0, 0, 32, 3, 52, 5, true, 0.14, 6, 0, "gas_small", "bulletspark", "pistol", "pistol", "rifle", "rifle", "rifle", S_assaultFire, null, Bullet_Line_Basic, _loc2_, {}, "");
         registerGun(0, "P99", "", "", "Pistol", 0, 35, 42, 10, 0, 0, 0, 12, 5, 66, 3, false, 0.25, 8, -8, "smoke", "bulletspark", "pistol", "pistol", "pistol", "pistol", "pistol", S_uziFire, null, Bullet_Line_Basic, _loc2_, {}, "");
         registerGun(0, "Raffica", "", "", "Machine-Pistol", 0, 37, 14, 3, 0, 0, 0, 18, 4, 42, 7, true, 0.12, 10, -8, "gas_small", "bulletspark", "pistol", "pistol", "mpistol", "mpistol", "mpistol", S_uziFire, null, Bullet_Line_Basic, _loc2_, {}, "");
         registerGun(0, "AKS", "AKS 74", "", "SMG", 0, 39, 18, 3, 0, 0, 0, 32, 3, 56, 4, true, 0.19, 8, 0, "gas_small", "bulletspark", "pistol", "pistol", "rifle", "rifle", "rifle", S_uziFire, null, Bullet_Line_Basic, _loc2_, {}, "");
         registerGun(0, "Desert Eagle", "", "", "Pistol", 0, 41, 58, 15, 0.3, 0, 0, 7, 5, 68, 4, false, 0.3, 8, -8, "smoke", "bulletspark", "pistol", "pistol", "pistol", "pistol", "pistol", S_deagle, null, Bullet_Line_Basic, _loc2_, {}, "Point five-oh.");
         registerGun(0, "RCP 90", "", "", "SMG", 0, 43, 18, 3, 0, 0, 0, 50, 3, 50, 5, true, 0.16, 6, 0, "gas_small", "bulletspark", "pistol", "pistol", "bullpup", "bullpup", "bullpup", S_rifle, null, Bullet_Line_Basic, _loc2_, {}, "");
         registerGun(0, "Cyclone", "", "Cyclone", "Machine-Pistol", 0, 50, 48, 10, 0.3, 40, 0.6, 18, 3, 60, 9, true, 0.22, 10, -8, "gas_small", "explosionSmall", "pistol", "pistol", "mpistol", "mpistol", "mpistol", S_ripperFire, S_rocketExplode, Bullet_Proj_Basic, ["ember", 8, 0.5], {}, "It shoots mini explosives!");

         registerGun(1, "M4", "", "", "Assault Rifle", 0, 1, 10, 3, 0.1, 0, 0, 30, 3, 60, 4, true, 0.15, 10, -1, "gas_small", "bulletspark", "pistol", "arifle", "rifle", "rifle", "rifle", S_ar2, null, Bullet_Line_Basic, _loc2_, {}, "");
         registerGun(1, "Needler", "", "", "Magnum", 0, 2, 30, 3, 0.2, 0, 0, 6, 3, 70, 4, false, 0.28, 10, -8, "smoke", "bulletspark", "pistol", "magnum", "magnum", "magnum", "magnum", S_aug, null, Bullet_Line_Basic, [true, 3.5, 16737792, 0.3, 1.5, 16737792, 0.6], {}, "");
         registerGun(1, "Famas", "", "", "Assault Rifle", 0, 6, 18, 3, 0.1, 0, 0, 30, 3, 78, 2, false, 0.18, 8, -1, "gas_small", "bulletspark", "pistol", "arifle", "bullpup", "bullpup", "bullpup", S_assaultFire, null, Bullet_Line_Basic, _loc2_, {}, "");
         registerGun(1, "Cougar", "", "", "Magnum", 0, 8, 42, 3, 0.2, 0, 0, 6, 3, 60, 4, false, 0.35, 8, -8, "smoke", "bulletspark", "pistol", "magnum", "magnum", "magnum", "magnum", S_sniperFire, null, Bullet_Line_Basic, _loc3_, {}, "");
         registerGun(1, "Scar", "", "", "Assault Rifle", 0, 11, 20, 3, 0.1, 0, 0, 22, 3, 70, 6, true, 0.18, 10, -1, "gas_small", "bulletspark", "pistol", "arifle", "rifle", "rifle", "rifle", S_elite, null, Bullet_Line_Basic, _loc2_, {}, "");
         registerGun(1, "p357", "", "357", "Magnum", 0, 14, 46, 7, 0.2, 0, 0, 6, 3, 64, 2, false, 0.25, 8, -8, "smoke", "bulletspark", "pistol", "magnum", "magnum", "magnum", "magnum", S_sniperFire, null, Bullet_Line_Basic, _loc3_, {}, "");
         registerGun(1, "G36", "", "", "Assault Rifle", 0, 17, 18, 3, 0.1, 0, 0, 30, 3, 60, 5, true, 0.15, 10, -1, "gas_small", "bulletspark", "pistol", "arifle", "rifle", "rifle", "rifle", S_rifle, null, Bullet_Line_Basic, _loc2_, {}, "");
         registerGun(1, "Colt 45", "", "", "Magnum", 0, 20, 58, 10, 0.2, 0, 0, 6, 3, 70, 3, false, 0.35, 8, -8, "smoke", "bulletspark", "pistol", "magnum", "magnum", "magnum", "magnum", S_deagle, null, Bullet_Line_Basic, _loc3_, {}, "");
         registerGun(1, "Dragon", "", "", "Assault Rifle", 0, 23, 30, 3, 0.1, 0, 0, 30, 3, 90, 2, false, 0.18, 10, -1, "gas_small", "bulletspark", "pistol", "arifle", "rifle", "rifle", "rifle", S_elite, null, Bullet_Line_Basic, _loc2_, {}, "");
         registerGun(1, "p44", "", ".44", "Magnum", 0, 26, 67, 10, 0.2, 0, 0, 6, 3, 82, 3, false, 0.4, 10, -8, "smoke", "bulletspark", "pistol", "magnum", "magnum", "magnum", "magnum", S_deagle, null, Bullet_Line_Basic, _loc3_, {}, "");
         registerGun(1, "AK 47", "", "", "Assault Rifle", 0, 29, 24, 3, 0.1, 0, 0, 30, 3, 46, 5, true, 0.15, 10, -1, "gas_small", "bulletspark", "pistol", "arifle", "rifle", "rifle", "rifle", S_ak, null, Bullet_Line_Basic, _loc2_, {}, "");
         registerGun(1, "p500", "", "500", "Magnum", 0, 32, 80, 20, 0.2, 0, 0, 6, 3, 84, 2, false, 0.5, 10, -8, "smoke", "bulletspark", "pistol", "magnum", "magnum", "magnum", "magnum", S_autoshotgunFire, null, Bullet_Line_Basic, _loc3_, {}, "");

         registerGun(2, "Scout", "", "", "Sniper", 0, 1, 60, 3, 0.2, 0, 0, 3, 3, 250, 1, false, 0.6, 15, -1, "smoke", "bulletspark", "sniper", "sniper", "sniper", "sniper", "sniper", S_sniperFire, null, Bullet_Line_Sniper, [true, 3.5, 13421772, 0.3, 1.5, 15658734, 0.6], {"headDmg": 0.4}, "");
         registerGun(2, "Knife", "", "Combat Knife", "Melee", 0, 2, 50, 3, 0.3, 0, 0, 0, 0, 6, 2, false, 0.25, 6, 0, "", "", "", "rocket", "knife", "knife", "knife", S_Whip1, S_Cut3, Bullet_Melee_Basic, [], {"vision": 0.3, "critical": 0.4, "noAmmo": true}, "");
         registerGun(2, "Barrett", "", "", "Sniper", 0, 6, 65, 3, 0.2, 0, 0, 5, 2, 250, 5, false, 0.4, 15, -1, "smoke", "bulletspark", "sniper", "sniper", "sniper", "sniper", "rifle", S_scout, null, Bullet_Line_Sniper, _loc2_, {"vision": 1, "headDmg": 0}, "Very heavy, not best to run around with.");
         registerGun(2, "Bat", "", "", "Melee", 0, 8, 85, 100, 0.3, 0, 0, 0, 0, 8, 2, false, 0.5, 6, 0, "", "", "", "rocket", "sword", "sword", "sword", S_Whip2, S_Blunt2, Bullet_Melee_Basic, [], {"vision": 0.3, "critical": 0, "criticalDmg": 0.5, "noAmmo": true}, "Knock 'em out of the park!");
         registerGun(2, "Jackal", "", "", "Sniper", 0, 11, 70, 3, 0.2, 0, 0, 2, 8, 250, 0, false, 0.3, 15, -1, "smoke", "bulletspark", "sniper", "sniper", "sniper", "sniper", "sniper", S_sniper, null, Bullet_Line_Basic, [false, 2.5, 13421772, 0.3, 1.5, 13421772, 0.6], {"vision": 0.9, "headDmg": 0.3}, "The lightweight Jackal allows for unparalleled accuracy.");
         registerGun(2, "Baton", "", "", "Melee", 0, 14, 65, 3, 0.3, 0, 0, 0, 0, 6, 2, false, 0.25, 6, 0, "", "", "", "rocket", "knife", "knife", "knife", S_Whip1, S_Blunt2, Bullet_Melee_Basic, [], {"vision": 0.3, "critical": 0.2, "criticalDmg": 0.3, "noAmmo": true}, "");
         registerGun(2, "Dragunov", "", "", "Sniper", 0, 17, 90, 3, 0.2, 0, 0, 3, 3, 250, 2, false, 0.6, 15, -1, "smoke", "bulletspark", "sniper", "sniper", "sniper", "sniper", "rifle", S_autoshotgunFire, null, Bullet_Line_Sniper, [true, 3.5, 13421772, 0.3, 1.5, 15658734, 0.6], {"vision": 1, "headDmg": 0.4}, "");
         registerGun(2, "Nine Iron", "", "", "Melee", 0, 20, 110, 100, 0.3, 0, 0, 0, 0, 8, 2, false, 0.5, 6, 0, "", "", "", "rocket", "sword", "sword", "sword", S_Whip2, S_Blunt2, Bullet_Melee_Basic, [], {"vision": 0.3, "critical": 0, "criticalDmg": 0.5, "noAmmo": true}, "FORE!");
         registerGun(2, "Crossbow", "", "", "Sniper", 0, 23, 85, 10, 0.2, 0, 0, 1, 15, 250, 1, false, 0.6, 15, -1, "smoke", "bulletspark", "", "sniper", "sniper", "sniper", "rocket", S_ripperFire, null, Bullet_Line_Basic, [false, 2.5, 6697728, 0.3, 1.5, 6697728, 0.6], {"vision": 1, "headDmg": 1.5}, "Poison tipped bolts are extremely deadly, but can't penetrate body armor properly.");
         registerGun(2, "Machete", "", "", "Melee", 0, 26, 90, 3, 0.3, 0, 0, 0, 0, 6, 2, false, 0.25, 6, 0, "", "", "", "rocket", "knife", "knife", "knife", S_Whip1, S_Cut3, Bullet_Melee_Basic, [], {"vision": 0.3, "critical": 0.3, "criticalDmg": 0.2, "noAmmo": true}, "");
         registerGun(2, "AWP", "", "", "Sniper", 0, 29, 160, 20, 0.2, 0, 0, 1, 5, 250, 2, false, 0.9, 15, -1, "smoke", "bulletspark", "sniper", "sniper", "sniper", "sniper", "rifle", S_scout, null, Bullet_Line_Sniper, _loc2_, {"vision": 1, "headDmg": 0.2}, "");
         registerGun(2, "Katana", "", "", "Melee", 0, 32, 150, 20, 0.7, 0, 0, 0, 0, 8, 2, false, 0.45, 6, 0, "", "", "", "rocket", "sword", "sword", "sword", S_Whip2, S_Cut3, Bullet_Melee_Basic, [], {"vision": 0.3, "critical": 0.4, "criticalDmg": 0.3, "noAmmo": true}, "Extremely sharp. Hold on to your limbs!");

         registerGun(3, "Saw", "", "", "Machine Gun", 0, 1, 11, 3, 0.2, 0, 0, 50, 3, 50, 7, true, 0.13, 10, 10, "gas_small", "bulletspark", "pistol", "machine", "heavy", "heavy", "heavy", S_rifle, null, Bullet_Line_Basic, _loc2_, {}, "");
         registerGun(3, "RPG", "", "", "Explosive", 0, 2, 100, 25, 0.5, 100, 0.7, 1, 5, 60, 7, false, 0.9, 6, 0, "smoke", "explosion", "rocket", "rocket", "rocket", "rocket", "rocket", S_rocketFire, S_rocketExplode, Bullet_Proj_Basic, ["gas_small", 7, 0.5], {}, "");
         registerGun(3, "RPD", "", "", "Machine Gun", 0, 6, 16, 3, 0.2, 0, 0, 50, 3, 62, 6, true, 0.23, 10, 10, "gas_small", "bulletspark", "pistol", "machine", "heavy", "heavy", "heavy", S_ak, null, Bullet_Line_Basic, _loc2_, {}, "");
         registerGun(3, "Thumper", "", "", "Explosive", 0, 8, 80, 20, 0.5, 60, 0.5, 2, 3, 60, 6, false, 0.5, 10, -1, "smoke", "explosionSmall", "rocket", "rocket", "launcher", "launcher", "launcher", S_ripperFire, S_rocketExplode, Bullet_Proj_Bounce, ["grenade", 3, 4, 1.5], {}, "");
         registerGun(3, "AUG HBAR", "", "", "Machine Gun", 0, 11, 18, 10, 0.2, 0, 0, 30, 3, 58, 2, true, 0.18, 10, -1, "gas_small", "bulletspark", "pistol", "machine", "bullpup", "bullpup", "bullpup", S_aug, null, Bullet_Line_Basic, _loc2_, {}, "");
         registerGun(3, "Stinger", "", "", "Explosive", 0, 14, 90, 25, 0.5, 100, 0.7, 1, 5, 70, 3, false, 0.9, 6, 0, "smoke", "explosion", "rocket", "rocket", "rocket", "rocket", "rocket", S_rocketFire, S_rocketExplode, Bullet_Proj_Follow, ["gas_small", 2, 0, 180, 6], {}, "");
         registerGun(3, "First Blood", "", "", "Machine Gun", 0, 17, 17, 3, 0.2, 0, 0, 50, 3, 52, 5, true, 0.1, 10, 10, "gas_small", "bulletspark", "pistol", "machine", "heavy", "heavy", "heavy", S_elite, null, Bullet_Line_Basic, _loc2_, {}, "");
         registerGun(3, "Lawnchair", "", "M-32", "Explosive", 0, 20, 55, 15, 0.3, 50, 0.5, 6, 3, 60, 6, false, 0.4, 10, -4, "smoke", "explosionSmall", "rocket", "rocket", "launcher", "launcher", "sniper", S_ripperFire, S_rocketExplode, Bullet_Proj_Bounce, ["grenade", 3, 4], {}, "");
         registerGun(3, "OICW", "", "", "Machine Gun", 0, 23, 46, 10, 0.2, 0, 0, 14, 3, 68, 5, true, 0.28, 10, -1, "gas_small", "bulletspark", "sniper", "shotgun", "bullpup", "bullpup", "bullpup", S_deagle, null, Bullet_Line_Basic, [true, 4.5, 11202303, 0.3, 2.5, 11202303, 0.6], {}, "An experimental weapon. Slow, but powerful.");
         registerGun(3, "Javelin", "", "", "Explosive", 0, 26, 115, 25, 0.5, 100, 0.7, 1, 3, 80, 2, false, 0.9, 6, 0, "smoke", "explosion", "rocket", "rocket", "rocket", "rocket", "rocket", S_rocketFire, S_rocketExplode, Bullet_Proj_Follow, ["gas_small", 3, 0, 150, 11], {}, "Extremely accurate homing capabilities, but low ammo.");
         registerGun(3, "Mini Gun", "", "", "Machine Gun", 0, 29, 15, 10, 0.2, 0, 0, 100, 1, 42, 9, true, 0.07, 10, 10, "gas_small", "bulletspark", "pistol", "machine", "heavy", "heavy", "heavy", S_mp5, null, Bullet_Line_Basic, _loc2_, {}, "");
         registerGun(3, "Commando", "", "", "Explosive", 0, 32, 100, 25, 0.5, 100, 0.8, 4, 3, 60, 6, false, 0.4, 6, 0, "smoke", "explosion", "rocket", "rocket", "rocket", "rocket", "rocket", S_rocketFire, S_rocketExplode, Bullet_Proj_Basic, ["gas_small", 7, 0.5], {}, "Can carry multiple rockets at once.");

         registerGun(4, "M3", "", "Defriender", "Shotgun", 0, 1, 12, 10, 0.3, 0, 0, 4, 3, 34, 9, false, 0.5, 10, 0, "smoke", "bulletspark", "shotgun", "shotgun", "shotgun", "shotgun", "shotgun", S_shotgunFire, null, Bullet_Line_Basic, _loc2_, {"vision": 0.3, "extraShots": 4}, "");
         registerGun(4, "Riot", "", "", "Shield", 0, 2, 0, 3, 0, 0, 0, 0, 0, 0, 0, false, 1, 6, 0, "smoke", "bulletspark", "pistol", "rocket", "shield", "shield", "shield", null, null, Bullet_Line_Basic, _loc2_, {"reflect": 0.1, "reduce": 0.2, "useSecondary": true, "halfAim": true}, "");
         registerGun(4, "AA 12", "", "", "Shotgun", 0, 6, 10, 10, 0.3, 0, 0, 8, 3, 28, 9, true, 0.25, 10, 0, "smoke", "bulletspark", "shotgun", "shotgun", "shotgun", "shotgun", "rifle", S_autoshotgunFire, null, Bullet_Line_Basic, _loc2_, {"vision": 0.3, "extraShots": 4}, "");
         registerGun(4, "Police", "", "", "Shield", 0, 8, 0, 3, 0, 0, 0, 0, 0, 0, 0, false, 1, 6, 0, "smoke", "bulletspark", "pistol", "rocket", "shield", "shield", "shield", null, null, Bullet_Line_Basic, _loc2_, {"reflect": 0.05, "reduce": 0.3, "useSecondary": true, "halfAim": true}, "");
         registerGun(4, "SPAS 12", "", "", "Shotgun", 0, 11, 15, 10, 0.3, 0, 0, 7, 3, 40, 9, false, 0.5, 10, 0, "smoke", "bulletspark", "shotgun", "shotgun", "shotgun", "shotgun", "shotgun", S_shotgunFire, null, Bullet_Line_Basic, _loc2_, {"vision": 0.3, "extraShots": 4}, "");
         registerGun(4, "Blast", "", "", "Shield", 0, 14, 0, 3, 0, 0, 0, 0, 0, 0, 0, false, 1, 6, 0, "smoke", "bulletspark", "pistol", "rocket", "shield", "shield", "shield", null, null, Bullet_Line_Basic, _loc2_, {"reflect": 0, "reduce": 0.25, "useSecondary": true, "halfAim": true, "resist": 0.3}, "");
         registerGun(4, "Striker", "", "", "Shotgun", 0, 17, 13, 10, 0.3, 0, 0, 12, 3, 30, 9, false, 0.3, 10, 0, "smoke", "bulletspark", "shotgun", "shotgun", "rifle", "rifle", "sniper", S_autoshotgunFire, null, Bullet_Line_Basic, _loc2_, {"vision": 0.3, "extraShots": 4}, "");
         registerGun(4, "Pointy", "", "Buckler", "Shield", 0, 20, 0, 3, 0, 0, 0, 0, 0, 0, 0, false, 1, 6, 0, "smoke", "bulletspark", "pistol", "rocket", "shield", "shield", "shield", null, null, Bullet_Line_Basic, _loc2_, {"reflect": 0, "reduce": 0.2, "useSecondary": true}, "Very lightweight. Allows for great accuracy while blocking.");
         registerGun(4, "Judgement", "", "", "Shotgun", 0, 23, 15, 10, 0.3, 0, 0, 4, 3, 52, 5, false, 0.5, 10, 0, "smoke", "bulletspark", "shotgun", "shotgun", "shotgun", "shotgun", "shotgun", S_sniper, null, Bullet_Line_Basic, _loc2_, {"vision": 0.3, "extraShots": 4}, "They won't be back.");
         registerGun(4, "Meat", "", "", "Shield", 0, 26, 0, 3, 0, 0, 0, 0, 0, 0, 0, false, 1, 6, 0, "smoke", "bulletspark", "pistol", "rocket", "shield", "shield", "shield", null, null, Bullet_Line_Basic, _loc2_, {"reflect": 0}, "Pleased to meat you.");
         registerGun(4, "Omar", "", "", "Shotgun", 0, 29, 25, 10, 0.3, 0, 0, 2, 3, 30, 9, false, 0.1, 10, 0, "smoke", "bulletspark", "shotgun", "shotgun", "launcher", "launcher", "launcher", S_deagle, null, Bullet_Line_Basic, _loc2_, {"vision": 0.3, "extraShots": 4}, "Double barrel means extremely fast firing speed, but only 2 rounds.");
         registerGun(4, "Siegius", "", "", "Shield", 0, 32, 0, 3, 0, 0, 0, 0, 0, 0, 0, false, 1, 6, 0, "smoke", "bulletspark", "pistol", "rocket", "shield", "shield", "shield", null, null, Bullet_Line_Basic, _loc2_, {"reflect": 0.3, "reduce": 0.1, "useSecondary": true, "halfAim": true}, "Provides little defense, but is extremely effective at reflecting attacks.");

         registerGun(5, "poison", "", "Poison", "", 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, false, 1, 0, 0, "", "", "", "", "", "", "", null, null, null, [], {}, "");
         registerGun(5, "curse", "", "Vampire Curse", "", 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, false, 1, 0, 0, "", "", "", "", "", "", "", null, null, null, [], {}, "");
         registerGun(5, "env", "", "Environment", "", 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, false, 1, 0, 0, "", "", "", "", "", "", "", null, null, null, [], {}, "");
         registerGun(5, "env2", "", "Environment", "", 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, false, 1, 0, 0, "", "", "", "", "", "", "", null, null, null, [], {}, "");
         registerGun(5, "env3", "", "Environment", "", 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, false, 1, 0, 0, "", "", "", "", "", "", "", null, null, null, [], {}, "");
         registerGun(5, "heli", "", "Helicopter", "", 0, 1, 18, 3, 0.2, 0, 0, 12, 3, 70, 3, false, 0.3, 0, 0, "gas_small", "gas_small", "pistol", "", "", "", "", S_uziFire, null, Bullet_Line_Basic, _loc3_, {}, "");
         registerGun(5, "airs", "", "Air Strike", "Explosive", 0, 1, 300, 25, 0.8, 140, 1, 3, 3, 300, 6, false, 0.15, 0, 0, "gas_small", "explosion", "rocket", "", "", "", "", null, S_rocketExplode, Bullet_Proj_Basic, ["gas_small", 7, 0.5], {"noAllyDmg": true}, "");
         registerGun(5, "bomb", "", "Martyrdom", "Explosive", 0, 1, 150, 25, 0.4, 100, 1, 2, 3, 60, 6, false, 0.15, 0, 0, "", "explosion", "rocket", "", "", "", "", null, S_rocketExplode, Bullet_Splash, [true], {}, "");
         registerGun(5, "fire", "", "Combustion", "Explosive", 0, 1, 12, 3, 0, 150, 1, 2, 3, 60, 6, false, 0.15, 0, 0, "", "", "", "rocket", "", "", "", null, null, Bullet_Splash, [false], {}, "");
         registerGun(5, "none", "", "No Weapon", "", 0, 1, 9, 3, 0, 150, 1, 0, 0, 60, 6, false, 0.15, 0, 0, "", "", "", "rocket", "", "", "", null, null, Bullet_Splash, [false], {"vision": 0.0001, "noShoot": true}, "");
         registerGun(5, "mine", "", "Bouncing Betty", "", 0, 1, 150, 15, 0.5, 140, 1, 0, 0, 60, 6, false, 0.15, 0, 0, "", "explosion", "rocket", "", "", "", "", null, S_rocketExplode, Bullet_Proj_Mine, [], {}, "");
         registerGun(5, "USP2", "USP", "USP", "Pistol", 0, 1, 15, 3, 0, 0, 0, 1, 0, 66, 3, false, 0.25, 8, -8, "smoke", "bulletspark", "pistol", "pistol", "pistol", "pistol", "pistol", S_pistolFire, null, Bullet_Line_Basic, _loc2_, {"noAmmo": true}, "");
         registerGun(5, "Saw2", "Saw", "Saw", "Machine Gun", 0, 1, 11, 3, 0.2, 0, 0, 50, 100, 50, 7, true, 0.13, 10, 10, "gas_small", "bulletspark", "pistol", "machine", "heavy", "heavy", "heavy", S_rifle, null, Bullet_Line_Basic, _loc2_, {}, "");
         registerGun(5, "Golden Gun", "", "", "Pistol", 0, 1, 500, 20, 0, 0, 0, 1, 15, 70, 0, false, 0.4, 6, 0, "gas_small", "gas_small", "pistol", "pistol", "pistol", "pistol", "pistol", S_sniperFire, null, Bullet_Line_Basic, [false, 3.5, 16750899, 0.3, 1.5, 16764006, 0.6], {}, "");
         registerGun(5, "Butter Knife", "", "", "Melee", 0, 1, 500, 2, 10, 0, 0, 0, 0, 8, 2, false, 0.25, 6, 0, "", "", "", "rocket", "knife", "knife", "knife", S_Whip1, S_Cut3, Bullet_Melee_Basic, [], {"vision": 0.3, "noAmmo": true}, "");

         applyModGunOverrides();
      }

      public static function applyModGunOverrides() : void
      {
      }

      protected static function onGunRegistered(pGun:Stats_Guns, pTypeBucket:uint) : void
      {
      }

      public static function hasGun(param1:String) : Boolean
      {
         return Boolean(gunOb && param1 && gunOb[param1]);
      }

      public static function getGunsByType(param1:uint) : Array
      {
         if(!(classAr is Array) || param1 >= classAr.length || !(classAr[param1] is Array))
         {
            return [];
         }
         return (classAr[param1] as Array).concat();
      }

      public static function getRandPrimary(param1:Object) : String
      {
         var _loc1_bucket:uint = (param1 && param1.soldier != null) ? uint(param1.soldier) : 1;
         if(!(classAr is Array) || _loc1_bucket >= classAr.length || !(classAr[_loc1_bucket] is Array) || (classAr[_loc1_bucket] as Array).length == 0 || !UT || UT.rand == null || UT.irand == null)
         {
            return "none";
         }

         var _loc2_:Array = classAr[_loc1_bucket] as Array;
         var _loc3_:Number = (param1 && param1.level != null) ? Number(param1.level) : 1;
         var _loc4_:int = int(_loc3_ * Number(UT.rand(0.7, 1)) + int(UT.irand(-8, 4)));
         if(_loc4_ < 1)
         {
            _loc4_ = 1;
         }

         var _loc5_:uint = 0;
         var _loc5_max:uint = _loc2_.length - 1;
         while(_loc5_ < _loc5_max && _loc2_[_loc5_] && _loc4_ > uint(_loc2_[_loc5_].lvlReq))
         {
            _loc5_++;
         }
         return _loc2_[_loc5_] ? String(_loc2_[_loc5_].id) : "none";
      }

      public static function getRandSecondary(param1:Object) : String
      {
         if(!(classAr is Array) || classAr.length == 0 || !(classAr[0] is Array) || (classAr[0] as Array).length == 0 || !UT || UT.rand == null || UT.irand == null)
         {
            return "none";
         }

         var _loc2_:Array = classAr[0] as Array;
         var _loc3_:Number = (param1 && param1.level != null) ? Number(param1.level) : 1;
         var _loc4_:int = int(_loc3_ * Number(UT.rand(0.7, 1.1)) + int(UT.irand(-8, 4)));
         if(_loc4_ < 1)
         {
            _loc4_ = 1;
         }

         var _loc5_:uint = 0;
         var _loc5_max:uint = _loc2_.length - 1;
         while(_loc5_ < _loc5_max && _loc2_[_loc5_] && _loc4_ > uint(_loc2_[_loc5_].lvlReq))
         {
            _loc5_++;
         }
         return _loc2_[_loc5_] ? String(_loc2_[_loc5_].id) : "none";
      }

      public static function checkWeapMedal() : void
      {
         if(!SD || !(classAr is Array) || SD.selClass == null || uint(SD.selClass) >= classAr.length || !(classAr[uint(SD.selClass)] is Array) || !(SD.unlocks is Array))
         {
            return;
         }

         var _loc1_:Array = classAr[uint(SD.selClass)] as Array;
         var _loc2_:uint = 0;
         var _loc2_len:uint = _loc1_.length;
         while(_loc2_ < _loc2_len)
         {
            if(_loc1_[_loc2_] && SD.unlocks.indexOf(_loc1_[_loc2_].id) == -1)
            {
               return;
            }
            _loc2_++;
         }
         if(Stats_Achievements && Stats_Achievements.setAchievement != null)
         {
            Stats_Achievements.setAchievement("allguns");
         }
      }
   }
}