import React from "react";

function App() {
  const sendHi = async () => {
    try {
      const response = await fetch("http://localhost:5000/hi", {
        method: "POST",
        headers: {
          "Content-Type": "application/json",
        },
        body: JSON.stringify({ message: "Hi" }),
      });

      const data = await response.json();
      console.log("Response from backend:", data);
      alert(`Backend says: ${data.reply}`);
    } catch (error) {
      console.error("Error sending Hi:", error);
    }
  };

  return (
    <div style={{ textAlign: "center", marginTop: "50px" }}>
      <button onClick={sendHi}>Send Hi</button>
    </div>
  );
}

export default App;
