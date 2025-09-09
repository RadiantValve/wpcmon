from flask import Flask, jsonify

app = Flask(__name__)

# Status der 6 Trigger (False = inaktiv, True = aktiv)
triggers = {i: False for i in range(1, 7)}

@app.route("/trigger/<int:num>")
def set_trigger(num):
    if 1 <= num <= 6:
        triggers[num] = True
        return f"Trigger {num} aktiviert\n"
    return "Ungültiger Trigger\n", 400

@app.route("/trigger_status/<int:num>")
def get_trigger(num):
    if 1 <= num <= 6:
        if triggers[num]:
            triggers[num] = False  # Trigger direkt zurücksetzen
            return jsonify({"active": True})
        else:
            return jsonify({"active": False})
    return jsonify({"error": "Ungültiger Trigger"}), 400

if __name__ == "__main__":
    app.run(host="0.0.0.0", port=5000)
