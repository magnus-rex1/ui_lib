// ─────────────────────────────────────────────────────────────────────────────
// Minimal OpenGL Loader & Bindings
// ─────────────────────────────────────────────────────────────────────────────

module opengl::gl;

fn void init(GLLoadFn load)
{
    load_gl(load);
}

alias GLenum = uint;
alias GLboolean = char;
alias GLbitfield = uint;
alias GLint = int;
alias GLuint = uint;
alias GLsizei = int;
alias GLfloat = float;
alias GLchar = char;
alias GLsizeiptr = sz;
alias GLLoadFn = fn void*(char*);

const GLenum GL_DEPTH_BUFFER_BIT @builtin = 0x00000100;
const GLenum GL_COLOR_BUFFER_BIT @builtin = 0x00004000;
const GLboolean GL_FALSE @builtin = 0;
const GLenum GL_TRIANGLES @builtin = 0x0004;
const GLenum GL_LESS @builtin = 0x0201;
const GLenum GL_SRC_ALPHA @builtin = 0x0302;
const GLenum GL_ONE_MINUS_SRC_ALPHA @builtin = 0x0303;
const GLenum GL_CULL_FACE @builtin = 0x0B44;
const GLenum GL_DEPTH_TEST @builtin = 0x0B71;
const GLenum GL_BLEND @builtin = 0x0BE2;
const GLenum GL_TEXTURE_2D @builtin = 0x0DE1;
const GLenum GL_UNSIGNED_BYTE @builtin = 0x1401;
const GLenum GL_UNSIGNED_INT @builtin = 0x1405;
const GLenum GL_FLOAT @builtin = 0x1406;
const GLenum GL_RGBA @builtin = 0x1908;
const GLenum GL_NEAREST @builtin = 0x2600;
const GLenum GL_LINEAR @builtin = 0x2601;
const GLenum GL_TEXTURE_MAG_FILTER @builtin = 0x2800;
const GLenum GL_TEXTURE_MIN_FILTER @builtin = 0x2801;
const GLenum GL_TEXTURE0 @builtin = 0x84C0;
const GLenum GL_ARRAY_BUFFER @builtin = 0x8892;
const GLenum GL_ELEMENT_ARRAY_BUFFER @builtin = 0x8893;
const GLenum GL_STATIC_DRAW @builtin = 0x88E4;
const GLenum GL_DYNAMIC_DRAW @builtin = 0x88E8;
const GLenum GL_FRAGMENT_SHADER @builtin = 0x8B30;
const GLenum GL_VERTEX_SHADER @builtin = 0x8B31;
const GLenum GL_COMPILE_STATUS @builtin = 0x8B81;
const GLenum GL_LINK_STATUS @builtin = 0x8B82;
const GLenum GL_VERSION @builtin = 0x1F02;

alias PfnViewport = fn void(GLint, GLint, GLsizei, GLsizei);
alias PfnEnable = fn void(GLenum);
alias PfnDisable = fn void(GLenum);
alias PfnDepthFunc = fn void(GLenum);
alias PfnClearColor = fn void(GLfloat, GLfloat, GLfloat, GLfloat);
alias PfnClear = fn void(GLbitfield);
alias PfnBlendFunc = fn void(GLenum, GLenum);
alias PfnGenTextures = fn void(GLsizei, GLuint*);
alias PfnDeleteTextures = fn void(GLsizei, GLuint*);
alias PfnBindTexture = fn void(GLenum, GLuint);
alias PfnTexImage2D = fn void(GLenum, GLint, GLint, GLsizei, GLsizei, GLint, GLenum, GLenum, void*);
alias PfnTexParameteri = fn void(GLenum, GLenum, GLint);
alias PfnCreateShader = fn GLuint(GLenum);
alias PfnShaderSource = fn void(GLuint, GLsizei, GLchar**, GLint*);
alias PfnCompileShader = fn void(GLuint);
alias PfnCreateProgram = fn GLuint();
alias PfnAttachShader = fn void(GLuint, GLuint);
alias PfnLinkProgram = fn void(GLuint);
alias PfnDeleteShader = fn void(GLuint);
alias PfnDeleteProgram = fn void(GLuint);
alias PfnGetUniformLocation = fn GLint(GLuint, GLchar*);
alias PfnUseProgram = fn void(GLuint);
alias PfnUniform1f = fn void(GLint, GLfloat);
alias PfnUniform3fv = fn void(GLint, GLsizei, GLfloat*);
alias PfnUniform1i = fn void(GLint, GLint);
alias PfnUniform4fv = fn void(GLint, GLsizei, GLfloat*);
alias PfnUniformMatrix4fv = fn void(GLint, GLsizei, GLboolean, GLfloat*);
alias PfnGenVertexArrays = fn void(GLsizei, GLuint*);
alias PfnDeleteVertexArrays = fn void(GLsizei, GLuint*);
alias PfnBindVertexArray = fn void(GLuint);
alias PfnGenBuffers = fn void(GLsizei, GLuint*);
alias PfnDeleteBuffers = fn void(GLsizei, GLuint*);
alias PfnBindBuffer = fn void(GLenum, GLuint);
alias PfnBufferData = fn void(GLenum, GLsizeiptr, void*, GLenum);
alias PfnEnableVertexAttribArray = fn void(GLuint);
alias PfnVertexAttribPointer = fn void(GLuint, GLint, GLenum, GLboolean, GLsizei, void*);
alias PfnActiveTexture = fn void(GLenum);
alias PfnDrawElements = fn void(GLenum, GLsizei, GLenum, void*);
alias PfnDrawArrays = fn void(GLenum, GLint, GLsizei);

