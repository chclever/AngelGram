import os
import sys
from PIL import Image

NEW_LOGO_PATH = "new_logo.jpg"
VALID_EXTENSIONS = (".png", ".jpg", ".jpeg")


def process_file(file_path: str, base_logo: Image.Image):
    try:
        if "default" in file_path.lower():
            with Image.open(file_path) as target_img:
                target_size = target_img.size
                target_format = target_img.format or (
                    "PNG" if file_path.lower().endswith(".png") else "JPEG"
                )

            resized = base_logo.resize(target_size, Image.Resampling.LANCZOS)
            resized.save(file_path, format=target_format, quality=95)
            print(f"[OK] {file_path} -> {target_size[0]}x{target_size[1]} ({target_format})")
    except Exception as e:
        print(f"[ОШИБКА] {file_path}: {e}")


def main(target: str):
    if not os.path.exists(NEW_LOGO_PATH):
        print(f"Ошибка: исходник '{NEW_LOGO_PATH}' не найден.")
        return

    if not os.path.exists(target):
        print(f"Ошибка: путь '{target}' не найден.")
        return

    with Image.open(NEW_LOGO_PATH) as img:
        base_logo = img.convert("RGB")

    # Если передан один файл
    if os.path.isfile(target):
        if target.lower().endswith(VALID_EXTENSIONS):
            process_file(target, base_logo)
        else:
            print("Файл должен быть формата .png или .jpg")
        return

    # Если передана папка — проходим по всем вложенным файлам
    count = 0
    for root, _, files in os.walk(target):
        for file in files:
            if file.lower().endswith(VALID_EXTENSIONS):
                # Пропускаем системные стрелки/интерфейс, если нужно, или меняем всё
                full_path = os.path.join(root, file)
                process_file(full_path, base_logo)
                count += 1

    print(f"\nГотово! Обработано файлов: {count}")


if __name__ == "__main__":
    if len(sys.argv) < 2:
        print("Использование: python changePhoto.py <путь_к_файлу_или_папке>")
    else:
        main(sys.argv[1])
