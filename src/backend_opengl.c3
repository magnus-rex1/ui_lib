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
uniform mat4 proj;
uniform mat4 model;
void main() {
    gl_Position = proj * model * vec4(pos, 1.0f);
}
`;

const ZString FRAGMENT_SHADER = 
SHADER_PREFIX+++`
out vec4 FragColor;
void main() {
    FragColor = vec4(0.0f, 1.0f, 1.0f, 1.0f);
}
`;

fn void print_version()
{
	char* version = gl::getString(GL_VERSION);
	if (version) {
		io::printfn("Opengl Version: %s", (ZString)version);
	}
}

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
	gl::viewport(0, 0, renderer::renderState.width, renderer::renderState.height);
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
    
    // Mat4 proj_mat = orthographic_rh(0.0f, 1024.0f, 800.0f, 0.0f, -1.0f, 1.0f);
    int[<4>] vb = renderer::renderState.viewport_bounds;
    // Mat4 proj_mat = matrix::ortho(0.0f, 1024.0f, 800.0f, 0.0f, -1.0f, 1.0f);
    gl::viewport(0, 0, vb[2], vb[3]);
    
    // HACK!!, -30 so that you're not drawing under the title-bar
    Mat4 proj_mat = matrix::ortho(0.0f, vb[2], vb[3], -30.0f, 0.0f, 1.0f);
    Mat4 model_mat = matrix::IDENTITY4;
    
    GLint proj_loc = gl::getUniformLocation(shader.id, "proj");
    GLint model_loc = gl::getUniformLocation(shader.id, "model");

    gl::uniformMatrix4fv(proj_loc, 1, GL_FALSE, proj_mat.m[..]);
    gl::uniformMatrix4fv(model_loc, 1, GL_FALSE, model_mat.m[..]);
    
    gl::drawArrays(GL_TRIANGLES, 0, vertex_count);
}

fn void viewport(int x, int y, int w, int h)
{
    gl::viewport(x, y, w, h);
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

fn Mat4 orthographic_rh(float left, float right, float bottom, float top, float near, float far)
{
    Mat4 result = {};

    result.m00 = 2.0f / (right - left);
    result.m11 = 2.0f / (top - bottom);
    result.m22 = 2.0f / (near - far);

    result.m30 = (left + right) / (left - right);
    result.m31 = (bottom + top) / (bottom - top);
    result.m32 = (near + far) / (near - far);

    result.m33 = 1.0f;

    return result;
}
