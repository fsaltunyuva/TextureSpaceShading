#version 330 core

in vec3 ourColor;
in vec2 TexCoords;

out vec4 FragColor;

uniform sampler2D bakedShadingTexture;
uniform int shadingLevel; // the mip level pass 1 shaded into this frame

void main()
{
   // texture() would pick the mip level automatically from screen-space derivatives (if the area is small in screen, it uses high level),
   // and could land on a level pass 1 never wrote (garbage). textureLod forces the exact level we shaded
   // a coarse level is simply magnified with bilinear filtering
   FragColor = textureLod(bakedShadingTexture, TexCoords, float(shadingLevel));
}