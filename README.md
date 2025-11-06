# 🔐 Digital Safety Locker (VHDL Project)

This project simulates a digital safety locker system designed using VHDL components. The system allows users to input a password, compare it with a stored value, and unlock the locker if the code is correct. It utilizes combinational and sequential logic, debouncing for push buttons, and seven-segment display output.

---

## 📁 Project Structure

| File / Module                     | Description |
|----------------------------------|-------------|
| `3 to 8 Binary Decoder.vhd`      | Converts 3-bit input to one-hot 8-bit output to select memory or control lines. |
| `4 bit Equality Comparator.vhd`  | Compares two 4-bit values and outputs 1 if equal (used for password checking). |
| `16x1 MUX.vhd`                   | Selects one of sixteen input bits based on a 4-bit selector. |
| `Hexa to 7 Segments Decoder.vhd` | Displays hexadecimal inputs (0–F) on 7-segment display. |
| `Store Register.vhd`             | Holds or loads 4-bit password input using clock and control signals. |
| `Debouncer.vhd`                  | Removes noise/glitches from physical push button input using flip-flops and clock division. |
| `project.circ`                   | Logisim / circuit-level schematic to simulate hardware connection. |

---

## ⚙️ How It Works

1. User enters a **4-digit password** using switches or buttons.  
2. The input is **stored in a register**.  
3. The stored password is **compared to a preset correct code** using a 4-bit comparator.  
4. If equal → **Locker unlocks** (LED/display shows success).  
5. If wrong → Error indicator or retry logic.  
6. Debouncer ensures clean and stable button pressing.  
7. Output is visually displayed using **7-segment displays** and LEDs.

---

## 🛠️ Tools & Technologies

- **VHDL (Xilinx / Vivado / Quartus / ModelSim)**
- **Logisim** (for `.circ` simulation)
- **FPGA / Digital logic fundamentals**
- Seven-segment displays, binary decoders, multiplexers, registers

---

## 🚀 How to Run

1. Open all `.vhd` files in **Vivado / ModelSim / Quartus**.  
2. Create a new project and add these source files.  
3. Set your **top-level entity** (if you have a main file).  
4. Simulate behavior or implement on FPGA.  
5. (Optional) Open `project.circ` in **Logisim** to visualize circuit.

---

## ✅ Future Improvements

- Add reattempt limit & “lockout” feature  
- Add EEPROM for storing password permanently  
- Add serial communication or keypad integration  
- Improve UI on seven-segment displays (e.g., blinking effects)

---

## 👩‍💻 Author

Developed by **Andreea Petrisor** as a digital systems design project.

---

### 📄 License

This project is open-source and free to use.
