#version 300 es
precision highp float;

// Input
in vec2 model_uv;

// Uniforms
uniform sampler2D image;

// Output
out vec4 FragColor;

void main() {
    // Measure the angle and distance from the center of the image.
    vec2 centered = 2.0 * model_uv - 1.0;
    float radius = pow(length(centered), 1.5);
    float theta = radius > 0.0 ? atan(centered.y, centered.x) : 0.0;

    // Convert the distorted radius back to texture coordinates.
    vec2 fish_eye = radius * vec2(cos(theta), sin(theta));
    vec2 final_uv = 0.5 * (fish_eye + 1.0);
    FragColor = texture(image, final_uv);
}
