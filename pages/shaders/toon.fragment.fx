#version 300 es
precision mediump float;

// Input
in vec2 model_uv;

// Uniforms
uniform sampler2D image;

// Output
out vec4 FragColor;

void main() {
    // Round each color channel to one of five levels, keeping alpha intact.
    vec4 color = texture(image, model_uv);
    vec3 toon = round(color.rgb * 4.0) / 4.0;
    FragColor = vec4(toon, color.a);
}
