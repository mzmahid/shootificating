shader_type canvas_item;

void vertex() {
	// Called for every vertex the material is visible on.
}

void fragment() {
	float time = (sin(TIME * 12.0) + 1.0) / 2.0;
	if(COLOR.a != 0.0) {
		COLOR.a = time;
	}
}

//void light() {
//	// Called for every pixel for every light affecting the CanvasItem.
//	// Uncomment to replace the default light processing function with this one.
//}
