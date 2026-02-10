shader_type canvas_item;

uniform vec3 flower_color : source_color = vec3(1, 0, 0);
uniform float glow_intensity : hint_range(0.0, 10.0) = 2.0;

void vertex() {
	// Called for every vertex the material is visible on.
}

void fragment() {
	if (distance(COLOR, vec4(0, 1, 0, 1)) < 0.001) {
		COLOR = vec4(flower_color.rgb + flower_color.rgb*glow_intensity, 1.0);
		//COLOR = vec4(1,0,1,1);
	}
}

//void light() {
	// Called for every pixel for every light affecting the CanvasItem.
	// Uncomment to replace the default light processing function with this one.
//}
