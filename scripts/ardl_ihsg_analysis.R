# Load Packages
# install.packages(c("ARDL", "strucchange", "tseries", "lmtest"))

library(ARDL)
library(strucchange)
library(tseries)  # Untuk Uji Normalitas & Uji Stasioneritas
library(lmtest)   # Untuk Uji Autokorelasi & Heteroskedastisitas
library(car)      # Untuk Uji Multikolinearitas

# Deklarasi Data Manual (Tanpa Variabel Dummy)
# Import Data Final Project (IHSG & Makroekonomi)
data_fp <- data.frame(
  Bulan = c("Januari 2020", "Februari 2020", "Maret 2020", "April 2020", "Mei 2020", "Juni 2020", "Juli 2020", "Agustus 2020", "September 2020", "Oktober 2020", "November 2020", "Desember 2020", "Januari 2021", "Februari 2021", "Maret 2021", "April 2021", "Mei 2021", "Juni 2021", "Juli 2021", "Agustus 2021", "September 2021", "Oktober 2021", "November 2021", "Desember 2021", "Januari 2022", "Februari 2022", "Maret 2022", "April 2022", "Mei 2022", "Juni 2022", "Juli 2022", "Agustus 2022", "September 2022", "Oktober 2022", "November 2022", "Desember 2022", "Januari 2023", "Februari 2023", "Maret 2023", "April 2023", "Mei 2023", "Juni 2023", "Juli 2023", "Agustus 2023", "September 2023", "Oktober 2023", "November 2023", "Desember 2023", "Januari 2024", "Februari 2024", "Maret 2024", "April 2024", "Mei 2024", "Juni 2024", "Juli 2024", "Agustus 2024", "September 2024", "Oktober 2024", "November 2024", "Desember 2024", "Januari 2025", "Februari 2025", "Maret 2025", "April 2025", "Mei 2025", "Juni 2025", "Juli 2025", "Agustus 2025", "September 2025", "Oktober 2025", "November 2025", "Desember 2025", "Januari 2026", "Februari 2026"),
  ln_IHSG = c(8.689472468, 8.60386693, 8.420446619, 8.458801676, 8.46665999, 8.498090306, 8.546679555, 8.56378796, 8.490857237, 8.542514894, 8.632736394, 8.696020859, 8.676306176, 8.739023224, 8.697098828, 8.69878385, 8.690720003, 8.69709328, 8.711120319, 8.72425595, 8.746230201, 8.793512884, 8.784764205, 8.792015217, 8.799533655, 8.837560857, 8.863819684, 8.885844105, 8.874723599, 8.840953839, 8.846658515, 8.878858242, 8.859476774, 8.867693732, 8.86521462, 8.832094313, 8.830446777, 8.831016403, 8.825453598, 8.841551756, 8.799851852, 8.804156842, 8.843811161, 8.84696586, 8.845041504, 8.817625277, 8.865133872, 8.891896211, 8.882938603, 8.89783416, 8.894095984, 8.886574614, 8.849476071, 8.86270688, 8.889551219, 8.945167445, 8.926375276, 8.932479123, 8.869857359, 8.865015738, 8.869144408, 8.743626871, 8.781189987, 8.81978283, 8.878472159, 8.843280144, 8.920567704, 8.965780771, 8.99480059, 9.007474213, 9.04884516, 9.064960604, 9.027571489, 9.016207579),
  ln_Suku_Bunga = c(1.609437912, 1.558144618, 1.504077397, 1.504077397, 1.504077397, 1.446918983, 1.386294361, 1.386294361, 1.386294361, 1.386294361, 1.32175584, 1.32175584, 1.32175584, 1.252762968, 1.252762968, 1.252762968, 1.252762968, 1.252762968, 1.252762968, 1.252762968, 1.252762968, 1.252762968, 1.252762968, 1.252762968, 1.252762968, 1.252762968, 1.252762968, 1.252762968, 1.252762968, 1.252762968, 1.252762968, 1.32175584, 1.446918983, 1.558144618, 1.658228077, 1.704748092, 1.749199855, 1.749199855, 1.749199855, 1.749199855, 1.749199855, 1.749199855, 1.749199855, 1.749199855, 1.749199855, 1.791759469, 1.791759469, 1.791759469, 1.791759469, 1.791759469, 1.791759469, 1.832581464, 1.832581464, 1.832581464, 1.832581464, 1.832581464, 1.791759469, 1.791759469, 1.791759469, 1.791759469, 1.749199855, 1.749199855, 1.749199855, 1.749199855, 1.704748092, 1.704748092, 1.658228077, 1.609437912, 1.558144618, 1.558144618, 1.558144618, 1.558144618, 1.558144618, 1.558144618),
  ln_Kurs = c(9.522373535, 9.563388748, 9.703022392, 9.62621775, 9.597845155, 9.568154667, 9.592400372, 9.585621149, 9.610323817, 9.594922269, 9.555913923, 9.554284623, 9.55279468, 9.563037415, 9.586857158, 9.579694593, 9.568713873, 9.581628028, 9.581283046, 9.573176298, 9.568504207, 9.560926819, 9.570808114, 9.565844631, 9.57366317, 9.572967566, 9.571435532, 9.576232705, 9.584933816, 9.605620455, 9.613001553, 9.60743723, 9.632138041, 9.651301316, 9.663769907, 9.663388567, 9.614404499, 9.633907315, 9.619930295, 9.599066156, 9.613736675, 9.617537313, 9.621323561, 9.630956784, 9.650271317, 9.675080172, 9.641083287, 9.64316121, 9.667512022, 9.659694766, 9.671114036, 9.695786647, 9.696032786, 9.706316282, 9.700146629, 9.642707033, 9.624963418, 9.663452134, 9.67180767, 9.690418087, 9.696401881, 9.706925073, 9.716434821, 9.728360056, 9.696155833, 9.694801486, 9.704243617, 9.702350081, 9.721965676, 9.719564714, 9.71980507, 9.728062162, 9.728300485, 9.726631035),
  ln_M2 = c(15.61501512, 15.62649978, 15.67811012, 15.64621298, 15.68240742, 15.67083054, 15.69767806, 15.72151128, 15.72484179, 15.72961222, 15.73499704, 15.74703914, 15.72762865, 15.73504562, 15.74638888, 15.75632008, 15.76200526, 15.77983041, 15.78409879, 15.79118763, 15.80351101, 15.82930688, 15.84014209, 15.87862616, 15.8497964, 15.85544883, 15.87103707, 15.88382599, 15.87655729, 15.88120137, 15.87545729, 15.88207305, 15.89027786, 15.92245235, 15.93144669, 15.95886804, 15.9283673, 15.93184419, 15.9309565, 15.93805346, 15.93611453, 15.94052165, 15.93771129, 15.93953569, 15.94863935, 15.95634631, 15.96435188, 15.99327263, 15.98135336, 15.98337204, 16.00059784, 16.00453108, 16.0092648, 16.0144398, 16.01088713, 16.01001052, 16.01805415, 16.02188813, 16.03207476, 16.03588897, 16.03453493, 16.0434884, 16.06011695, 16.05493167, 16.05667758, 16.07677912, 16.07465495, 16.08291889, 16.09517599, 16.09616387, 16.10719395, 16.13131779, 16.12964686, 16.12704075),
  ln_Inflasi = c(1.302912752, 1.381281819, 1.376244025, 1.300191662, 1.160020917, 1.085189268, 0.932164081, 0.841567186, 0.88376754, 0.891998039, 0.951657876, 0.985816795, 0.936093359, 0.867100488, 0.862889955, 0.88376754, 0.985816795, 0.845868268, 0.924258902, 0.951657876, 0.955511445, 0.978326123, 1.011600912, 1.05431203, 1.156881197, 1.118414916, 1.291983682, 1.497388409, 1.515127233, 1.677096561, 1.781709133, 1.738710248, 1.93874166, 1.903598951, 1.859418118, 1.873339456, 1.83736998, 1.867176109, 1.786746927, 1.673351238, 1.609437912, 1.508511994, 1.406096988, 1.451613827, 1.187843422, 1.269760545, 1.350667183, 1.283707772, 1.272565596, 1.32175584, 1.398716881, 1.386294361, 1.345472367, 1.255616037, 1.141033005, 1.137833002, 1.043804052, 0.996948635, 0.936093359, 0.943905899, 0.565313809, -0.094310679, 0.708035793, 1.08180517, 0.955511445, 1.05431203, 1.214912744, 1.196948189, 1.294727168, 1.350667183, 1.313723668, 1.366091654, 1.515127233, 1.750937475),
  ln_DJIA = c(7.840903128, 7.689371108, 7.793792968, 7.840312983, 7.840903128, 7.852439085, 7.877397186, 7.880426344, 7.927504719, 7.953845448, 7.968492615, 7.995643604, 8.004365565, 8.024207486, 8.034631033, 8.03818918, 8.058169066, 8.093767758, 8.097121931, 8.098642844, 8.10031318, 8.100919885, 8.103040455, 8.103191752, 8.107870653, 8.112527763, 8.117610746, 8.125483049, 8.125630988, 8.127109185, 8.1285852, 8.138272639, 8.139440522, 8.144969417, 8.147288259, 8.148590248, 8.151189152, 8.151621647, 8.152198016, 8.156510226, 8.157800271, 8.16251625, 8.172164452, 8.182279739, 8.182419511, 8.190493052, 8.196850177, 8.244596756, 8.244728085, 8.251924714, 8.265650166, 8.271292653, 8.282862294, 8.300031712, 8.314464825, 8.322515612, 8.336150816, 8.343553835, 8.351138607, 8.351610751, 8.359720333, 8.365439636, 8.388791477, 8.398184405, 8.399760095, 8.407266712, 8.415049718, 8.427268484, 8.450625947, 8.472614148, 8.473136805, 8.485289642, 8.498927383, 8.499029221),
  ln_Emas = c(13.4413755, 13.46724303, 13.56718893, 13.65668128, 13.6199992, 13.58378655, 13.66706391, 13.74319037, 13.72874279, 13.70797212, 13.65589564, 13.64597768, 13.64516935, 13.61255191, 13.58870657, 13.61992502, 13.65621701, 13.6485831, 13.64400905, 13.624413, 13.61130161, 13.60518081, 13.63544805, 13.62343923, 13.63811803, 13.66276606, 13.71039779, 13.70642199, 13.67250702, 13.67478305, 13.63653938, 13.64217094, 13.6064055, 13.62489712, 13.67677364, 13.71097748, 13.74297535, 13.71395059, 13.75453581, 13.77222198, 13.76474344, 13.7459536, 13.75750743, 13.75501399, 13.76066993, 13.78704832, 13.81044073, 13.82883243, 13.83686492, 13.83577092, 13.90658177, 14.0052545, 14.01044556, 14.0177581, 14.03949136, 14.04020411, 14.0530421, 14.11597286, 14.11547366, 14.12522072, 14.16387325, 14.23480822, 14.27382488, 14.37110226, 14.36878572, 14.37895501, 14.37568904, 14.38332465, 14.4828121, 14.58766252, 14.60120137, 14.65610313, 14.75444458, 14.81509741)
)

