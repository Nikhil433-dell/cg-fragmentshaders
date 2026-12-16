#version 300 es
precision highp float;

// Input
in vec2 model_uv;

// Uniforms
uniform sampler2D image;

// Output
out vec4 FragColor;

// Thermal Vision: map dark pixels to cool colors and bright pixels to warm colors.
vec3 thermalColor(float luminance) {
    const vec3 darkBlue = vec3(0.01, 0.00, 0.12);
    const vec3 purple   = vec3(0.34, 0.02, 0.70);
    const vec3 red      = vec3(0.92, 0.02, 0.22);
    const vec3 orange   = vec3(1.00, 0.42, 0.00);
    const vec3 yellow   = vec3(1.00, 0.92, 0.08);
    const vec3 white    = vec3(1.00, 1.00, 1.00);

    // Each interval spans 0.2, so scale it to the 0-to-1 range used by mix.
    if (luminance < 0.2) {
        return mix(darkBlue, purple, luminance / 0.2);
    } else if (luminance < 0.4) {
        return mix(purple, red, (luminance - 0.2) / 0.2);
    } else if (luminance < 0.6) {
        return mix(red, orange, (luminance - 0.4) / 0.2);
    } else if (luminance < 0.8) {
        return mix(orange, yellow, (luminance - 0.6) / 0.2);
    }
    return mix(yellow, white, (luminance - 0.8) / 0.2);
}

void main() {
    vec4 color = texture(image, model_uv);
    float luminance = dot(color.rgb, vec3(0.299, 0.587, 0.114));
    FragColor = vec4(thermalColor(luminance), color.a);
}
