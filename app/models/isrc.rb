module Isrc

  ATTRIBUTES = [:isrc_country_code, :isrc_registrant_code, :isrc_year_of_reference, :isrc_designation_code]

  module_function

  def all
    [ all_audio, all_video ].flatten
  end

  def all_audio
    Audio.select(:id, ATTRIBUTES, :title)
  end

  def all_video
    Video.select(:id, ATTRIBUTES, :title)
  end

  def all_where_not(record)
    all.reject{ |a| (a.class == record.class) && (a.id == record.id) }
  end

  def assigned
    [ assigned_audio, assigned_video ].flatten
  end

  def assigned_audio
    Audio.select(:id, ATTRIBUTES, :title).reject{ |audio| to_array(audio).any?{ |a| a.to_s == '' } }
  end

  def assigned_video
    Video.select(:id, ATTRIBUTES, :title).reject{ |video| to_array(video).any?{ |a| a.to_s == '' } }
  end

  def assigned_where_not(record)
    assigned.reject{ |a| (a.class == record.class) && (a.id == record.id) }
  end

  def find_assigned_where(record)
    assigned.select{ |a| to_array(a) == to_array(record) }
  end

  def find_assigned_where_not(record)
    assigned_where_not(record).select{ |a| to_array(a) == to_array(record) }
  end

  def find_where(record)
    all.select{ |a| to_array(a) == to_array(record) }
  end

  def find_where_not(record)
    all_where_not(record).select{ |a| to_array(a) == to_array(record) }
  end

  def to_array(record)
    ATTRIBUTES.map{ |a| record.read_attribute(a).to_s }
  end

  def to_hash(record)
    hash = {}
    ATTRIBUTES.each do |a|
      hash[a] = record.read_attribute(a).to_s
    end
    hash
  end

  def to_string(record)
    to_array(record).join
  end

end