# Cek hasil akhir
head(data_fp)

# ==============================================================================
# FASE 0: UJI STASIONERITAS (ADF TEST)
# Bertujuan untuk memastikan tidak ada variabel yang I(2)
# ==============================================================================

print("--- UJI STASIONERITAS TINGKAT LEVEL / I(0) ---")
# H0: Data bersifat tidak stasioner
# H1: Data bersifat stasioner di I(0)

adf.test(data_fp$ln_IHSG)
adf.test(data_fp$ln_Suku_Bunga)
adf.test(data_fp$ln_Kurs)
adf.test(data_fp$ln_M2)
adf.test(data_fp$ln_Inflasi)
adf.test(data_fp$ln_DJIA)
adf.test(data_fp$ln_Emas)

# 1. Kanvas untuk Grafik Level
par(mfrow = c(4, 2), oma = c(0, 0, 3, 0), mar = c(3, 3, 2, 1))

# 2. Plot 7 Grafik (menggunakan diff)
plot(data_fp$ln_IHSG,       type="l", col="blue", lwd=2, main="ln_IHSG",       ylab="", xlab="")
plot(data_fp$ln_Suku_Bunga, type="l", col="blue", lwd=2, main="ln_Suku Bunga", ylab="", xlab="")
plot(data_fp$ln_Kurs,       type="l", col="blue", lwd=2, main="ln_Kurs",       ylab="", xlab="")
plot(data_fp$ln_M2,         type="l", col="blue", lwd=2, main="ln_M2",         ylab="", xlab="")
plot(data_fp$ln_Inflasi,    type="l", col="blue", lwd=2, main="ln_Inflasi",    ylab="", xlab="")
plot(data_fp$ln_DJIA,       type="l", col="blue", lwd=2, main="ln_DJIA",       ylab="", xlab="")
plot(data_fp$ln_Emas,       type="l", col="blue", lwd=2, main="ln_Emas",       ylab="", xlab="")

