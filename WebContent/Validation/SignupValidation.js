document.addEventListener('DOMContentLoaded', function() {
    const form = document.querySelector('form');

    form.addEventListener('submit', function(event) {
        console.log('Form submitted');
        event.preventDefault();

        // Clear previous error messages
        clearErrorMessages();

        // Validate first name
        const firstName = form.querySelector('#name').value;
        if (!isValidFirstName(firstName)) {
            displayErrorMessage('name', 'Please enter a valid name.');
            return;
        }

        // Validate email address
        const email = form.querySelector('#email').value;
        if (!isValidEmail(email)) {
            displayErrorMessage('email', 'Please enter a valid email address.');
            return;
        }

        // Validate contact number
        const contact = form.querySelector('#contact').value;
        if (!isValidContact(contact)) {
            displayErrorMessage('contact', 'Please enter a valid contact number.');
            return;
        }

        // Validate age
        const age = form.querySelector('#age').value;
        if (!isValidAge(age)) {
            displayErrorMessage('age', 'Please enter a valid age.');
            return;
        }

        // Validate sports
        const sports = form.querySelector('#sports').value;
        if (sports === '') {
            displayErrorMessage('sports', 'Please select a sport.');
            return;
        }

        // If all validations pass, you can submit the form or perform further actions
        // Uncomment the following line to submit the form
        form.submit();
    });

    // Validation functions
    function isValidFirstName(firstName) {
        return /^[a-zA-Z ]+$/.test(firstName.trim());
    }

    function isValidEmail(email) {
        const regex = /^[^\s@]+@[^\s@]+\.[^\s@]+$/;
        return regex.test(email.trim());
    }

    function isValidContact(contact) {
        return /^\d{10}$/.test(contact.trim());
    }

    function isValidAge(age) {
        return age >= 0; // Adjust as needed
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
