shader_type spatial;

uniform float bob_frequency = 2.0;
uniform float bob_amplitude = 0.08;
uniform float time_bob = 0.0;

void vertex() {
    vec3 bob = vec3(
        cos(time_bob * bob_frequency / 2.0) * bob_amplitude,
        sin(time_bob * bob_frequency) * bob_amplitude,
        sin(time_bob * bob_frequency) * bob_amplitude
    );
    VERTEX += bob;
}