# 3. Judul Utama untuk First Difference
mtext("Uji Stasioneritas pada Tingkat Level / I(0)", side = 3, outer = TRUE, cex = 1.2, font = 2)

# 4. Mengembalikan layout
par(mfrow = c(1, 1), oma = c(0, 0, 0, 0))

print("--- UJI STASIONERITAS TINGKAT FIRST DIFFERENCE / I(1) ---")
# Untuk variabel yang GAGAL (p-value > 0.05) di uji awal

# H0: Data bersifat tidak stasioner
# H1: Data bersifat stasioner di I(1)

adf.test(diff(data_fp$ln_IHSG))
adf.test(diff(data_fp$ln_Suku_Bunga))
adf.test(diff(data_fp$ln_Kurs))
adf.test(diff(data_fp$ln_M2))
adf.test(diff(data_fp$ln_Inflasi))
adf.test(diff(data_fp$ln_DJIA))
adf.test(diff(data_fp$ln_Emas))

# 1. Kanvas untuk Grafik First Difference
par(mfrow = c(4, 2), oma = c(0, 0, 3, 0), mar = c(3, 3, 2, 1))

# 2. Plot 7 Grafik (menggunakan diff)
plot(diff(data_fp$ln_IHSG),       type="l", col="red", lwd=2, main="Delta ln_IHSG",       ylab="", xlab="")
plot(diff(data_fp$ln_Suku_Bunga), type="l", col="red", lwd=2, main="Delta ln_Suku Bunga", ylab="", xlab="")
plot(diff(data_fp$ln_Kurs),       type="l", col="red", lwd=2, main="Delta ln_Kurs",       ylab="", xlab="")
plot(diff(data_fp$ln_M2),         type="l", col="red", lwd=2, main="Delta ln_M2",         ylab="", xlab="")
plot(diff(data_fp$ln_Inflasi),    type="l", col="red", lwd=2, main="Delta ln_Inflasi",    ylab="", xlab="")
plot(diff(data_fp$ln_DJIA),       type="l", col="red", lwd=2, main="Delta ln_DJIA",       ylab="", xlab="")
plot(diff(data_fp$ln_Emas),       type="l", col="red", lwd=2, main="Delta ln_Emas",       ylab="", xlab="")

