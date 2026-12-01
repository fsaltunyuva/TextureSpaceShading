#version 330 core

in vec3 ourColor;
in vec2 TexCoords;

out vec4 FragColor;

uniform sampler2D bakedShadingTexture;

void main()
{
   FragColor = texture(bakedShadingTexture, TexCoords);
}