module backend_opengl::backend;
import std::io;
import renderer;
import opengl::gl;
import std::collections::list;
import std::math;

uint vao, vbo;
Shader shader;

const String SHADER_PREFIX @feat(!EMSCRIPTEN) = "#version 330 core\n";
const ZString VERTEX_SHADER = 
SHADER_PREFIX+++ `
layout (location = 0) in vec3 pos;
uniform mat4 mvp;
void main() {
    gl_Position = vec4(pos, 1.0f);
}
`;

const ZString FRAGMENT_SHADER = 
SHADER_PREFIX+++`
out vec4 FragColor;
void main() {
    FragColor = vec4(0.0f, 1.0f, 1.0f, 1.0f);
}
`;

fn void init_opengl()
{
}

fn void begin_frame()
{
    gl::genVertexArrays(1, &vao);
    gl::genBuffers(1, &vbo);

    shader = load_shader_from_memory(VERTEX_SHADER, FRAGMENT_SHADER);

    
	gl::clearColor(1.0f, 0.1f, 0.5f, 1.0f);
	gl::clear(GL_COLOR_BUFFER_BIT | GL_DEPTH_BUFFER_BIT);
}

fn void push_vertices(List{Vertex} verts)
{
    
}

fn void end_frame()
{
    gl::bindVertexArray(vao);
    gl::useProgram(shader.id);
    
    gl::bindBuffer(GL_ARRAY_BUFFER, vbo);
    gl::bufferData(GL_ARRAY_BUFFER, (usz)(renderer::renderState.vbuffer.len() * 9 * float::size), renderer::renderState.vbuffer.entries, GL_DYNAMIC_DRAW);
    
    int vertex_count = (int)renderer::renderState.vbuffer.len();
    
    gl::enableVertexAttribArray(0);
    gl::vertexAttribPointer(0, 3, GL_FLOAT, GL_FALSE, (int)(9 * float::size), (void*)0);
    
    gl::drawArrays(GL_TRIANGLES, 0, vertex_count);
    
    renderer::renderState.vbuffer.clear();
}

struct Shader {
    uint id;
}

fn void Shader.destroy(&self)
{
    if (self.id != 0) {
        gl::deleteProgram(self.id);
        self.id = 0;
    }
}

fn void Shader.set_float(&self, int loc, float val)
{
    if (loc < 0) return;

    gl::useProgram(self.id);
    gl::uniform1f(loc, val);
}

fn void Shader.set_vec3(&self, int loc, Vec3 val)
{
	if (loc < 0) return;
	
	gl::useProgram(self.id);
	gl::uniform3fv(loc, 1, (float*)&val);
}

fn void Shader.set_int(&self, int loc, int val)
{
	if (loc < 0) {
		return;
	}
	gl::useProgram(self.id);
	gl::uniform1i(loc, val);
}

fn Shader load_shader_from_memory(ZString vs_src, ZString fs_src)
{
	uint vs = gl::createShader(GL_VERTEX_SHADER);
	gl::shaderSource(vs, 1, (GLchar**)&vs_src, null);
	gl::compileShader(vs);

	int success;
	char[512] infoLog;
	gl::getShaderiv(vs, gl::GL_COMPILE_STATUS, &success);
	if (!success) {
		gl::getShaderInfoLog(vs, 512, null, &infoLog);
		io::printfn("VERTEX SHADER: %s", (String)&infoLog);
	}

	uint fs = gl::createShader(GL_FRAGMENT_SHADER);
	gl::shaderSource(fs, 1, (GLchar**)&fs_src, null);
	gl::compileShader(fs);

	gl::getShaderiv(fs, gl::GL_COMPILE_STATUS, &success);
	if (!success) {
		gl::getShaderInfoLog(fs, 512, null, &infoLog);
		io::printfn("FRAGMENT SHADER: %s", (String)&infoLog);
	}

	uint prog = gl::createProgram();
	gl::attachShader(prog, vs);
	gl::attachShader(prog, fs);
	gl::linkProgram(prog);

	gl::getProgramiv(prog, gl::GL_LINK_STATUS, &success);
	if (!success) {
		gl::getProgramInfoLog(prog, 512, null, &infoLog);
		io::printfn("SHADER PROGRAM: %s", (String)&infoLog);
	}

	gl::deleteShader(vs);
	gl::deleteShader(fs);

	return { .id = prog };
}
