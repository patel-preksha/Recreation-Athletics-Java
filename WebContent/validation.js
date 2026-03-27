// validation.js

document.addEventListener('DOMContentLoaded', function() {
    const form = document.querySelector('form');

    form.addEventListener('submit', function(event) {
    	console.log('Form submitted');
        event.preventDefault();

        // Clear previous error messages
        clearErrorMessages();

        // Validate card number (16 digits)
        const cardNumber = form.querySelector('#cardNumber').value;
        if (!isValidCardNumber(cardNumber)) {
            displayErrorMessage('cardNumber', 'Invalid card number. Please enter a valid 16-digit card number.');
            return;
        }

        // Validate expiry date (MM/YY format)
        const expiryDate = form.querySelector('#expiryDate').value;
        if (!isValidExpiryDate(expiryDate)) {
            displayErrorMessage('expiryDate', 'Invalid expiry date. Please enter a valid date in MM/YY format.');
            return;
        }

        // Validate CVV (3 digits)
        const cvv = form.querySelector('#cvv').value;
        if (!isValidCVV(cvv)) {
            displayErrorMessage('cvv', 'Invalid CVV. Please enter a valid 3-digit CVV.');
            return;
        }

        // Validate cardholder name
        const cardHolderName = form.querySelector('#cardHolderName').value;
        if (!isValidCardHolderName(cardHolderName)) {
            displayErrorMessage('cardHolderName', 'Invalid cardholder name. Please enter a valid name.');
            return;
        }

        // Validate billing address
        const billingAddress = form.querySelector('#billingAddress').value;
        if (!isValidBillingAddress(billingAddress)) {
            displayErrorMessage('billingAddress', 'Invalid billing address. Please enter a valid address.');
            return;
        }

        // If all validations pass, you can submit the form or perform further actions
        // Uncomment the following line to submit the form
         form.submit();
    });

    // Validation functions
    function isValidCardNumber(cardNumber) {
        return /^\d{16}$/.test(cardNumber);
    }

    function isValidExpiryDate(expiryDate) {
        //return /^((0[1-9])|(1[0-2]))\/\d{2}$/.test(expiryDate);
    	// Check if the expiry date matches the MM/YY format
       
    	if (!/^((0[1-9])|(1[0-2]))\/\d{2}$/.test(expiryDate)) {
            return false;
        }

        // Extract the month and year parts from the expiry date
        const [month, year] = expiryDate.split('/').map(part => parseInt(part, 10));

        // Validate the month
        if (month < 1 || month > 12) {
            return false;
        }if (year < 24 ) {
            return false;
        }

        

        return true; // Both month and year are valid
    }

    function isValidCVV(cvv) {
        return /^\d{3}$/.test(cvv);
    }

    function isValidCardHolderName(cardHolderName) {
        return /^[a-zA-Z\s]+$/.test(cardHolderName);
    }

    function isValidBillingAddress(billingAddress) {
        // You can add more specific validation rules for the address if needed
        return billingAddress.trim() !== '';
    }

    // Display error messages below the respective input fields
    function displayErrorMessage(fieldId, message) {
        const field = form.querySelector(`#${fieldId}`);
        const errorMessage = document.createElement('div');
        errorMessage.className = 'error-message';
        errorMessage.textContent = message;
        field.parentNode.appendChild(errorMessage);
    }

    // Clear all error messages
    function clearErrorMessages() {
        const errorMessages = form.querySelectorAll('.error-message');
        errorMessages.forEach(message => message.remove());
    }
    
    
    
    function isValidCardNumber(cardNumber) {
        console.log('Checking card number:', cardNumber);
        const isValid = /^\d{16}$/.test(cardNumber);
        console.log('Is valid card number?', isValid);
        return isValid;
    }
});
