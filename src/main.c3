module ui_lib;
import std::io;
import std::gfx, std::time;
import opengl::gl;
import renderer;

fn int main() @winmain
{
	const int WINDOW_WIDTH = 1024;
	const int WINDOW_HEIGHT = 800;
	
	GfxInitOption opts = { .init_opengl };
	gfx::init("OGL RENDERER", opts)!!;
	defer gfx::finalize();

	GfxWindowFlags wflags = { .center, .focus, .open_gl };
	GfxWindow* win = gfx::create_window("change title!", 200, 200, WINDOW_WIDTH, WINDOW_HEIGHT, wflags)!!;
	defer win.destroy();

	gfx::set_current_opengl_window(win);
	win.set_opengl_swap_interval(1);

	gl::init((gl::GLLoadFn)&gfx::get_opengl_proc);

	renderer::init_renderer(win.bounds.width, win.bounds.height);
	
	bool quit = false;
	while (!quit) {
		if (try e = gfx::wait(8 * time::MS)) {
			switch (e.type) {
				case WINDOW_CLOSE: quit = true;
				case KEY_PRESSED:
					if (e.key.value == ESCAPE) quit = true;
					if (e.key.value == F) win.set_fullscreen(!win.is_fullscreen());
				case WINDOW_FOCUS_IN:
				case WINDOW_RESIZED:
					GfxRect viewportBounds = win.bounds;
					GfxPoint size = win.get_size_in_pixels();
					// GfxPoint size = win.get_size();
					renderer::set_viewport({0, 0, size.x, size.y});
					// io::printfn("window size: %s", win.size);
					// renderer::set_viewport(viewportBounds.v);
					break;
				default: break;
			}
		}

		renderer::begin_frame();

		renderer::draw_rect(10, 10, 300, 30);
		renderer::draw_rect(300, 100, 30, 30);

		renderer::end_frame();

		win.swap_opengl_buffers();
	}
	
	return 0;
}
