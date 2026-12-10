module ui;

alias UiId = uint;

struct Rect {
    float x, y, w, h;
}

struct Color {
   float r, g, b, a; 
}

struct DrawQuad {
    Rect rect;
    Rect clip;
    Color fill;
    float radius;
}

struct InputState {
    float mouse_x;
    float mouse_y;
    bool mouse_down;
    bool mouse_clicked;
    bool mouse_released;
}

struct Context {
    InputState input;
    UiId hot_id;
    UiId active_id;
    UiId[32] id_stack;
    usz id_stack_len;
    DrawQuad[] quads;
    usz quad_count;
}

fn UiId Context.make_id(&self, String label)
{
    UiId seed = self.id_stack_len > 0 ? self.id_stack[self.id_stack_len - 1] : 0x811c9dc5;
    // Hash label bytes into seed
    for (usz i = 0; i < label.len; i++) {
        seed = (seed ^ (UiId)label[i]) * 0x01000193;
    }

    return seed;
}

fn bool point_in_rect(float px, float py, Rect r)
{
    return px >= r.x && px <= r.x + r.w && py >= r.y && py <= r.y + r.h;
}

fn void Context.begin_frame(&self, InputState input, DrawQuad[] frame_quads)
{
    self.input = input;
    self.hot_id = 0;
    self.quads = frame_quads;
    self.quad_count = 0;
}

fn void Context.push_quad(&self, DrawQuad q)
{
    if (self.quad_count < self.quads.len) {
        self.quads[self.quad_count] = q;
        self.quad_count++;
    }
}

fn bool Context.button(&self, String label, Rect bounds)
{
    UiId id = self.make_id(label);
    bool hovered = point_in_rect(self.input.mouse_x, self.input.mouse_y, bounds);

    if (hovered && self.active_id == 0) {
        self.hot_id = id;
        if (self.input.mouse_clicked) {
            self.active_id = id;
        }
    }

    bool clicked = false;
    if (self.active_id == id)
    {
        if (self.input.mouse_released)
        {
            if (hovered)
            {
                clicked = true;
            }
            self.active_id = 0;
        }
    }

    Color fill = { 0.22f, 0.24f, 0.28f, 1.0f };
    if (self.active_id == id)
    {
        fill = { 0.14f, 0.45f, 0.85f, 1.0f };
    }
    else if (self.hot_id == id)
    {
        fill = { 0.30f, 0.33f, 0.38f, 1.0f };
    }

    Rect full_clip = { 0.0f, 0.0f, 100000.0f, 100000.0f };
    self.push_quad({ .rect = bounds, .clip = full_clip, .fill = fill, .radius = 6.0f });
    return clicked;
}


