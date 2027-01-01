-- ==========================================
-- 复古羊皮纸地图风格 (微弱浮雕阴影版)
-- ==========================================

-- 1. 【光影与阴影】：让光线微斜，找回纸张的“呼吸感”
NDefines.NGraphics.SUN_HEIGHT = 1000                    -- 太阳高度从1500降到1000，让阴影稍微有一点点长度
NDefines.NGraphics.SUN_INTENSITY = 0.85                 -- 保持柔和的照射强度
-- 核心修改：让光线从正上方改为“微斜”
NDefines.NGraphics.LIGHT_DIRECTION_X = -0.15            -- 侧面X轴微弱倾斜
NDefines.NGraphics.LIGHT_DIRECTION_Y = -0.15            -- 侧面Y轴微弱倾斜
NDefines.NGraphics.LIGHT_DIRECTION_Z = 0.95             -- Z轴稍微降低

-- 核心修改：恢复一点点阴影，但只在拉得非常近时才显示
NDefines.NGraphics.DRAW_SHADOWS_CUTOFF = 150.0          -- 镜头拉远时（>150）完全无阴影，拉近时（<150）有淡淡投影
NDefines.NGraphics.DRAW_SHADOWS_FADE_LENGTH = 50.0      -- 阴影渐隐过渡距离

-- 2. 【泛光与水面】：去油腻，绝对不反光
NDefines.NGraphics.BLOOM_SCALE = 0.0                    
NDefines.NGraphics.BLOOM_WIDTH = 0.0
NDefines.NGraphics.BRIGHT_THRESHOLD = 100.0             -- 极高阈值，彻底防过曝白点
NDefines.NGraphics.SUN_SPECULAR_INTENSITY = 0     -- 海面太阳高光
NDefines.NGraphics.DRAW_REFRACTIONS_CUTOFF = 150      -- 水面折射

-- 3. 【色彩与色调映射】：清理掉会导致泛红的参数
NDefines.NGraphics.TONE_MAP_MIDDLE_GREY = 0.60          -- 提亮中间灰度（原版0.5），让画面泛白褪色
NDefines.NGraphics.TONE_MAP_LUMINANCE_WHITE = 1.0       
NDefines.NGraphics.COUNTRY_COLOR_SATURATION_MODIFIER = 0.65 -- 稍微调高一点饱和度（因为LUT已经压过色了）
NDefines.NGraphics.COUNTRY_COLOR_BRIGHTNESS_MODIFIER = 0.9

-- 4. 【环境光】：改用中性偏暖的灰黄色，不再泛红
NDefines.NGraphics.AMBIENT_LIGHT_POS_Z = { 0.6, 0.58, 0.55 } -- 顶部受光面（暖灰）
NDefines.NGraphics.AMBIENT_LIGHT_NEG_Z = { 0.5, 0.48, 0.45 } -- 底部阴影面（暖灰）

-- 5. 【边界与线条】：保持之前的军事墨线感
NDefines.NGraphics.BORDER_WIDTH = 2.0                   
NDefines.NGraphics.GRADIENT_BORDERS_THICKNESS_COUNTRY_LOW = 6.0 
NDefines.NGraphics.GRADIENT_BORDERS_THICKNESS_COUNTRY_HIGH = 28.0 
NDefines.NGraphics.GRADIENT_BORDERS_CAMERA_DISTANCE_OVERRIDE_COUNTRY = 0.15 
NDefines_Graphics.NGraphics.NAVAL_REGION_ACCESS_AVOID_COLOR = { 1, 1, 0, 0 }   -- 原本是 {1,1,0,0.35}
NDefines_Graphics.NGraphics.NAVAL_REGION_ACCESS_BLOCK_COLOR = { 1, 0, 0, 0 }   -- 原本是 {1,0,0,0.45}

NDefines_Graphics.NGraphics.NAVAL_REGION_FADE_WHEN_FLEET_SELECTED = 1.0
