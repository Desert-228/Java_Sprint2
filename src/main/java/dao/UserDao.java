package dao;

import java.sql.Connection;
import java.sql.Date;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Timestamp;
import java.text.ParseException;
import java.text.SimpleDateFormat;
import java.time.LocalDateTime;
import java.util.ArrayList;
import java.util.List;

import com.mysql.cj.protocol.Resultset;

import model.Booking;
import model.TrackingStatus;
import model.User;

public class UserDao {
	
	private String jdbcUrl = "jdbc:mysql://localhost:3306/parcel_management";
	private String user = "root";
	private String pass = "Simham@228";
	
	private String INSERTUSERS = "INSERT INTO USERS VALUES(?,?,?,?,?,?,?,?,?)";
	private String GETUSERBYID = "SELECT * FROM USERS WHERE userId=?";
	private String USERBOOKING = "INSERT INTO BOOKING VALUES(?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?)";
	private String GETBOOKINGBYID = "SELECT * FROM BOOKING WHERE booking_id=?";
	private String GETBOOKINGDETAILSOFUSER = "SELECT * FROM BOOKING WHERE user_id=?";
	private String DELIVERYUPADTE = "UPDATE BOOKING SET delivery_status=? WHERE booking_id=?";
    private String PICKUPDROPOFFUPDATE = "UPDATE BOOKING SET pickup_time=?, dropoff_time=?, delivery_status=? WHERE booking_id=?";

	
    private String SELECT_ALL_BOOKINGS_SQL  = "SELECT * FROM BOOKING";
	
    public void getAllBookings() {
    	 
    	try(
    	  Connection  connection = getConnection();
    	  PreparedStatement ps = connection.prepareStatement(SELECT_ALL_BOOKINGS_SQL);
    	 ){
    		
    		ResultSet rs = ps.executeQuery();
    		
    		while(rs.next()) {
    		   System.out.println(rs.getString("delivery_status"));	
    		}
    		
    	}catch(SQLException e) {
    		 e.printStackTrace();
    	}
    }
    
    
	 private Connection getConnection() {
		  Connection connection = null;
		  
		  try {
			  Class.forName("com.mysql.cj.jdbc.Driver");
			  connection = DriverManager.getConnection(jdbcUrl, user, pass);
		  }
		  catch(SQLException e) {
			  e.printStackTrace();
		  }
		  catch(ClassNotFoundException e) {
			  e.printStackTrace();
		  }
		  return connection;
	 }
	 
	 
	 
	 public void registerUser(User u){
		 try(
			   Connection connection = this.getConnection();
			   PreparedStatement pstm = connection.prepareStatement(INSERTUSERS);	 
		   ){
			 
			 pstm.setInt(1, u.getUserid());
			 pstm.setString(2,u.getName());
			 pstm.setString(3, u.getEmail());
			 pstm.setString(4, u.getCode());
			 pstm.setString(5,u.getMobile());
			 pstm.setString(6, u.getAddress());
			 pstm.setString(7, u.getPassword());
			 pstm.setString(8, u.getPreferences());
			 pstm.setString(9, u.getRole());
			 
			 pstm.executeUpdate();
			 
		 }catch(Exception ex) {
			  ex.printStackTrace();
		 }
	 }
	 
	 public User getuserbyId(int uid) {
		 User k = null;
		 try(
				 Connection connection = this.getConnection();
				 PreparedStatement pstm = connection.prepareStatement(GETUSERBYID);	 
		){
			 
			 pstm.setInt(1, uid);
			 
			 ResultSet rs = pstm.executeQuery();
			 while(rs.next()) {
				 int id = rs.getInt("userid");
				   String name = rs.getString("name");
				   String email = rs.getString("email");
				   String code = rs.getString("code");
				   String mobile = rs.getString("mobile");
				   String address = rs.getString("address");
				   String password = rs.getString("password");
				   String preferences = rs.getString("preferences");
				   String role = rs.getString("role");
				   k = new User(name, email, code, mobile, address, id, password, preferences,role);
			 }
 
		 }
		 catch(Exception e) {
			 e.printStackTrace();
		 }
		 return k;
	 }
	 
	 
	 public Double costCalculation() {
		 
		 double base_cost = 50;
		  
		 double cost = base_cost*5;
		 
		return cost;
		 
	 }
	 
	 
	 
