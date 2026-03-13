FROM runpod/worker-comfyui:5.5.1-base

# ComfyUI-GGUF: UnetLoaderGGUF, CLIPLoaderGGUF (required for Wan2.2-Animate GGUF models)
RUN comfy --skip-prompt node install comfyui-gguf

# comfyui-videohelpersuite: VHS_LoadVideo, VHS_VideoCombine, VHS_VideoInfoLoaded, PreviewAnimation
RUN comfy --skip-prompt node install comfyui-videohelpersuite

# comfyui_controlnet_aux: DWPreprocessor (pose detection)
RUN comfy --skip-prompt node install comfyui_controlnet_aux

# Models are provided via RunPod Network Volume — not baked into the image
