from fastapi import FastAPI, UploadFile, File
from tensorflow.keras.preprocessing import image
from tensorflow import keras
import numpy as np
from io import BytesIO

model = keras.models.load_model("models/dog_cat_model.h5")
CLASS_NAMES = ["cats", "dogs"]

app = FastAPI()

@app.get("/")
def root():
    return {"message": "Dog vs Cat classifier API is running 🚀"}

@app.post("/predict")
async def predict(file: UploadFile = File(...)):

    contents = await file.read()
    img = image.load_img(BytesIO(contents), target_size=(150, 150))  
    img_array = image.img_to_array(img)
    img_array = np.expand_dims(img_array, axis=0) / 255.0

    # Prediction
    prediction = model.predict(img_array)
    prob = prediction[0][0]

    if prob > 0.5:
        return {"prediction": CLASS_NAMES[1], "confidence": float(prob)}
    else:
        return {"prediction": CLASS_NAMES[0], "confidence": float(1 - prob)}
