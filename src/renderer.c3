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
    int width;
    int height;
    List{Vertex} vbuffer;
    int[<4>] viewport_bounds;
}

RenderState renderState;

fn void init_renderer(int width, int height)
{
    backend::print_version();
    
    renderState.width = width;
    renderState.height = height;
}

fn void set_viewport(int[<4>] bounds)
{
    backend::viewport(bounds[0], bounds[1], bounds[2], bounds[3]);
    renderState.viewport_bounds = bounds;
}

fn void begin_frame()
{
    backend::begin_frame();
}

fn void draw_rect(int x, int y, int w, int h)
{
	renderState.vbuffer.push({{ x, y, 0.0f}, {0.0f, 0.0f}, {1.0f, 0.0f, 0.0f, 1.0f}});
	renderState.vbuffer.push({{ (float)(x + w), y, 0.0f}, {0.0f, 0.0f}, {1.0f, 0.0f, 0.0f, 1.0f}});
	renderState.vbuffer.push({{ (float)(x + w),  (float)(y - h), 0.0f}, {0.0f, 0.0f}, {1.0f, 0.0f, 0.0f, 1.0f}});
	
	renderState.vbuffer.push({{ x,  y, 0.0f}, {0.0f, 0.0f}, {1.0f, 0.0f, 0.0f, 1.0f}});
	renderState.vbuffer.push({{ (float)(x + w),  (float)(y - h), 0.0f}, {0.0f, 0.0f}, {1.0f, 0.0f, 0.0f, 1.0f}});
	renderState.vbuffer.push({{ x,  (float)(y - h), 0.0f}, {0.0f, 0.0f}, {1.0f, 0.0f, 0.0f, 1.0f}});
}

fn void end_frame()
{
    backend::end_frame();

    renderState.vbuffer.clear();
}

