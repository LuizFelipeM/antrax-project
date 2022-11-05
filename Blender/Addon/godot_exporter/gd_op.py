import bpy
from bpy.types import Operator

class GD_Op(Operator):
    bl_idname = "object.export"
    bl_label = "Export"
    bl_description = "Export as GLTF"

    @classmethod
    def poll(cls, context):
        obj = context.object

        if obj is not None:
            if obj.mode == "OBJECT":
                return True
        return False

    def execute(self, context):
        active_obj = context.view_layer.objects.active
        
        return {'FINISHED'}

