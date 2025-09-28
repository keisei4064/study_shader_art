precision highp float;

// uniform vec2 iResolution;
// uniform float iTime;


// cosine based palette, 4 vec3 params
vec3 palette( in float t)
{
    //vec3 a = vec3(0.5, 0.5, 0.5);
    //vec3 b = vec3(0.5, 0.5, 0.5);
    //vec3 c = vec3(1.0, 1.0, 1.0);
    //vec3 d = vec3(0.263, 0.416, 0.557);
    
    vec3 a = vec3(0.458, 0.678, 0.958);
    vec3 b = vec3(0.473, 0.505, 0.505);
    vec3 c = vec3(0.948, 1.000, 1.000);
    vec3 d = vec3(-1.422, -1.088, -0.755);
    
    return a + b*cos( 6.283185*(c*t+d) );
}


void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    vec2 uv = (fragCoord * 2.0 - iResolution.xy)/ iResolution.y;
    vec2 uv0 = uv;
    vec3 finalColor = vec3(0.0);
    
    for (float i = 0.0; i < 4.0; i++) {
        uv = fract(uv * 1.5) - 0.5;

        float d = length(uv) * exp(-length(uv0));

        vec3 col = palette(length(uv0) + i*.4 + iTime);

        d = sin(d*8. + iTime*.4)/8.;
        d = abs(d);
        
        d = pow(0.01 / d, 1.2);

        finalColor += col * d;
    }

    fragColor = vec4(finalColor, 1.0);
}
