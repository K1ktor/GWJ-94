shader_type canvas_item;

uniform float hit_time = 0.0;

void fragment() {
    vec4 original = texture(TEXTURE, UV);

    float elapsed = TIME - hit_time;

	if(elapsed <= 0.0){
	    float flash_strength = 1.0;

	    vec4 white = vec4(1.0, 1.0, 1.0, original.a);
	    vec4 flashed = mix(original, white, flash_strength);

	    // Simpler final expression: lerp original → white by flash_strength
	    COLOR = mix(original, white, flash_strength);	
	}
}
