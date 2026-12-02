#version 450
layout(location=0) in vec3 in_position;
layout(std140,set=0,binding=0) uniform ModelUniforms { mat4 model; } obj;
layout(push_constant) uniform LightMatrix { mat4 view_projection; } light;
void main() { gl_Position = light.view_projection * obj.model * vec4(in_position, 1.0); }
