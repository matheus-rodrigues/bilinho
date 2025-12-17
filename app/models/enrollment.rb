class Enrollment < ApplicationRecord
    belongs_to :educational_institution
    belongs_to :alumn
    has_one :payment
end
