#version 450

layout(location = 0) in vec3 inPosition;
layout(location = 1) in vec3 inNormal;
layout(location = 2) in vec3 inColor;
layout(location = 3) in vec2 inUV;

layout(location = 0) out vec3 fragPosition;
layout(location = 1) out vec3 fragNormal;
layout(location = 2) out vec3 fragColor;
layout(location = 3) out vec2 fragUV;
layout(location = 4) out vec4 fragSunPosition;
layout(location = 5) out vec4 fragSpotPosition;

layout(std140, set = 0, binding = 0) uniform SceneUniforms {
    mat4 view_projection;
    vec3 camera_position;             float _pad0;
    vec3 directional_light_direction; float _pad1;
    vec3 directional_light_color;     float _pad2;
    vec3 ambient_light;               float _pad3;
    uint point_light_count;
    uint spot_light_count;
    uint _pad4;
    uint _pad5;
    mat4 sun_shadow_projection;
    mat4 spot_shadow_projection;
    ivec4 shadow_options; // x: sun enabled; y: selected spotlight or -1
} scene_uniforms;

layout(std140, set = 2, binding = 0) uniform ModelUniforms {
    mat4 model;
    vec3 albedo;    float shininess;
    vec3 specular;  float unlit;
    vec4 tint;
    vec2 uv_scale;
    vec2 uv_offset;
    vec4 params;
} model_uniforms;

void main() {
    vec4 world_pos = model_uniforms.model * vec4(inPosition, 1.0);
    fragPosition = world_pos.xyz;
    fragNormal   = transpose(inverse(mat3(model_uniforms.model))) * inNormal;
    fragColor    = inColor;

    // UV-трансформация объекта
    fragUV = inUV * model_uniforms.uv_scale + model_uniforms.uv_offset;

    fragSunPosition = scene_uniforms.sun_shadow_projection * world_pos;
    fragSpotPosition = scene_uniforms.spot_shadow_projection * world_pos;
    gl_Position = scene_uniforms.view_projection * world_pos;
}
