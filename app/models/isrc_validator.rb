class IsrcValidator < ActiveModel::Validator
  def validate(record)
    isrc_match = Isrc.find_assigned_where_not(record)
    if isrc_match
      isrc_match.each do |m|
        record.errors.add :isrc_designation_code, :not_unique, message: validation_error_message(m)
      end
    end
  end

  def validation_error_message(m)
    match = m.class.find(m.id)
    if match.does_have_title
      "in use by #{match.class.to_s.downcase}: #{match.title}"
    else
      "in use by #{match.class.to_s.downcase}: #{match.title_for_display} id = #{match.id}"
    end
  end
end