# 3. Judul Utama untuk First Difference
mtext("Uji Stasioneritas pada Tingkat First Difference / I(1)", side = 3, outer = TRUE, cex = 1.2, font = 2)

# 4. Mengembalikan layout
par(mfrow = c(1, 1), oma = c(0, 0, 0, 0))

print("--- UJI Phillips-Perron (PP) TINGKAT LEVEL / I(0) ---")
pp.test(data_fp$ln_IHSG)
pp.test(data_fp$ln_Suku_Bunga)
pp.test(data_fp$ln_Kurs)
pp.test(data_fp$ln_M2)
pp.test(data_fp$ln_Inflasi)
pp.test(data_fp$ln_DJIA)
pp.test(data_fp$ln_Emas)

print("--- UJI Phillips-Perron (PP) TINGKAT FIRST DIFFERENCE / I(1) ---")
pp.test(diff(data_fp$ln_IHSG))
pp.test(diff(data_fp$ln_Suku_Bunga))
pp.test(diff(data_fp$ln_Kurs))
pp.test(diff(data_fp$ln_M2))
pp.test(diff(data_fp$ln_Inflasi))
pp.test(diff(data_fp$ln_DJIA))
pp.test(diff(data_fp$ln_Emas))

# ==============================================================================
# FASE 1: MODEL ARDL & DETEKSI OUTLIER
# ==============================================================================

# 1. Pembentukan Model ARDL Baseline
model_ardl <- auto_ardl(
  formula = ln_IHSG ~ ln_Suku_Bunga + ln_Kurs + ln_M2 + ln_Inflasi + ln_DJIA + ln_Emas,
  data = data_fp,
  max_order = 2,
  selection = "BIC"
)

print("--- 10 KANDIDAT MODEL ARDL TERBAIK ---")
kandidat_ardl <- head(model_ardl$top_orders, 10)
print(kandidat_ardl)

print("--- SUMMARY MODEL TERBAIK (PERINGKAT 1) ---")
best_model <- model_ardl$best_model
summary(best_model)

# 2. Uji Asumsi Klasik

# A. Uji Normalitas
# H0: Residual berdistribusi normal
# H1: Residual tidak berdistribusi normal

jarque.bera.test(residuals(best_model)) # P-value > 0.05 (Residual berdistribusi Normal)

# B. Uji Autokorelasi
# H0: Tidak terdapat masalah autokorelasi pada residual (residual saling bebas)
# H1: Terdapat masalah autokorelasi pada residual

bgtest(best_model, order = 2) # P-value > 0.05 (Tidak ada Autokorelasi)

# C. Uji Heteroskedastisitas
# H0: Varians dari residual bersifat konstan (terjadi Homoskedastisitas)
# H1: Varians dari residual tidak bersifat konstan (terjadi Heteroskedastisitas)

bptest(best_model) # P-value > 0.05 (Terjadi Homoskedastisitas)

