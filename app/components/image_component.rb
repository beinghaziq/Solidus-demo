# frozen_string_literal: true

class ImageComponent < ViewComponent::Base
  attr_reader :image, :size, :classes, :options

  def initialize(local_assigns = {})
    @image = local_assigns.delete(:image)
    @size = local_assigns.delete(:size) { :mini }
    @classes = local_assigns.delete(:classes)
    @options = local_assigns
  end

  def call
    if image
      puts image.url
      puts ":lsaldkalsdkl", size, options
      merged_options = default_options.merge(options)
      merged_options[:width] ||= 100 if merged_options[:height].blank?
      merged_options[:height] ||= 100 if merged_options[:width].blank?
      image_tag image.url(size), merged_options
    else
      content_tag :div, nil, class: ['image-placeholder', size].join(' ')
    end
  end

  private

  def default_options
    { alt: image.alt, class: classes }
  end
end