alias PfnGetShaderiv = fn void(GLuint, GLenum, GLint*);
alias PfnGetShaderInfoLog = fn void(GLuint, GLsizei, GLsizei*, GLchar*);
alias PfnGetProgramiv = fn void(GLuint, GLenum, GLint*);
alias PfnGetProgramInfoLog = fn void(GLuint, GLsizei, GLsizei*, GLchar*);
alias PfnGetString = fn char*(GLenum);

PfnViewport viewport;
PfnEnable enable;
PfnDisable disable;
PfnDepthFunc depthFunc;
PfnClearColor clearColor;
PfnClear clear;
PfnBlendFunc blendFunc;
PfnGenTextures genTextures;
PfnDeleteTextures deleteTextures;
PfnBindTexture bindTexture;
PfnTexImage2D texImage2D;
PfnTexParameteri texParameteri;
PfnCreateShader createShader;
PfnShaderSource shaderSource;
PfnCompileShader compileShader;
PfnCreateProgram createProgram;
PfnAttachShader attachShader;
PfnLinkProgram linkProgram;
PfnDeleteShader deleteShader;
PfnDeleteProgram deleteProgram;
PfnGetUniformLocation getUniformLocation;
PfnUseProgram useProgram;
PfnUniform1f uniform1f;
PfnUniform3fv uniform3fv;
PfnUniform1i uniform1i;
PfnUniform4fv uniform4fv;
PfnUniformMatrix4fv uniformMatrix4fv;
PfnGenVertexArrays genVertexArrays;
PfnDeleteVertexArrays deleteVertexArrays;
PfnBindVertexArray bindVertexArray;
PfnGenBuffers genBuffers;
PfnDeleteBuffers deleteBuffers;
PfnBindBuffer bindBuffer;
PfnBufferData bufferData;
PfnEnableVertexAttribArray enableVertexAttribArray;
PfnVertexAttribPointer vertexAttribPointer;
PfnActiveTexture activeTexture;
PfnDrawElements drawElements;
PfnDrawArrays drawArrays;

PfnGetShaderiv getShaderiv;
PfnGetShaderInfoLog getShaderInfoLog;
PfnGetProgramiv getProgramiv;
PfnGetProgramInfoLog getProgramInfoLog;
PfnGetString getString;

fn void load_gl(GLLoadFn l)
{
    viewport = l("glViewport");
    enable = l("glEnable");
    disable = l("glDisable");
    depthFunc = l("glDepthFunc");
    clearColor = l("glClearColor");
    clear = l("glClear");
    blendFunc = l("glBlendFunc");
    genTextures = l("glGenTextures");
    deleteTextures = l("glDeleteTextures");
    bindTexture = l("glBindTexture");
    texImage2D = l("glTexImage2D");
    texParameteri = l("glTexParameteri");
    createShader = l("glCreateShader");
    shaderSource = l("glShaderSource");
    compileShader = l("glCompileShader");
    createProgram = l("glCreateProgram");
    attachShader = l("glAttachShader");
    linkProgram = l("glLinkProgram");
    deleteShader = l("glDeleteShader");
    deleteProgram = l("glDeleteProgram");
    getUniformLocation = l("glGetUniformLocation");
    useProgram = l("glUseProgram");
    uniform1f = l("glUniform1f");
    uniform3fv = l("glUniform3fv");
    uniform1i = l("glUniform1i");
    uniform4fv = l("glUniform4fv");
    uniformMatrix4fv = l("glUniformMatrix4fv");
    genVertexArrays = l("glGenVertexArrays");
    deleteVertexArrays = l("glDeleteVertexArrays");
    bindVertexArray = l("glBindVertexArray");
    genBuffers = l("glGenBuffers");
    deleteBuffers = l("glDeleteBuffers");
    bindBuffer = l("glBindBuffer");
    bufferData = l("glBufferData");
    enableVertexAttribArray = l("glEnableVertexAttribArray");
    vertexAttribPointer = l("glVertexAttribPointer");
    activeTexture = l("glActiveTexture");
    drawElements = l("glDrawElements");
    drawArrays = l("glDrawArrays");

    getShaderiv = l("glGetShaderiv");
    getShaderInfoLog = l("glGetShaderInfoLog");

    getProgramiv = l("glGetProgramiv");
    getProgramInfoLog = l("glGetProgramInfoLog");
    getString = l("glGetString");
}
