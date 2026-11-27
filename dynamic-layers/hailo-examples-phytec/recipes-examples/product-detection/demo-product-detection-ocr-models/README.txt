Business card reader (phytec_detect.ocr), PaddleOCR PP-OCRv5 mobile via RapidOCR 3.10 (Apache-2.0):
  det.onnx        ch_PP-OCRv5_det_mobile.onnx (text lines)
  rec.onnx        latin_PP-OCRv5_rec_mobile.onnx (reading, umlauts), rec_chars.txt = its dictionary
  det_int8.tflite / rec_int8.tflite: export/ocr (make_calib.py, to_tflite.py; onnxsim with fixed input first)
The demo runs det_int8.tflite on the i.MX8MP NPU and rec.onnx (FP32) on the CPU.
*.npy: calibration sets (not deployed).
