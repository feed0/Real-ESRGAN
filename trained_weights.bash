# FINE TUNE THESE PARAMETERS:

## Model or PreTrained model
MODEL=RealESRNet_x4plus
MODEL_PATH="weights/4x-Fabric.pth"

## -i is the input folder, every image in there will be super sampled
INPUT_FOLDER="inputs/00003.png"

## each pixel will "generate" its next "n" neighbours in each dimension: width and height
SCALE_FACTOR=4

## kernel or window size. bigger tile sizes need more vram, try lowering the size manually until you have your images done.
TILE_SIZE=1024

## pad size determines the kernels intersection size. bigger pads are supposed to prevent polygonal artifacts such as vertical/horizontal lines in the ouput.
TILE_PAD_SIZE=20

python inference_realesrgan.py \
  -n $MODEL \
  --model_path $MODEL_PATH \
  -i $INPUT_FOLDER \
  --outscale $SCALE_FACTOR \
  --tile $TILE_SIZE \
  --tile_pad $TILE_PAD_SIZE