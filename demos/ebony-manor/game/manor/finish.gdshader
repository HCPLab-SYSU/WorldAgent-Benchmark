shader_type spatial;
render_mode cull_disabled, diffuse_burley, specular_schlick_ggx;
uniform sampler2D swatches : source_color,filter_linear_mipmap_anisotropic,repeat_disable;
uniform sampler2D baked : filter_linear_mipmap,repeat_disable;
uniform bool outdoors=false;
uniform float light_level=1.;
uniform float day=.67;
uniform float firelight=1.;
uniform float glow=1.;
uniform bool ground=false;
// Cut only foreground joinery that actually projects over a tracked actor.
// Current player location, camera axis and footprint are in world metres.
uniform vec3 focus_mark=vec3(0.);
uniform vec3 sight_line=vec3(0.);
uniform int leaf=0;
uniform float openness=0.;
uniform float half_width=1.;
uniform vec3 door_center;
varying flat int id;
varying vec3 tone;
varying vec3 wp;
varying vec3 wn;
varying vec3 rest;

// 纯色件沿用工坊色板，顶点阶段识别一次。图集编号和源网格保持不变。
const int ENAMEL = 101;
const int COPPER = 102;
const int STEEL = 103;
const int CLOTH = 104;
const int STONE = 105;
const int HIDE = 106;

int finish_for(vec3 color){
	int c=int(dot(floor(color*255.+.5),vec3(65536.,256.,1.)));
	if(c==0x1c6159 || c==0x1a5148 || c==0x307062 || c==0x203639 || c==0xa32e22 || c==0xdb5030)return ENAMEL;
	if(c==0xb66339 || c==0x946334 || c==0xd4a156 || c==0xf5cf83)return COPPER;
	if(c==0x869492 || c==0xb5bbaf || c==0x363b46 || c==0x242b35 || c==0x141b26)return STEEL;
	if(c==0x255765 || c==0x843e44 || c==0xae7542 || c==0x355141 || c==0x69425c
		|| c==0x781f32 || c==0x832b37 || c==0xffebc6 || c==0xebe1c6)return CLOTH;
	if(c==0xd5bd9c || c==0xf5e0bd || c==0xaa8f79 || c==0xaba6a1 || c==0xc9b69e || c==0xe5d4bf)return STONE;
	if(c==0x9c502e || c==0x44252b)return HIDE;
	return 255;
}

