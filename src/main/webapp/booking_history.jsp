<!DOCTYPE html>
<html>
<head>
    <title>Booking History - Officer</title>
    <script src="https://cdn.tailwindcss.com"></script>
</head>
<body class="bg-gray-100">

<div class="max-w-6xl mx-auto p-8 bg-white shadow-lg rounded-lg mt-10">
    <h1 class="text-2xl font-bold mb-6 text-center">Booking History - Officer</h1>

    <!-- Officer Form -->
    <form action="BookingHistoryServlet" method="post" class="mb-8">
        <div class="grid grid-cols-1 md:grid-cols-3 gap-4">
            <input type="text" name="userId" placeholder="Enter User ID"
                   class="border rounded p-2 w-full" required>
            <input type="date" name="startDate" class="border rounded p-2 w-full" required>
            <input type="date" name="endDate" class="border rounded p-2 w-full" required>
        </div>
        <div class="mt-4 text-center">
            <button type="submit" class="bg-blue-600 text-white px-6 py-2 rounded hover:bg-blue-700">
                View Booking History
            </button>
        </div>
    </form>

    <!-- Results Table Placeholder -->
    <table class="w-full border-collapse border border-gray-300">
        <thead class="bg-gray-200">
            <tr>
                <th class="border border-gray-300 p-2">Customer ID</th>
                <th class="border border-gray-300 p-2">Booking ID</th>
                <th class="border border-gray-300 p-2">Booking Date</th>
                <th class="border border-gray-300 p-2">Receiver Name</th>
                <th class="border border-gray-300 p-2">Delivered Address</th>
                <th class="border border-gray-300 p-2">Amount</th>
                <th class="border border-gray-300 p-2">Status</th>
            </tr>
        </thead>
        <tbody>
            <!-- Dynamic rows will be inserted by servlet -->
        </tbody>
    </table>
</div>

</body>
</html>
