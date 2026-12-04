#version 330 core

layout (location = 0) in vec3 aPos;
layout (location = 1) in vec3 aNormal;
layout (location = 2) in vec2 aTexCoords;

uniform mat4 model;

out vec3 Normal;
out vec3 FragPos; // we need fragment's position IN WORLD SPACE for shading in fs
out vec2 TexCoords;

void main()
{
    // normally it's "gl_Position = projection * view * model * vec4(aPos, 1.0);" which puts the triangle where the camera sees it
    // but we use this bc we want vertex's UV
    gl_Position = vec4(aTexCoords * 2.0 - 1.0, 0.0, 1.0); // remaps UV coordinates from [0, 1] to clip-space NDC [-1, 1] (with z = 0, w = 1)
    // causing the GPU to rasterize the triangles flat across the 2D texture rather than from the camera's perspective.
    // so (0,0) lands at the bottom left of the 1024x1024 target and (1,1) at top right.

    // but we still compute real 3D world-space fragpos and normal so the rasterizer interpolates true 3D surface positions and normals across every texel
    // now each fragment the rasterizer creates is one texel of textureColorBuffer (1024x1024)
    FragPos = vec3(model * vec4(aPos, 1.0)); // the world position of the surface point that texel stands for
    Normal = mat3(transpose(inverse(model))) * aNormal; // the world normal there, inverse-transpose keeps it correct under non-uniform scaling
    TexCoords = aTexCoords; // its UV, used to sample the albedo
}