/* =========================
   SIDEBAR TOGGLE
========================= */

function toggleSidebar(){

    const sidebar =
    document.querySelector(".sidebar");

    sidebar.classList.toggle("active");
}

/* =========================
   PRODUCT SEARCH
========================= */

function searchProducts(){

    let input =
    document.getElementById("searchInput").value.toLowerCase();

    let products =
    document.querySelectorAll(".product-box");

    products.forEach(function(product){

        let name =
        product.querySelector(".product-name")
        .innerText
        .toLowerCase();

        if(name.includes(input)){

            product.style.display = "block";

        }else{

            product.style.display = "none";

        }

    });
}

/* =========================
   PRODUCT FILTER
========================= */

function filterCategory(category){

    let products =
    document.querySelectorAll(".product-box");

    products.forEach(function(product){

        let productCategory =
        product.getAttribute("data-category");

        if(category === "all" ||
           productCategory === category){

            product.style.display = "block";

        }else{

            product.style.display = "none";

        }

    });
}

/* =========================
   IMAGE PREVIEW
========================= */

function previewImage(event){

    const preview =
    document.getElementById("preview");

    preview.src =
    URL.createObjectURL(event.target.files[0]);

    preview.style.display = "block";
}

/* =========================
   ADD TO CART MESSAGE
========================= */

function addToCart(){

    alert("Product added to cart successfully!");
}

/* =========================
   ADD TO WISHLIST MESSAGE
========================= */

function addToWishlist(){

    alert("Product added to wishlist!");
}

/* =========================
   PAYMENT SUCCESS
========================= */

function paymentSuccess(){

    alert("Payment completed successfully!");
}

/* =========================
   DELETE CONFIRMATION
========================= */

function confirmDelete(){

    return confirm(
    "Are you sure you want to remove this product?"
    );
}

/* =========================
   LOADER
========================= */

window.addEventListener("load", function(){

    const loader =
    document.getElementById("loader");

    if(loader){

        loader.style.display = "none";

    }

});

/* =========================
   SCROLL TO TOP
========================= */

function scrollTopButton(){

    window.scrollTo({
        top:0,
        behavior:"smooth"
    });

}

/* =========================
   FORM VALIDATION
========================= */

function validateForm(){

    let inputs =
    document.querySelectorAll("input[required]");

    for(let i=0;i<inputs.length;i++){

        if(inputs[i].value.trim()===""){

            alert("Please fill all required fields");

            return false;
        }
    }

    return true;
}

/* =========================
   PRICE FORMAT
========================= */

function formatPrice(price){

    return "₹ " +
    Number(price).toLocaleString("en-IN");

}

/* =========================
   LIVE CLOCK
========================= */

function updateClock(){

    const clock =
    document.getElementById("clock");

    if(clock){

        let now =
        new Date();

        clock.innerHTML =
        now.toLocaleTimeString();

    }

}

setInterval(updateClock,1000);

/* =========================
   DARK MODE TOGGLE
========================= */

function toggleDarkMode(){

    document.body.classList.toggle("light-mode");

}

/* =========================
   PRODUCT QUANTITY
========================= */

function increaseQuantity(){

    let qty =
    document.getElementById("quantity");

    qty.value =
    parseInt(qty.value)+1;
}

function decreaseQuantity(){

    let qty =
    document.getElementById("quantity");

    if(parseInt(qty.value)>1){

        qty.value =
        parseInt(qty.value)-1;

    }
}

/* =========================
   SUCCESS POPUP
========================= */

function showSuccess(message){

    const popup =
    document.createElement("div");

    popup.innerHTML = message;

    popup.style.position = "fixed";
    popup.style.top = "20px";
    popup.style.right = "20px";
    popup.style.background = "#22c55e";
    popup.style.color = "white";
    popup.style.padding = "16px 24px";
    popup.style.borderRadius = "12px";
    popup.style.zIndex = "9999";

    document.body.appendChild(popup);

    setTimeout(function(){

        popup.remove();

    },3000);
}