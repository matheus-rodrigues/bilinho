class CnpjValidator < ActiveModel::EachValidator
  def validate_each(record, attribute, value)
    return if value.blank?

    cnpj = CNPJ.new(value)

    unless cnpj.valid?
      record.errors.add(attribute, options[:message] || "CNPJ inválido.")
    end
  end
end