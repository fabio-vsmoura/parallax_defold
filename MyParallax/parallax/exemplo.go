components {
  id: "parallax"
  component: "/parallax/parallax.script"
}
embedded_components {
  id: "mesh"
  type: "mesh"
  data: "material: \"/parallax/parallax.material\"\n"
  "vertices: \"/parallax/quad_mesh.buffer\"\n"
  "textures: \"/parallax/vilarejo.jpeg\"\n"
  "position_stream: \"position\"\n"
  "normal_stream: \"normal\"\n"
  ""
}
