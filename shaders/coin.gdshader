shader_type canvas_item;

void vertex() {
	VERTEX += vec2(0.0, sin(TIME * 10.0) * 0.5);
}

void fragment() {
	// Called for every pixel the material is visible on.
}

//void light() {
//	// Called for every pixel for every light affecting the CanvasItem.
//	// Uncomment to replace the default light processing function with this one.
//}
