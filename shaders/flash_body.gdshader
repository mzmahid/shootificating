shader_type canvas_item;

void vertex() {
}

void fragment() {
	if(COLOR.a != 0.0) {
		COLOR = vec4(1.0, 1.0, 1.0, 1.0);
	}
}
