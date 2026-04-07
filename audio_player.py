import pygame
import time
import os
from pathlib import Path

# Configuration
MP3_FILE = "audio.mp3"  # Change this to your MP3 file path
INTERVAL_MINUTES = 5


def play_audio(file_path):
    """Play an MP3 file."""
    if not os.path.exists(file_path):
        print(f"Error: Audio file '{file_path}' not found!")
        return False

    try:
        pygame.mixer.init()
        pygame.mixer.music.load(file_path)
        pygame.mixer.music.play()

        # Wait for the audio to finish playing
        while pygame.mixer.music.get_busy():
            time.sleep(0.1)

        pygame.mixer.quit()
        return True
    except Exception as e:
        print(f"Error playing audio: {e}")
        return False


def main():
    script_dir = Path(__file__).parent
    audio_path = script_dir / MP3_FILE

    print(f"Audio Player Started")
    print(f"Playing '{audio_path}' every {INTERVAL_MINUTES} minutes")
    print("Press Ctrl+C to stop")

    try:
        while True:
            print(f"\n[{time.strftime('%Y-%m-%d %H:%M:%S')}] Playing audio...")
            play_audio(str(audio_path))
            print(f"Waiting {INTERVAL_MINUTES} minutes until next play...")
            time.sleep(INTERVAL_MINUTES * 60)
    except KeyboardInterrupt:
        print("\nAudio player stopped.")


if __name__ == "__main__":
    main()
