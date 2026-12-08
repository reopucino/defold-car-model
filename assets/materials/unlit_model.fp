// Fragment constants
uniform lowp vec4 tint;

// Samplers
uniform sampler2D tex0;

// Varyings from vertex shader
varying mediump vec2 var_texcoord0;
varying mediump vec3 var_normal;

void main()
{
    // Sample texture
    vec4 color = texture2D(tex0, var_texcoord0.xy);
    
    // Lightweight fake directional shading using normal
    // Direction: top-front light normalized to (0.3, 0.8, 0.5)
    vec3 light_dir = normalize(vec3(0.3, 0.8, 0.5));
    float brightness = dot(var_normal, light_dir);
    
    // Map brightness from [-1, 1] range to [0.78, 1.05] for crisp 3D depth
    brightness = mix(0.78, 1.05, brightness * 0.5 + 0.5);
    
    // Apply brightness and tint
    vec3 final_rgb = color.rgb * brightness * tint.rgb * tint.w;
    float final_alpha = color.a * tint.a;
    
    gl_FragColor = vec4(final_rgb, final_alpha);
}
