from flask import Flask, render_template, request, redirect, url_for, flash, session
from werkzeug.security import generate_password_hash, check_password_hash
import mysql.connector

app = Flask(__name__)
app.secret_key = "change-this-to-a-secret-key"


def get_db_connection():
    return mysql.connector.connect(
        host="127.0.0.1",
        user="root",
        password="",
        database="ecommercedb"
    )


@app.route("/")
def home():
    return "Connected to ecommercedb successfully!"


@app.route("/register", methods=["GET", "POST"])
def register():
    if request.method == "POST":
        username = request.form["username"].strip()
        email = request.form["email"].strip()
        password = request.form["password"]

        if not username or not email or not password:
            flash("All fields are required!", "error")
            return redirect(url_for("register"))

        password_hash = generate_password_hash(password)

        conn = get_db_connection()
        cursor = conn.cursor()

        try:
            sql = """
                INSERT INTO users (Username, Email, Password_Hash)
                VALUES (%s, %s, %s)
            """
            cursor.execute(sql, (username, email, password_hash))
            conn.commit()
            flash("Registration successful! Please log in.", "success")
            return redirect(url_for("login"))

        except mysql.connector.IntegrityError:
            flash("Username or Email already exists!", "error")
            return redirect(url_for("register"))

        finally:
            cursor.close()
            conn.close()

    return render_template("register.html")


@app.route("/login", methods=["GET", "POST"])
def login():
    if request.method == "POST":
        identifier = request.form["identifier"].strip()
        password = request.form["password"]

        conn = get_db_connection()
        cursor = conn.cursor(dictionary=True)

        try:
            sql = """
                SELECT User_ID, Username, Email, Password_Hash
                FROM users
                WHERE Username = %s OR Email = %s
            """
            cursor.execute(sql, (identifier, identifier))
            user = cursor.fetchone()

            if user and check_password_hash(user["Password_Hash"], password):
                session["user_id"] = user["User_ID"]
                session["username"] = user["Username"]
                flash("Login successful!", "success")
                return redirect(url_for("dashboard"))

            else:
                flash("Invalid username/email or password!", "error")
                return redirect(url_for("login"))

        finally:
            cursor.close()
            conn.close()

    return render_template("login.html")


@app.route("/dashboard")
def dashboard():
    if "user_id" not in session:
        flash("Please log in first!", "error")
        return redirect(url_for("login"))

    conn = get_db_connection()
    cursor = conn.cursor(dictionary=True)

    cursor.execute("SELECT * FROM product ORDER BY Product_ID")
    products = cursor.fetchall()

    cursor.close()
    conn.close()

    return render_template(
        "dashboard.html",
        products=products,
        username=session["username"]
    )


@app.route("/add_product", methods=["GET", "POST"])
def add_product():
    if "user_id" not in session:
        return redirect(url_for("login"))

    conn = get_db_connection()
    cursor = conn.cursor(dictionary=True)

    if request.method == "POST":
        cursor.execute("SELECT MAX(Product_ID) AS max_id FROM product")
        result = cursor.fetchone()
        product_id = (result["max_id"] or 0) + 1

        sql = """
            INSERT INTO product
            (Product_ID, Product_Name, Brand, Price, Stock_Quantity,
             Description, Availability_Status, Category_ID, Supplier_ID)
            VALUES (%s, %s, %s, %s, %s, %s, %s, %s, %s)
        """

        values = (
            product_id,
            request.form["product_name"],
            request.form["brand"],
            request.form["price"],
            request.form["stock_quantity"],
            request.form["description"],
            request.form["availability_status"],
            request.form["category_id"],
            request.form["supplier_id"]
        )

        cursor.execute(sql, values)
        conn.commit()

        cursor.close()
        conn.close()

        flash("Product added successfully!", "success")
        return redirect(url_for("dashboard"))

    cursor.execute("SELECT * FROM category")
    categories = cursor.fetchall()

    cursor.execute("SELECT * FROM supplier")
    suppliers = cursor.fetchall()

    cursor.close()
    conn.close()

    return render_template(
        "add_product.html",
        categories=categories,
        suppliers=suppliers
    )


@app.route("/edit_product/<int:product_id>", methods=["GET", "POST"])
def edit_product(product_id):
    if "user_id" not in session:
        return redirect(url_for("login"))

    conn = get_db_connection()
    cursor = conn.cursor(dictionary=True)

    if request.method == "POST":
        sql = """
            UPDATE product
            SET Product_Name = %s,
                Brand = %s,
                Price = %s,
                Stock_Quantity = %s,
                Description = %s,
                Availability_Status = %s,
                Category_ID = %s,
                Supplier_ID = %s
            WHERE Product_ID = %s
        """

        values = (
            request.form["product_name"],
            request.form["brand"],
            request.form["price"],
            request.form["stock_quantity"],
            request.form["description"],
            request.form["availability_status"],
            request.form["category_id"],
            request.form["supplier_id"],
            product_id
        )

        cursor.execute(sql, values)
        conn.commit()

        cursor.close()
        conn.close()

        flash("Product updated successfully!", "success")
        return redirect(url_for("dashboard"))

    cursor.execute(
        "SELECT * FROM product WHERE Product_ID = %s",
        (product_id,)
    )
    product = cursor.fetchone()

    cursor.execute("SELECT * FROM category")
    categories = cursor.fetchall()

    cursor.execute("SELECT * FROM supplier")
    suppliers = cursor.fetchall()

    cursor.close()
    conn.close()

    if not product:
        return "Product not found", 404

    return render_template(
        "edit_product.html",
        product=product,
        categories=categories,
        suppliers=suppliers
    )


@app.route("/delete_product/<int:product_id>", methods=["POST"])
def delete_product(product_id):
    if "user_id" not in session:
        return redirect(url_for("login"))

    conn = get_db_connection()
    cursor = conn.cursor()

    cursor.execute(
        "DELETE FROM product WHERE Product_ID = %s",
        (product_id,)
    )

    conn.commit()
    cursor.close()
    conn.close()

    flash("Product deleted successfully!", "success")
    return redirect(url_for("dashboard"))


@app.route("/logout")
def logout():
    session.clear()
    flash("You have been logged out.", "success")
    return redirect(url_for("login"))


if __name__ == "__main__":
    app.run(debug=True)