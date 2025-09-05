import sys
import numpy as np
from tensorflow import keras
from tensorflow.keras.preprocessing import image

# Load the trained model
model = keras.models.load_model("models/dog_cat_model.h5")

CLASS_NAMES = ["cats", "dogs"]  

def predict_image(img_path):
    # Load and preprocess image
    img = image.load_img(img_path, target_size=(150, 150))
    img_array = image.img_to_array(img)
    img_array = np.expand_dims(img_array, axis=0) / 255.0

    # Prediction
    prediction = model.predict(img_array)
    prob = prediction[0][0]

    if prob > 0.5:  
        label = CLASS_NAMES[1]  # "dogs"
        return f"It's a {label.capitalize()}! ({prob:.2f} confidence)"
    else:  
        label = CLASS_NAMES[0]  # "cats"
        return f"It's a {label.capitalize()}! ({1-prob:.2f} confidence)"



if __name__ == "__main__":
    if len(sys.argv) < 2:
        print("Usage: python predict.py <image_path>")
    else:
        img_path = sys.argv[1]
        print(predict_image(img_path))
