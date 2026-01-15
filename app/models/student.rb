class Student < ApplicationRecord
    has_many :enrollments
    before_validation :normalize_cpf

    validates :name, presence: true
    validates :cpf, presence: true, cpf: true, uniqueness: true
    validates :phone_number, presence: true, phone: true, uniqueness: true
    validates :gender, presence: true, inclusion: {in: %w(F M)}
    validates :payment_method, presence: true, inclusion:{in: %w(Boleto Cartão)}

    private

    def normalize_cpf
        self.cpf = cpf.to_s.gsub(/\D/, '')
    end
end
