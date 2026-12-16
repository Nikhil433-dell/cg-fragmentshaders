#version 300 es
precision highp float;

// Input
in vec2 model_uv;

// Uniforms
uniform sampler2D image;
uniform float time;

// Output
out vec4 FragColor;

void main() {
    // Move the wave outward from the image center as time increases.
    vec2 centered = 2.0 * model_uv - 1.0;
    float radius = length(centered);
    vec2 offset = centered * (sin(radius * 30.0 - time * 5.0) + 0.5) / 60.0;
    FragColor = texture(image, model_uv + offset);
}
