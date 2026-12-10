module ui_lib;
import std::io;
import std::gfx, std::time;
import opengl::gl;
import renderer;

fn void print_version()
{
	char* version = gl::getString(GL_VERSION);
	if (version) {
		io::printfn("Opengl Version: %s", (ZString)version);
	}
}

fn int main() @winmain
{
	GfxInitOption opts = { .init_opengl };
	gfx::init("OGL RENDERER", opts)!!;
	defer gfx::finalize();

	GfxWindowFlags wflags = { .center, .focus, .open_gl };
	GfxWindow* win = gfx::create_window("change title!", 200, 200, 900, 600, wflags)!!;
	defer win.destroy();

	gfx::set_current_opengl_window(win);
	win.set_opengl_swap_interval(1);

	gl::init((gl::GLLoadFn)&gfx::get_opengl_proc);

	print_version();
	renderer::init_renderer();
	
	bool quit = false;
	while (!quit) {
		if (try e = gfx::wait(8 * time::MS)) {
			switch (e.type) {
				case WINDOW_CLOSE: quit = true;
				case KEY_PRESSED:
					if (e.key.value == ESCAPE) quit = true;
					if (e.key.value == F) win.set_fullscreen(!win.is_fullscreen());
				default: break;
			}
		}

		renderer::begin_frame();

		renderer::draw_rect(0, 0, 0, 0);

		renderer::end_frame();

		win.swap_opengl_buffers();
	}
	
	return 0;
}