	 public void userBooking(Booking b) {
		 try(
				 Connection c = this.getConnection();
				   PreparedStatement pstm = c.prepareStatement(USERBOOKING);
				 ){
			 	UserDao dao = new UserDao();
			 	User u = dao.getuserbyId(b.getUserId());
			 	pstm.setInt(1, b.getBookingId());
			 	
			 	pstm.setInt(2, b.getUserId());
			 	pstm.setString(3, u.getName());
			 	pstm.setString(4, u.getAddress());
			 	pstm.setString(5, u.getMobile());
			 	pstm.setString(6, b.getRec_name());
			 	pstm.setString(7, b.getRec_address());
		        pstm.setString(8, b.getRec_pin());
		        pstm.setString(9, b.getRec_mobile());
		        pstm.setDouble(10, b.getWeight()); 
		        pstm.setString(11, b.getDescription()); 
		        pstm.setString(12, b.getDeliverytype()); 
		        pstm.setString(13, b.getPackingpref());
		        
		        pstm.setTimestamp(14, b.getPickuptime()); 
		        pstm.setTimestamp(15, b.getDropofftime()); 

		        pstm.setDouble(16, b.getServicecost()); 

		        pstm.setTimestamp(17, b.getPayment_time()); 
		        pstm.setString(18, b.getTrackingStatus().name());

		        pstm.executeUpdate();
			 	
			 
		 } catch (SQLException e) {
			
			e.printStackTrace();
		}
	 }
	 
	 
	 public Booking trackbyBookingId(int bookingId) {
		    Booking booking = null;
		    try (Connection conn = getConnection();
		         PreparedStatement ps = conn.prepareStatement(GETBOOKINGBYID)) {

		        ps.setInt(1, bookingId);
		        ResultSet rs = ps.executeQuery();

		        if (rs.next()) {
		            booking = new Booking();
		            booking.setBookingId(rs.getInt("booking_id"));
		            booking.setSender_name(rs.getString("sender_name"));
		            booking.setSender_address(rs.getString("sender_address"));
		            booking.setSender_contact(rs.getString("sender_contact"));
		            booking.setRec_name(rs.getString("rec_name"));
		            booking.setRec_address(rs.getString("rec_address"));
		            booking.setRec_mobile(rs.getString("rec_mobile"));
		            booking.setPickuptime(rs.getTimestamp("pickup_time"));
		            booking.setDropofftime(rs.getTimestamp("dropoff_time"));
		            booking.setPayment_time(rs.getTimestamp("payment_time"));
		            booking.setTrackingStatus(TrackingStatus.valueOf(rs.getString("delivery_status")));
		        }

		    } catch (SQLException e) {
		        e.printStackTrace();
		    }
		    return booking;
		}


	 
	 	 
	 
	 
	 public List<Booking> getUserBooking(int userId) {
		    List<Booking> bookingDetails = new ArrayList<>();

		    try (
		        Connection connection = this.getConnection();
		        PreparedStatement preparedStatement = connection.prepareStatement(GETBOOKINGDETAILSOFUSER);
		    ) {
		        preparedStatement.setInt(1, userId);
		        ResultSet rs = preparedStatement.executeQuery();

		        while (rs.next()) {
		            int bid = rs.getInt("booking_id");
		            int uid = rs.getInt("user_id");
		            String sname = rs.getString("sender_name");
		            String saddress = rs.getString("sender_address");
		            String scontact = rs.getString("sender_contact");
		            String rname = rs.getString("rec_name");
		            String raddress = rs.getString("rec_address");
		            String rpin = rs.getString("rec_pin");
		            String rmobile = rs.getString("rec_mobile");
		            double weight = rs.getDouble("weight");
		            String desc = rs.getString("description");
		            String dtype = rs.getString("delivery_type");
		            String ptype = rs.getString("packing_pref");

		            Timestamp ptime = rs.getTimestamp("pickup_time");
		            Timestamp dtime = rs.getTimestamp("dropoff_time");
		            Timestamp paytime = rs.getTimestamp("payment_time");

		            double scost = rs.getDouble("service_cost");
		            TrackingStatus t = TrackingStatus.valueOf(rs.getString("delivery_status"));

		            Booking b = new Booking(
		                bid, uid, sname, saddress, scontact, rname, raddress, rpin,
		                rmobile, weight, desc, dtype, ptype, ptime, dtime, scost,
		                paytime, t
		            );

		            bookingDetails.add(b);
		        }

		    } catch (Exception e) {
		        e.printStackTrace();
		    }
		    return bookingDetails;
		}

	 
	 public void updateDeliveryStatus(int bid,String status) {
		 
		 try(
				 Connection connection = this.getConnection();
				   PreparedStatement preparedStatement = connection.prepareStatement(DELIVERYUPADTE);
				 ){
			 preparedStatement.setString(1, status);
			 preparedStatement.setInt(2, bid);
			 
			 
			 preparedStatement.executeUpdate();
			 
		 }
		 catch(SQLException e) {
			 e.printStackTrace();
		 }
		 
	 }
	 
