// netlify/functions/book-appointment.js
// Serverless function for additional server-side validation
// (The frontend also writes directly to Supabase via the JS client)
// This provides an alternative API endpoint with server-side logic

const { createClient } = require('@supabase/supabase-js');

const supabase = createClient(
  process.env.SUPABASE_URL,
  process.env.SUPABASE_SERVICE_KEY // Use service key on server side
);

exports.handler = async (event) => {
  if (event.httpMethod !== 'POST') {
    return { statusCode: 405, body: JSON.stringify({ error: 'Method not allowed' }) };
  }

  try {
    const body = JSON.parse(event.body);

    // Validate required fields
    const required = ['customer_name', 'customer_email', 'customer_phone',
                      'motorcycle_brand', 'motorcycle_model',
                      'service_name', 'service_category',
                      'appointment_date', 'appointment_time'];

    for (const field of required) {
      if (!body[field]) {
        return {
          statusCode: 400,
          body: JSON.stringify({ error: `Missing required field: ${field}` })
        };
      }
    }

    // Check for conflicting appointments (same date/time)
    const { data: existing } = await supabase
      .from('appointments')
      .select('id')
      .eq('appointment_date', body.appointment_date)
      .eq('appointment_time', body.appointment_time)
      .not('status', 'eq', 'cancelled');

    if (existing && existing.length >= 3) {
      return {
        statusCode: 409,
        body: JSON.stringify({ error: 'This time slot is fully booked. Please choose another.' })
      };
    }

    // Insert appointment
    const { data, error } = await supabase
      .from('appointments')
      .insert([body])
      .select()
      .single();

    if (error) throw error;

    return {
      statusCode: 200,
      headers: { 'Content-Type': 'application/json' },
      body: JSON.stringify({
        success: true,
        booking_ref: data.booking_ref,
        appointment: data
      })
    };

  } catch (err) {
    console.error('Booking error:', err);
    return {
      statusCode: 500,
      body: JSON.stringify({ error: 'Failed to create booking. Please try again.' })
    };
  }
};
