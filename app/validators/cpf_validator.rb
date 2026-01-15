class CpfValidator < ActiveModel::EachValidator
  def validate_each(record, attribute, value)
    return if value.blank?

    cpf = CPF.new(value)

    unless cpf.valid?
      record.errors.add(attribute, options[:message] || "CPF inválido.")
    end
  end
end
