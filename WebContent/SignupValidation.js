document.addEventListener('DOMContentLoaded', function() {
    const form = document.querySelector('form');

    form.addEventListener('submit', function(event) {
        console.log('Form submitted');
        event.preventDefault();

        // Clear previous error messages
        clearErrorMessages();

        // Validate first name
        const firstName = form.querySelector('#first_name').value;
        if (!isValidFirstName(firstName)) {
            displayErrorMessage('first_name', 'Please enter a valid first name.');
            return;
        }

        // Validate last name
       const lastName = form.querySelector('#last_name').value;
        if (!isValidLastName(lastName)) {
            displayErrorMessage('last_name', 'Please enter a valid last name.');
            return;
        }

        // Validate email address
        const email = form.querySelector('#email').value;
        if (!isValidEmail(email)) {
            displayErrorMessage('email', 'Please enter a valid email address.');
            return;
        }

        // Validate password
       const password = form.querySelector('#password').value;
        if (!isValidPassword(password)) {
            displayErrorMessage('password', 'Password must be at least 8 characters long.');
            return;
        }

        // Validate confirmed password
        const confirmPassword = form.querySelector('#confirm_password').value;
        if (!isValidConfirmPassword(password, confirmPassword)) {
            displayErrorMessage('confirm_password', 'Passwords do not match.');
            return;
        }

        // Validate gender
        const gender = form.querySelector('#gender').value;
        if (!isValidGender(gender)) {
            displayErrorMessage('gender', 'Please select a gender.');
            return;
        }

        // Validate contact number
        const contact = form.querySelector('#contact').value;
        if (!isValidContact(contact)) {
            displayErrorMessage('contact', 'Please enter a valid contact number.');
            return;
        }

        // Validate address
       const address = form.querySelector('#address').value;
        if (!isValidAddress(address)) {
            displayErrorMessage('address', 'Please enter a valid address.');
            return;
        }

        // Validate country
        const country = form.querySelector('#country').value;
        if (!isValidCountry(country)) {
            displayErrorMessage('country', 'Please enter a valid country.');
            return;
        }

        // Validate city
        const city = form.querySelector('#city').value;
        if (!isValidCity(city)) {
            displayErrorMessage('city', 'Please enter a valid city.');
            return;
        }

        // Validate province
        const province = form.querySelector('#province').value;
        if (!isValidProvince(province)) {
            displayErrorMessage('province', 'Please enter a valid province.');
            return;
        }

        // Validate postal code
        const postalCode = form.querySelector('#postal_code').value;
        if (!isValidPostalCode(postalCode)) {
            displayErrorMessage('postal_code', 'Please enter a valid postal code.');
            return;
        }

        // If all validations pass, you can submit the form or perform further actions
        // Uncomment the following line to submit the form
        form.submit();
    });

    // Validation functions
    function isValidFirstName(firstName) {
        return /^[a-zA-Z]+$/.test(firstName.trim());
    }

   function isValidLastName(lastName) {
        return /^[a-zA-Z]+$/.test(lastName.trim());
    }

    function isValidEmail(email) {
        const regex = /^[^\s@]+@[^\s@]+\.[^\s@]+$/;
        return regex.test(email.trim());
    }

    function isValidPassword(password) {
        return password.length >= 8;
    }

    function isValidConfirmPassword(password, confirmPassword) {
        return password === confirmPassword;
    }

    function isValidGender(gender) {
        return gender !== '';
    }

    function isValidContact(contact) {
        // Add your contact validation logic here
        // For example, contact number length, format requirements, etc.
        //return /^\d+$/.test(contact.trim());
    	return /^\d{10}$/.test(contact.trim());
    }

   function isValidAddress(address) {
        return address.trim() !== '';
    }

    function isValidCountry(country) {
        return /^[a-zA-Z]+$/.test(country.trim());
    }

    function isValidCity(city) {
        return /^[a-zA-Z]+$/.test(city.trim());
    }

    function isValidProvince(province) {
        return /^[a-zA-Z]+$/.test(province.trim());
    }

    function isValidPostalCode(postalCode) {
        // Add your postal code validation logic here
        // For example, postal code length, format requirements, etc.
        return postalCode.trim() !== '';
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
});