	 public void updateDeliveryDate(int bookingId, LocalDateTime pickup, LocalDateTime dropoff) {
		    try (
		        Connection connection = this.getConnection();
		        PreparedStatement preparedStatement = connection.prepareStatement(PICKUPDROPOFFUPDATE);
		    ) {
		        preparedStatement.setTimestamp(1, pickup != null ? Timestamp.valueOf(pickup) : null);
		        preparedStatement.setTimestamp(2, dropoff != null ? Timestamp.valueOf(dropoff) : null);
		        preparedStatement.setInt(3, bookingId);

		        preparedStatement.executeUpdate();

		    } catch (SQLException e) {
		        e.printStackTrace();
		    }
		}
	 
	 public boolean updatePickupAndDropoff(int bookingId, String pickupStr, String dropoffStr) {
	        SimpleDateFormat sdf = new SimpleDateFormat("yyyy-MM-dd HH:mm:ss");

	        try (Connection conn = getConnection();
	             PreparedStatement stmt = conn.prepareStatement(PICKUPDROPOFFUPDATE)) {

	            Timestamp pickupTs = null;
	            Timestamp dropoffTs = null;

	            if (pickupStr != null && !pickupStr.isEmpty()) {
	                pickupTs = new Timestamp(sdf.parse(pickupStr).getTime());
	            }
	            if (dropoffStr != null && !dropoffStr.isEmpty()) {
	                dropoffTs = new Timestamp(sdf.parse(dropoffStr).getTime());
	            }

	            stmt.setTimestamp(1, pickupTs);
	            stmt.setTimestamp(2, dropoffTs);
	            stmt.setString(3, TrackingStatus.InTransit.name());
	            stmt.setInt(4, bookingId);

	            return stmt.executeUpdate() > 0;

	        } catch (SQLException | ParseException e) {
	            e.printStackTrace();
	            return false;
	        }
	    }


	 
	 public Booking getBookingById(int bookingId) {
		    Booking booking = null;
		    String sql = "SELECT booking_id, receiver_name, tracking_status, pickup_time, dropoff_time " +
		                 "FROM bookings WHERE booking_id = ?";
		    try (Connection conn = getConnection();
		         PreparedStatement stmt = conn.prepareStatement(sql)) {
		        stmt.setInt(1, bookingId);
		        try (ResultSet rs = stmt.executeQuery()) {
		            if (rs.next()) {
		                booking = new Booking();
		                booking.setBookingId(rs.getInt("booking_id"));
		                booking.setRec_name(rs.getString("receiver_name"));
		                booking.setTrackingStatus(TrackingStatus.valueOf(rs.getString("tracking_status")));
		                booking.setPickuptime(rs.getTimestamp("pickup_time") != null ?
		                    rs.getTimestamp("pickup_time") : null);
		                booking.setDropofftime(rs.getTimestamp("dropoff_time") != null ?
		                    rs.getTimestamp("dropoff_time") : null);
		            }
		        }
		    } catch (SQLException e) {
		        e.printStackTrace();
		    }
		    return booking;
		}

	 
	 

	 
	 
	 
	 
	
}
