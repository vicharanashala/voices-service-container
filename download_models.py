import os
from transformers import (
    AutoModelForAudioClassification, 
    Wav2Vec2FeatureExtractor,
    AutoTokenizer, 
    AutoModelForTokenClassification,
    WhisperProcessor, 
    WhisperForConditionalGeneration,
    AutoModel
)
import whisper

def main():
    # 1. MMS-LID (Language Detection)
    print("Pre-downloading Facebook MMS-LID 126 model...")
    model_id = 'facebook/mms-lid-126'
    Wav2Vec2FeatureExtractor.from_pretrained(model_id)
    AutoModelForAudioClassification.from_pretrained(model_id)
    print("MMS-LID model downloaded successfully.")

    # 2. Whisper Small (OpenAI Library version)
    print("Pre-downloading Whisper small model (OpenAI library)...")
    whisper.load_model("small", device="cpu")
    print("Whisper model (OpenAI) downloaded successfully.")

    # 3. Whisper Small (Transformers version)
    print("Pre-downloading Whisper small model (Transformers version)...")
    whisper_model_name = "openai/whisper-small"
    WhisperProcessor.from_pretrained(whisper_model_name)
    WhisperForConditionalGeneration.from_pretrained(whisper_model_name)
    print("Whisper model (Transformers) downloaded successfully.")

    # 4. Cadence (Punctuation)
    print("Pre-downloading Cadence punctuation model...")
    cadence_id = 'ai4bharat/Cadence'
    AutoTokenizer.from_pretrained(cadence_id)
    AutoModelForTokenClassification.from_pretrained(cadence_id)
    print("Cadence model downloaded successfully.")

    # 5. IndicConformer (Indian Transcription)
    print("Pre-downloading IndicConformer model...")
    # This is a large model, we download it to avoid runtime hangs
    indic_id = "ai4bharat/indic-conformer-600m-multilingual"
    AutoModel.from_pretrained(indic_id, trust_remote_code=True)
    print("IndicConformer model downloaded successfully.")

if __name__ == "__main__":
    main()