float hash(vec2 p) {
	vec3 d = fract(vec3(p.xyx)*vec3(.1031,.1030,.0973));
	d += dot(d,d.yzx+33.33);
	return fract((d.x+d.y)*d.z);
}
float noise(vec2 p){
	vec2 i=floor(p);
	vec2 f=fract(p);
	f=f*f*(3.-2.*f);
	return mix(mix(hash(i),hash(i+vec2(1.,0.)),f.x),mix(hash(i+vec2(0.,1.)),hash(i+1.),f.x),f.y);
}
vec3 plate(int slot,vec2 q){
	vec2 cell=vec2(float(slot%8),float(slot/8));
	vec2 factor=vec2(495.)/vec2(4096.,2560.);
	vec2 u=vec2(q.x,1.-q.y);
	vec2 a=dFdx(u)*factor;
	vec2 b=dFdy(u)*factor;
	float g=max(1.,max(length(a),length(b))*222.);
	return textureGrad(swatches,cell/vec2(8.,5.)+vec2(8.5)/vec2(4096.,2560.)+fract(u)*factor,a/g,b/g).rgb;
}
// 暖房的北端贴着西翼二层，南端靠机房斜屋面。按视线与邻楼的交点
// 估算磨砂玻璃后的明暗轮廓，云层则只跟随世界方向，跨窗格连续。
vec3 winter_sky(vec3 pos, vec3 ray, float daylight){
	float height=clamp(ray.y,0.,1.);
	vec2 cloud=ray.xz/(.43+height)*vec2(3.8,6.3);
	float bank=noise(cloud+8.6)*.57+noise(cloud*2.53)*.29+noise(cloud*6.24)*.14;
	float cover=smoothstep(.29,.76,bank);
	vec3 sky=mix(vec3(.39,.63,.98),vec3(.096,.276,.612),height);
	sky=mix(sky,vec3(.88,1.07,1.36),cover*.83);
	// 与室内平行光同向，阴云中仅透出宽而柔和的日晕。
	float halo=max(0.,dot(ray,vec3(-.867,.469,-.168)));
	sky+=vec3(.65,.55,.36)*pow(halo,24.)*(1.-.72*cover);
	sky*=mix(vec3(.043,.074,.148),vec3(1.),daylight);
	sky+=vec3(.253,.095,.038)*4.*daylight*(1.-daylight)*(1.-height);
	if(ray.z<-.001){
		vec2 wall=pos.xy+ray.xy*((pos.z-10.05)/-ray.z);
		float dx=abs(wall.x+13.);
		float roof=8.924+max(0.,2.5-.43*dx);
		float shade=(1.-smoothstep(6.18,6.79,dx))*(1.-smoothstep(roof-.37,roof+.37,wall.y));
		// 四扇拱窗透过积霜，只留下模糊的退晕和灯影。
		float u=min(min(abs(wall.x+16.556),abs(wall.x+13.807)),min(abs(wall.x+11.121),abs(wall.x+8.443)));
		float arch=length(vec2(u,max(wall.y-6.92,0.)));
		float lamp=(1.-smoothstep(.43,1.1,arch))*smoothstep(4.35,4.88,wall.y);
		vec3 stone=mix(vec3(.011,.022,.048),vec3(.098,.18,.291),daylight);
		stone+=lamp*mix(vec3(.026,.051,.068),vec3(.42,.214,.08),light_level*(1.-.68*daylight));
		sky=mix(sky,stone,shade*.93);
	}else if(ray.z>.001){
		vec2 roof=pos.xy+ray.xy*((17.18-pos.z)/ray.z);
		float shade=(1.-smoothstep(4.53,5.14,abs(roof.x+14.5)))*(1.-smoothstep(5.12,5.71,roof.y));
		sky*=1.-.64*shade;
	}
	return sky;
}
void vertex(){
	tone=pow(max(CUSTOM0.rgb,vec3(.002)),vec3(2.19));
	id=int(floor(CUSTOM0.w*255.+.5));
	if(id==255)id=finish_for(CUSTOM0.rgb);
	// 开合的门扇和旋转的飞轮均从建模坐标取样。
	rest=VERTEX;
	// 两扇木门分别滑进门套。木雕、门环和门板保持相同的位移。
	if(leaf>0){
		float t=openness*(half_width+.014);
		if(leaf==1){VERTEX.x+=sign(VERTEX.x-door_center.x)*t;}
		else{VERTEX.z+=sign(VERTEX.z-door_center.z)*t;}
	}
	wp=(MODEL_MATRIX*vec4(VERTEX,1.)).xyz;
	wn=normalize(MODEL_NORMAL_MATRIX*NORMAL);
}
void fragment(){
	vec3 dx=dFdx(VERTEX);
	vec3 dy=dFdy(VERTEX);
	float footprint=sqrt(max(dot(dx,dx),dot(dy,dy)));
	if(dot(sight_line,sight_line)>.5 && wp.y>.11) {
		vec3 rel=wp-focus_mark;
		float forward=dot(rel,sight_line);
		if(forward>.348) {
			float norm=max(.08,length(sight_line.xz));
			float side=dot(rel.xz,vec2(sight_line.z,-sight_line.x))/norm;
			float height=(rel.y-forward*sight_line.y)/norm;
			float r=length(vec2(side,max(0.,abs(height)-.601*norm)));
			float veil=smoothstep(.422,.879,r);
			float screen=fract(52.982*fract(dot(FRAGCOORD.xy,vec2(.06711056,.00583715))));
			if(veil<.999 && screen>.973*veil+.027)discard;
		}
	}
	if(leaf>0 && openness>.001){
		float dist=leaf==1?abs(wp.x-door_center.x):abs(wp.z-door_center.z);
		if(dist>half_width+.001)discard;
	}
	vec3 n=normalize(wn);
	if(!FRONT_FACING){NORMAL=-NORMAL;n=-n;}
	vec3 base=tone;
	float rough=.571;
	float metal=.0;
	float fres=.36;
	vec3 emit=vec3(0.);
	// 一个像素覆盖的实际长度决定细节层级，斜视地面也会提前滤掉细纹。
	float detail=1.-smoothstep(.003,.012,footprint);
	float fine=1.-smoothstep(.001,.0045,footprint);
	float relief=0.;
	vec2 p=rest.xy+rest.z*vec2(.613,-.837);
	vec2 plane=abs(n.y)>.7?rest.xz:vec2(rest.x+rest.z,rest.y);
	int slot=id;
	if(id>=38 && id<=41)slot=id-6;
	if(id==35)slot=15;
	if(slot<32 || (id>=38 && id<=41)){
		vec3 paint=plate(slot,UV);
		float value=dot(paint,vec3(.33,.56,.11));
		if(id>=4 && id<=7){
			paint=mix(paint,vec3(.15,.122,.098),.092);
			rough=.812;
		}
		if(id<=3){rough=.865;fres=.132;}
		if(id==8||id==9){rough=.47-.12*value;fres=.279;paint*=1.07;relief=.00069*value;}
		if(id==12||id==38){
			float polish=noise(rest.xz*vec2(3.1,6.3))-.5;
			rough=.36+.116*polish-.046*value;
			fres=.394;
			relief=.00042*value;
		}
		if(id==10){
			rough=.414;
			paint=mix(paint,vec3(.231,.068,.026),.273);
		}
		if(id==13){
			// 砖缝和石块的明度差本身就是低频起伏，避免额外采样图集。
			rough=.87-.13*value;
			fres=.235;
			relief=.0026*value;
		}
		if(id==39){rough=.391;}
		if(id==10 || id==39){
			vec2 grain=abs(n.y)>.7?rest.zx:plane;
			float pores=(noise(grain*vec2(177.,9.2))-.5)*fine;
			float varnish=(noise(grain*vec2(23.,1.7))-.5)*detail;
			paint*=1.+.147*pores+.071*varnish;
			rough+=.105*varnish+.09*pores-.102*value;
			relief=(id==39?.00215:.00066)*value+.00026*pores;
		}
		if(id==40){rough=.17;}
		if(id==41||id==35){
			float daylight=.127+day*.78;
			emit=paint*(daylight+.21*light_level)+vec3(.009,.027,.059)*daylight;
			paint*=.315; rough=.31;
		}
		base*=paint;
	}else if(id==32 || id==37){
		float power=light_level*(id==37?mix(.83,.31,day):1.);
		emit=vec3(2.94,1.954,.943)*power*tone;
		base*=.45;
		rough=.263;
	}else if(id==33){
		vec3 twilight=mix(vec3(.025,.078,.148),vec3(.186,.424,.67),day);
		vec3 warm=vec3(1.71,.799,.261)*(.60+.49*noise(floor(wp.xz*vec2(.53,.61))));
		float d=.81+.24*UV.y+.08*noise(UV*4.);
		emit=(outdoors?mix(twilight*.28,warm,light_level*(1.0-.715*day)):twilight*1.63)*d;
		base=vec3(.014,.033,.06); rough=.23;
	}else if(id==42){
		// 仅暖房内拱使用 42。霜花固定在玻璃上，回放、倒放共用同一组光照参数。
		vec3 ray=-normalize(mat3(INV_VIEW_MATRIX)*VIEW);
		float daylight=smoothstep(.075,1.,day);
		vec3 sky=winter_sky(wp,ray,daylight);
		vec2 rim=min(UV,1.-UV);
		bool end=abs(n.x)>.9;
		vec2 border=rim*(end?vec2(.47,1.52):vec2(1.097,.517));
		if(end)border.y=min(border.y,abs(wp.y-4.615));
		float edge=min(border.x,border.y);
		vec2 glass=end?wp.zy:vec2(wp.x,wp.z);
		float rime=noise(glass*8.2);
		float vein=noise(glass*34.+rime*2.);
		float grain=(noise(glass*126.)-.5)*detail;
		float fleck=.58*rime+.42*vein+.36*grain;
		float bank=(1.-smoothstep(3.77,4.41,wp.y))*(end?.23:.57);
		float ice=1.-smoothstep(.01,.11,edge-.157*(fleck-.46)-bank*.107);
		ice=clamp(ice*(.22+.62*fleck)+bank*(.45+.34*vein),0.,1.);
		float glancing=1.-abs(dot(n,ray));
		vec3 glow_ice=mix(vec3(.061,.115,.197),vec3(1.23,1.54,1.8),daylight);
		emit=mix(sky,glow_ice*(.75+.41*fleck),ice);
		emit+=vec3(.125,.065,.025)*light_level*(.11+glancing*glancing+ice*.19);
		emit*=.57+.43*smoothstep(.01,.063,edge);
		base=vec3(.029,.049,.073)+ice*vec3(.149,.182,.207);
		fres=.38;
		rough=.186+ice*.455;
		relief=.00058*ice*(vein+.68*grain);
	}else if(id==34){
		base*=.17;
		emit=vec3(3.732,.682,.119)*tone*firelight;
	}else if(id==36){
		float f=noise(wp.xz*.55+wp.y);
		base*=mix(vec3(.53,.624,.755),vec3(.941,.972,1.),f);
		float drift=(noise(rest.xz*vec2(3.4,12.)+rest.y*4.+f*2.)-.5)*(1.-smoothstep(.016,.049,footprint));
		float crystals=(noise(p*94.)-.5)*fine;
		base*=1.+.112*drift+.09*crystals;
		relief=.0038*drift+.00051*crystals;
		fres=.15;rough=.82-.098*crystals;
	}else if(id==ENAMEL || id==HIDE){
		// 漆面微小的橘皮起伏，低频变化沿铸件连续，不沿三角形或贴图边界重复。
		float cast=(noise(p*16.8)-.5)*detail;
		float stipple=(noise(p*190.)-.5)*fine;
		base*=1.+.167*cast+.138*stipple;
		rough=(id==HIDE?.52:.344)+.129*cast+.148*stipple;
		fres=id==HIDE?.31:.485;
		relief=.00067*cast+.00039*stipple;
	}else if(id==COPPER || id==STEEL){
		float patina=noise(p*11.8)-.5;
		float brush=(noise(p*vec2(13.,223.))-.5)*fine;
		metal=id==STEEL?.57:.685;
		rough=(id==STEEL?.38:.298)+.18*patina+.137*brush;
		base*=(id==STEEL?1.08:1.19)*(1.-.177*patina+.126*brush);
		relief=.00051*patina+.000185*brush;
	}else if(id==CLOTH){
		rough=.846;
		fres=.183;
	}else if(id==STONE || (outdoors && wp.y<.22 && tone.r>.17 && abs(tone.r-tone.b)<.18)){
		float strata=noise(plane*vec2(6.2,19.1))-.5;
		float pits=(noise(p*69.)-.5)*detail;
		rough=.702+.113*pits;
		fres=.218;
		base*=1.+.165*strata+.188*pits;
		relief=.00113*strata+.00072*pits;
	}else{
		bool golden=tone.r>tone.b*1.83 && tone.r>tone.g*1.148 && tone.g>.106 && tone.b<.4 && tone.g/tone.r>.352;
		if(golden){metal=.625; rough=.313; base*=1.18;}
		else if(tone.r<.37&&tone.r>tone.g*1.34&&tone.g<.147&&tone.b<.135){
			rough=.45;
			vec2 woodUV=abs(n.y)<.8?plane.yx:rest.xz;
			float g=noise(woodUV*vec2(1.37,24.2));
			float grain=(noise(woodUV*vec2(8.,147.))-.5)*fine;
			base*=.917+.142*g+.117*grain;
			rough+=.13*grain+.059*(g-.5);
			relief=.0007*g+.00029*grain;
		}
	}
	if(id<=7 || id==14 || id==CLOTH){
		// 地毯的绒头比织锦更长。近看有经纬，退远后保留绒面随视角变化的柔光。
		float pile=(noise(plane*vec2(62.,37.))-.5)*detail;
		float thread=sin(plane.x*1139.)*sin(plane.y*984.)*(1.-smoothstep(.0008,.00265,footprint));
		float edge=1.-clamp(dot(NORMAL,VIEW),0.,1.);
		base*=1.+.16*pile+.058*thread+.088*edge*edge;
		rough=clamp(rough+.085*pile+.051*thread,.68,.96);
		relief=(id<=3?.0014:.00065)*pile+.000057*thread;
	}
	// 由视空间表面梯度恢复法线，无需为建筑网格增加切线或法线贴图。
	vec2 slope=vec2(dFdx(relief),dFdy(relief));
	if(footprint<.036 && dot(slope,slope)>0.){
		vec3 tx=cross(dy,NORMAL);
		vec3 ty=cross(NORMAL,dx);
		float det=dot(dx,tx);
		vec3 grad=sign(det)*(slope.x*tx+slope.y*ty)/max(abs(det),1e-10);
		float weight=1.-smoothstep(.012,.036,footprint);
		NORMAL=normalize(NORMAL-grad*weight*inversesqrt(1.+18.*dot(grad,grad)));
	}
	if(ground && wp.y<.045 && n.y>.56) {
		float o=texture(baked,vec2(wp.x+26.,wp.z+16.)/vec2(56.,53.)).r;
		AO=.054+.946*pow(o,1.4);
		AO_LIGHT_AFFECT=.71;
	}
	ALBEDO=max(vec3(.001),base);
	EMISSION=emit;
	ROUGHNESS=rough;
	SPECULAR=fres;
	METALLIC=metal;
}

