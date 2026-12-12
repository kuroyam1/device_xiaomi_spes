# ROM source patches

color="\033[0;32m"
end="\033[0m"

echo -e "${color}Applying patches${end}"
sleep 1

# Remove pixel headers to avoid conflicts
rm -rf hardware/google/pixel/kernel_headers/Android.bp

# Remove hardware/lineage/compat to avoid conflicts
rm -rf hardware/lineage/compat/Android.bp

# Clone kernel/vendortree/xiaomi-hardware
echo -e "${color}Setup kernel,vendor,xiaomi-hardware tree ${end}"
git clone --depth=1 https://github.com/kuroyam1/kernel_xiaomi_spes.git -b main kernel/xiaomi/spes
git clone --depth=1 https://github.com/kuroyam1/vendor_xiaomi_spes.git -b 13.0 vendor/xiaomi/spes
git clone --depth=1 https://github.com/LineageOS/android_hardware_xiaomi.git -b lineage-20 hardware/xiaomi
git clone --depth=1 https://gitlab.com/arrowos-project/android_vendor_gapps.git -b arrow-13.1 vendor/gapps
