class EducationalInstitution < ApplicationRecord
    has_many :enrollments
    before_validation :normalize_cnpj

    validates :name, presence: true, uniqueness: true
    validates :cnpj, presence: true, uniqueness: true, cnpj: true
    validates :institution_type, presence: true, inclusion:{in: %w(universidade escola creche)}

    private

        def normalize_cnpj
            self.cnpj = cnpj.to_s.gsub(/\D/, '')
        end
end
