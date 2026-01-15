class Payments::Create

    def initialize(enrollment)
        @enrollment = enrollment
    end

    def set_month_shift
        @enrollment.due_day >= Date.today.day ? 0 : 1
    end 

    def call
        month_shift = set_month_shift
        Payment.transaction do
            @enrollment.max_payments.times do |i| 
                Payment.create!(
                    value: @enrollment.total_value / @enrollment.max_payments,
                    due_date: Date.new(Date.today.year, Date.today.month, @enrollment.due_day) >> (month_shift + i),
                    status: "aberta",
                    enrollment_id: @enrollment.id
                )
            end
        end
    end
end


