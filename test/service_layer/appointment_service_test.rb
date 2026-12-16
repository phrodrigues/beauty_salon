require "test_helper"

class AppointmentServiceTest < ActiveSupport::TestCase
  # test "the truth" do
  #   assert true
  # end

  test "creates an appointment when the stylist is available" do
    starts_at = Time.zone.local(2026, 12, 20, 14, 0)
    params = { 
      client_id: clients(:one).id,
      stylist_id: stylists(:one).id,
      service_id: services(:one).id,
      starts_at: starts_at
    }

    assert_difference("Appointment.count", 1) do
      result = AppointmentService.create(params)
      assert result[:success]
      assert_equal starts_at, result[:appointment].starts_at
    end
  end

  test "does not create an appointment when the stylist is already booked" do
    existing = appointments(:one)
    params = { 
      client_id: clients(:one).id,
      stylist_id: existing.stylist_id,
      service_id: services(:one).id,
      starts_at: existing.starts_at
    }
    assert_no_difference("Appointment.count") do
      result = AppointmentService.create(params)
      assert_not result[:success]
      assert_equal "Stylist already booked", result[:errors]
    end
  end

  test "updates an appointment when the stylist is available" do
    starts_at = Time.now + 10.days
    
    existing = appointments(:one)
    existing.starts_at = Time.now + 3.days

    params = { 
      client_id: existing.client_id,
      stylist_id: existing.stylist_id,
      service_id: existing.service_id,
      starts_at: starts_at
    }

    result = AppointmentService.update(existing, params)
    assert result[:success]
    assert_equal starts_at.change(nsec: 0), result[:appointment].starts_at.change(nsec: 0)
  end

  test "does not update an appointment when the stylist is already booked" do
    starts_at = Time.now + 10.days

    existing = appointments(:one)
    existing.starts_at = Time.now + 3.days

    overlapping = Appointment.create(
      client_id: existing.client_id,
      stylist_id: existing.stylist_id,
      service_id: existing.service_id,
      starts_at: starts_at,
      status: :scheduled
    )

    params = { 
      client_id: existing.client_id,
      stylist_id: existing.stylist_id,
      service_id: existing.service_id,
      starts_at: starts_at
    }

    result = AppointmentService.update(existing, params)
    assert_not result[:success]
    assert_equal "Stylist already booked", result[:errors]
  end

  test "does not update an appointment when it is happening in two days or less" do
    starts_at = Time.now + 10.days

    existing = appointments(:one)
    existing.starts_at = Time.now + 1.days

    params = { 
      client_id: existing.client_id,
      stylist_id: existing.stylist_id,
      service_id: existing.service_id,
      starts_at: starts_at
    }

    result = AppointmentService.update(existing, params)
    assert_not result[:success]
    assert_equal "Appointments can only be changed up to 2 days before the date", result[:errors]
  end

  test "updates an appointment even when it is happening in two days or less because a stylist is changing it" do
    starts_at = Time.now + 10.days

    existing = appointments(:one)
    existing.starts_at = Time.now + 1.days

    params = { 
      client_id: existing.client_id,
      stylist_id: existing.stylist_id,
      service_id: existing.service_id,
      starts_at: starts_at
    }

    result = AppointmentService.update(existing, params, true)
    assert result[:success]
    assert_equal starts_at.change(nsec: 0), result[:appointment].starts_at.change(nsec: 0)
  end
end
