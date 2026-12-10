module renderer;

import opengl::gl;
import std::collections::list;
import std::math;
import std::io;
import backend_opengl::backend;


struct Vertex {
    float[3] pos;
    float[2] uv;
    float[4] color;
}

struct RenderState {
    List{Vertex} vbuffer;
}

RenderState renderState;

fn void init_renderer()
{
    
}

fn void begin_frame()
{
    backend::begin_frame();
}

fn void draw_rect(int x, int y, int w, int h)
{
	renderState.vbuffer.push({{-0.5f, -0.5f, 0.0f}, {0.0f, 0.0f}, {1.0f, 0.0f, 0.0f, 1.0f}});
	renderState.vbuffer.push({{ 0.5f, -0.5f, 0.0f}, {0.0f, 0.0f}, {1.0f, 0.0f, 0.0f, 1.0f}});
	renderState.vbuffer.push({{ 0.0f,  0.5f, 0.0f}, {0.0f, 0.0f}, {1.0f, 0.0f, 0.0f, 1.0f}});
	
	renderState.vbuffer.push({{ 0.0f,  0.0f, 0.0f}, {0.0f, 0.0f}, {1.0f, 0.0f, 0.0f, 1.0f}});
	renderState.vbuffer.push({{ 1.0f,  0.0f, 0.0f}, {0.0f, 0.0f}, {1.0f, 0.0f, 0.0f, 1.0f}});
	renderState.vbuffer.push({{ 0.5f,  1.0f, 0.0f}, {0.0f, 0.0f}, {1.0f, 0.0f, 0.0f, 1.0f}});
}

fn void end_frame()
{
    backend::end_frame();
}

