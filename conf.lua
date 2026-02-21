-- Bowlatro - LÖVR Configuration
function lovr.conf(t)
  t.identity = 'bowlatro'
  t.window.title = 'Bowlatro'
  t.window.width = 1280
  t.window.height = 720
  t.window.resizable = true

  -- Modules
  t.modules.audio = true
  t.modules.data = true
  t.modules.event = true
  t.modules.graphics = true
  t.modules.headset = false   -- Desktop mode, no VR headset
  t.modules.math = true
  t.modules.physics = true
  t.modules.system = true
  t.modules.timer = true
  t.modules.thread = true
end
