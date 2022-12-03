import bpy
from bpy.types import Panel

class GD_Panel(Panel):
    bl_space_type = "VIEW_3D"
    bl_region_type = "UI"
    bl_label = "Exporters"
    bl_category = "Godot Exporter"

    def draw(self, context):
        layout = self.layout

        row = layout.row()
        col = row.column()
        col.operator("object.export", text="Export GLTF")
