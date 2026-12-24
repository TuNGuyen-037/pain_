<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Trình chỉnh sửa ảnh</title>
    <script src="https://cdn.tailwindcss.com"></script>
    <style>
        @import url('https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700&display=swap');
        body {
            font-family: 'Inter', sans-serif;
            background-color: #f3f4f6;
        }
        .container {
            max-width: 900px;
            margin: auto;
        }
        .card {
            background-color: white;
            padding: 2rem;
            border-radius: 1rem;
            box-shadow: 0 4px 6px rgba(0, 0, 0, 0.1);
        }
        input[type="range"]::-webkit-slider-thumb {
            -webkit-appearance: none;
            appearance: none;
            width: 20px;
            height: 20px;
            background: #2563eb;
            cursor: pointer;
            border-radius: 50%;
        }
        input[type="range"]::-moz-range-thumb {
            width: 20px;
            height: 20px;
            background: #2563eb;
            cursor: pointer;
            border-radius: 50%;
        }
    </style>
</head>
<body class="bg-gray-100 flex items-center justify-center min-h-screen p-4">

    <div class="container text-center">
        <div class="card">
            <h1 class="text-3xl font-bold mb-4 text-gray-800">Chỉnh sửa ảnh</h1>
            <p class="text-gray-600 mb-6">Sử dụng các thanh trượt để điều chỉnh hình ảnh của bạn.</p>

            <div class="flex flex-col items-center">
                <img id="myImage" src="https://placehold.co/600x800/e5e7eb/000?text=Tải+ảnh+lên" alt="Hình ảnh cần chỉnh sửa" class="rounded-lg shadow-lg mb-8 w-full max-h-[70vh] object-contain">

                <div class="w-full space-y-4">
                    <div class="flex flex-col md:flex-row items-center justify-between p-4 bg-gray-50 rounded-lg">
                        <label for="brightnessSlider" class="font-medium text-gray-700 w-32 text-left md:text-right">Độ sáng:</label>
                        <input type="range" id="brightnessSlider" min="0" max="200" value="100" class="w-full md:w-auto flex-grow h-2 bg-gray-200 rounded-lg appearance-none cursor-pointer">
                        <span id="brightnessValue" class="text-sm text-gray-500 font-mono w-10 text-right">100%</span>
                    </div>

                    <div class="flex flex-col md:flex-row items-center justify-between p-4 bg-gray-50 rounded-lg">
                        <label for="contrastSlider" class="font-medium text-gray-700 w-32 text-left md:text-right">Độ tương phản:</label>
                        <input type="range" id="contrastSlider" min="0" max="200" value="100" class="w-full md:w-auto flex-grow h-2 bg-gray-200 rounded-lg appearance-none cursor-pointer">
<span id="contrastValue" class="text-sm text-gray-500 font-mono w-10 text-right">100%</span>
                    </div>

                    <div class="flex flex-col md:flex-row items-center justify-between p-4 bg-gray-50 rounded-lg">
                        <label for="saturateSlider" class="font-medium text-gray-700 w-32 text-left md:text-right">Độ bão hòa:</label>
                        <input type="range" id="saturateSlider" min="0" max="200" value="100" class="w-full md:w-auto flex-grow h-2 bg-gray-200 rounded-lg appearance-none cursor-pointer">
                        <span id="saturateValue" class="text-sm text-gray-500 font-mono w-10 text-right">100%</span>
                    </div>
                </div>

                <div class="mt-8 flex flex-col md:flex-row justify-center items-center space-y-4 md:space-y-0 md:space-x-4 w-full">
                    <input type="file" id="imageUploader" accept="image/*" class="hidden">
                    <label for="imageUploader" class="cursor-pointer bg-blue-600 hover:bg-blue-700 text-white font-bold py-3 px-6 rounded-full shadow-lg transition-transform duration-200 transform hover:scale-105 w-full md:w-auto text-center">Tải ảnh lên</label>

                    <button id="saveButton" class="bg-green-600 hover:bg-green-700 text-white font-bold py-3 px-6 rounded-full shadow-lg transition-transform duration-200 transform hover:scale-105 w-full md:w-auto">Lưu ảnh</button>
                </div>

            </div>
        </div>
    </div>

    <script>
        document.addEventListener('DOMContentLoaded', () => {
            const imageElement = document.getElementById('myImage');
            const brightnessSlider = document.getElementById('brightnessSlider');
            const contrastSlider = document.getElementById('contrastSlider');
            const saturateSlider = document.getElementById('saturateSlider');
            const imageUploader = document.getElementById('imageUploader');
            const saveButton = document.getElementById('saveButton');
            const brightnessValue = document.getElementById('brightnessValue');
            const contrastValue = document.getElementById('contrastValue');
            const saturateValue = document.getElementById('saturateValue');

            let uploadedImageSrc = null;

            // Function to apply filters
            function applyFilters() {
                const brightness = brightnessSlider.value / 100;
                const contrast = contrastSlider.value / 100;
                const saturate = saturateSlider.value / 100;
                imageElement.style.filter = `brightness(${brightness}) contrast(${contrast}) saturate(${saturate})`;
                brightnessValue.textContent = `${brightnessSlider.value}%`;
                contrastValue.textContent = `${contrastSlider.value}%`;
                saturateValue.textContent = `${saturateSlider.value}%`;
            }

            // Event listeners for sliders
brightnessSlider.addEventListener('input', applyFilters);
            contrastSlider.addEventListener('input', applyFilters);
            saturateSlider.addEventListener('input', applyFilters);

            // Event listener for image upload
            imageUploader.addEventListener('change', (event) => {
                const file = event.target.files[0];
                if (file) {
                    const reader = new FileReader();
                    reader.onload = (e) => {
                        imageElement.src = e.target.result;
                        uploadedImageSrc = e.target.result;
                        // Reset filters
                        brightnessSlider.value = 100;
                        contrastSlider.value = 100;
                        saturateSlider.value = 100;
                        applyFilters();
                    };
                    reader.readAsDataURL(file);
                }
            });

            // Event listener for save button
            saveButton.addEventListener('click', () => {
                if (!uploadedImageSrc) {
                    alert('Vui lòng tải ảnh lên trước khi lưu.');
                    return;
                }

                // Create a canvas to draw the filtered image
                const canvas = document.createElement('canvas');
                const ctx = canvas.getContext('2d');
                canvas.width = imageElement.naturalWidth;
                canvas.height = imageElement.naturalHeight;

                // Apply the same filters to the canvas context
                const brightness = brightnessSlider.value / 100;
                const contrast = contrastSlider.value / 100;
                const saturate = saturateSlider.value / 100;
                ctx.filter = `brightness(${brightness}) contrast(${contrast}) saturate(${saturate})`;

                // Draw the image onto the canvas
                ctx.drawImage(imageElement, 0, 0, canvas.width, canvas.height);

                // Create a download link for the canvas content
                const link = document.createElement('a');
                link.download = 'edited_image.png';
                link.href = canvas.toDataURL('image/png');
                document.body.appendChild(link);
                link.click();
                document.body.removeChild(link);
            });
            
            // Initial call to set the filter on the placeholder image
            applyFilters();
        });
    </script>

</body>
</html>
