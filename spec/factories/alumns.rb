require 'ffaker'

FactoryBot.define do
  factory :alumn do
    name {FFaker::NameBR.name}
    cpf {FFaker::IdentificationBR.cpf}
    phone_number {FFaker::PhoneNumberBR.phone_number}
    gender{'M'}
    payment_method{'Boleto'}
  end 
end
