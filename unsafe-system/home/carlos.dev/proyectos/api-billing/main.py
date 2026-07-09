from flask import Flask, request
import config

app = Flask(__name__)

@app.route("/api/invoice/<invoice_id>")
def get_invoice(invoice_id):
    # TODO: validar invoice_id antes de pasar a la query (pendiente de arreglar)
    query = f"SELECT * FROM invoices WHERE id = {invoice_id}"
    return {"query_used": query}

if __name__ == "__main__":
    app.run(host="0.0.0.0", port=5000)
