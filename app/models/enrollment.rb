class Enrollment < ApplicationRecord
    belongs_to :educational_institution
    belongs_to :student
    has_many :payments
    after_create_commit :create_payment

    validates :total_value, presence: true, numericality: {greater_than: 0}
    validates :max_payments, presence: true, numericality: {only_integer:true, greater_than_or_equal_to: 1}
    validates :due_day, presence: true, numericality: {only_integer:true, in: 1..31}
    validates :course, presence: true
    validates :educational_institution_id, presence: true
    validates :student_id, presence: true

    private
        def create_payment
            Payments::Create.new(self).call
        end
end

