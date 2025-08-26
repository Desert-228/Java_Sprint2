package model;

import java.sql.Timestamp;

public class Booking {
    
    private int bookingId;
    private int userId;
    private String sender_name;
    private String sender_address;
    private String sender_contact;
    private String rec_name;
    private String rec_address;
    private String rec_pin;
    private String rec_mobile;
    private double weight;
    private String description;
    private String deliverytype;
    private String packingpref;
    private Timestamp pickuptime;
    private Timestamp dropofftime;
    private double servicecost;
    private Timestamp payment_time;
    private TrackingStatus trackingStatus;

    public Booking(int bookingId, int userId, String sender_name, String sender_address, String sender_contact,
            String rec_name, String rec_address, String rec_pin, String rec_mobile, double weight, String description,
            String deliverytype, String packingpref, Timestamp pickuptime, Timestamp dropofftime,
            double servicecost, Timestamp payment_time, TrackingStatus trackingStatus) {
        this.bookingId = bookingId;
        this.userId = userId;
        this.sender_name = sender_name;
        this.sender_address = sender_address;
        this.sender_contact = sender_contact;
        this.rec_name = rec_name;
        this.rec_address = rec_address;
        this.rec_pin = rec_pin;
        this.rec_mobile = rec_mobile;
        this.weight = weight;
        this.description = description;
        this.deliverytype = deliverytype;
        this.packingpref = packingpref;
        this.pickuptime = pickuptime;
        this.dropofftime = dropofftime;
        this.servicecost = servicecost;
        this.payment_time = payment_time;
        this.trackingStatus = trackingStatus;
    }

    public Booking() {}


    public Timestamp getPickuptime() { return pickuptime; }
    public void setPickuptime(Timestamp pickuptime) { this.pickuptime = pickuptime; }

    public Timestamp getDropofftime() { return dropofftime; }
    public void setDropofftime(Timestamp dropofftime) { this.dropofftime = dropofftime; }

    public Timestamp getPayment_time() { return payment_time; }
    public void setPayment_time(Timestamp payment_time) { this.payment_time = payment_time; }

	public int getBookingId() {
		return bookingId;
	}

	public void setBookingId(int bookingId) {
		this.bookingId = bookingId;
	}

	public int getUserId() {
		return userId;
	}

	public void setUserId(int userId) {
		this.userId = userId;
	}

	public String getSender_name() {
		return sender_name;
	}

	public void setSender_name(String sender_name) {
		this.sender_name = sender_name;
	}

	public String getSender_address() {
		return sender_address;
	}

	public void setSender_address(String sender_address) {
		this.sender_address = sender_address;
	}

	public String getSender_contact() {
		return sender_contact;
	}

	public void setSender_contact(String sender_contact) {
		this.sender_contact = sender_contact;
	}

	public String getRec_name() {
		return rec_name;
	}

	public void setRec_name(String rec_name) {
		this.rec_name = rec_name;
	}

	public String getRec_address() {
		return rec_address;
	}

	public void setRec_address(String rec_address) {
		this.rec_address = rec_address;
	}

	public String getRec_pin() {
		return rec_pin;
	}

	public void setRec_pin(String rec_pin) {
		this.rec_pin = rec_pin;
	}

	public String getRec_mobile() {
		return rec_mobile;
	}

	public void setRec_mobile(String rec_mobile) {
		this.rec_mobile = rec_mobile;
	}

	public double getWeight() {
		return weight;
	}

	public void setWeight(double weight) {
		this.weight = weight;
	}

	public String getDescription() {
		return description;
	}

	public void setDescription(String description) {
		this.description = description;
	}

	public String getDeliverytype() {
		return deliverytype;
	}

	public void setDeliverytype(String deliverytype) {
		this.deliverytype = deliverytype;
	}

	public String getPackingpref() {
		return packingpref;
	}

	public void setPackingpref(String packingpref) {
		this.packingpref = packingpref;
	}

	public double getServicecost() {
		return servicecost;
	}

	public void setServicecost(double servicecost) {
		this.servicecost = servicecost;
	}

	public TrackingStatus getTrackingStatus() {
		return trackingStatus;
	}

	public void setTrackingStatus(TrackingStatus trackingStatus) {
		this.trackingStatus = trackingStatus;
	}

    

}
