const form = document.getElementById('patientForm');

form.addEventListener('submit', async(e)=>{
    e.preventDefault();

    const data = {
        PatientName: document.getElementById('name').value,
        Age: document.getElementById('age').value,
        Gender: document.getElementById('gender').value,
        Phone: document.getElementById('phone').value
    };

    const response = await fetch('http://localhost:5000/patients',{
        method:'POST',
        headers:{
            'Content-Type':'application/json'
        },
        body:JSON.stringify(data)
    });

    const result = await response.text();

    document.getElementById('output').innerHTML = result;
});