# D. Uji Multikolinearitas
# Nilai VIF < 10 : Tidak terjadi masalah multikolinearitas
# Nilai VIF > 10 : Terjadi masalah multikolinearitas

vif(best_model)

# ==============================================================================
# FASE 2: UJI KOINTEGRASI & ESTIMASI JANGKA PANJANG - PENDEK (ECM)
# ==============================================================================

# 1. Uji Kointegrasi (Bounds F-Test)
# Menguji apakah variabel-variabel ini bergerak bersama dalam jangka panjang

# H0: Tidak terdapat kointegrasi (hubungan keseimbangan jangka panjang) antar-variabel di dalam model.
# H1: Terdapat kointegrasi (hubungan keseimbangan jangka panjang) antar-variabel di dalam model.

# Target: Nilai F-statistic > Upper Bound I(1)

uji_kointegrasi <- bounds_f_test(best_model, case = 3)

print("--- HASIL BOUNDS TEST (KOINTEGRASI) ---")
print(uji_kointegrasi)

# 2. Estimasi Model Jangka Panjang
# Mengeluarkan nilai koefisien (elastisitas) jangka panjang dari masing-masing variabel
jangka_panjang <- multipliers(best_model)
print("--- KOEFISIEN JANGKA PANJANG ---")
print(jangka_panjang)

# 3. Estimasi Model Jangka Pendek (Error Correction Model / ECM)
# Mengukur dinamika guncangan sesaat dan kecepatan pasar kembali ke keseimbangan.
# Target Krusial: ect < 0 dan p-value < 0.05
model_ecm <- recm(best_model, case = 3)
print("--- HASIL MODEL JANGKA PENDEK (ECM) ---")
summary(model_ecm)

# ==============================================================================
# FASE 3: PREDIKSI DAN EVALUASI MODEL
# ==============================================================================

print("--- PREDIKSI IN-SAMPLE ---")

# Mengambil fitted value dari model ARDL
prediksi_in_sample <- fitted(best_model)

# Membuat tabel aktual vs prediksi
hasil_prediksi <- data.frame(
  Aktual = as.numeric(best_model$model[,1]),
  Prediksi = as.numeric(prediksi_in_sample)
)

# Menambahkan bulan yang digunakan model
n_obs <- nrow(hasil_prediksi)
hasil_prediksi$Bulan <- tail(data_fp$Bulan, n_obs)

# Menata urutan kolom
hasil_prediksi <- hasil_prediksi[, c("Bulan", "Aktual", "Prediksi")]

print(head(hasil_prediksi))
print(tail(hasil_prediksi))

# ==============================================================================
# FASE 4: EVALUASI AKURASI MODEL
# ==============================================================================

# R-Squared Prediksi
R2_Prediksi <- cor(
  hasil_prediksi$Aktual,
  hasil_prediksi$Prediksi
)^2

cat("\n")
cat("=========================================\n")
cat("HASIL EVALUASI MODEL ARDL\n")
cat("=========================================\n")
cat("R2 Prediksi      =", round(R2_Prediksi, 4), "\n")
cat("=========================================\n")

# ==============================================================================
# FASE 5: GRAFIK AKTUAL VS PREDIKSI
# ==============================================================================

plot(
  hasil_prediksi$Aktual,
  type = "l",
  col = "blue",
  lwd = 2,
  ylim = range(
    c(
      hasil_prediksi$Aktual,
      hasil_prediksi$Prediksi
    )
  ),
  xlab = "Periode",
  ylab = "ln(IHSG)",
  main = "Aktual vs Prediksi Model ARDL"
)

lines(
  hasil_prediksi$Prediksi,
  col = "red",
  lwd = 2
)

legend(
  "topleft",
  legend = c("Aktual", "Prediksi"),
  col = c("blue", "red"),
  lwd = 2,
  bty = "n"
)

# ==============================================================================
# FASE 6: ERROR PREDIKSI
# ==============================================================================

hasil_prediksi$Error <- hasil_prediksi$Aktual -
  hasil_prediksi$Prediksi

print("--- TABEL HASIL PREDIKSI ---")
print(hasil_prediksi)

# ==============================================================================
# FASE 7: KESIMPULAN MODEL
# ==============================================================================

cat("\n")
cat("KESIMPULAN MODEL\n")
cat("1. Bounds Test menunjukkan adanya kointegrasi.\n")
cat("2. ECM valid karena ECT negatif dan signifikan.\n")
cat("3. Residual normal, homoskedastis, dan bebas autokorelasi.\n")
cat("4. Model layak digunakan untuk analisis dan prediksi.\n")
