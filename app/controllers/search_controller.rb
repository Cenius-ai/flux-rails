# frozen_string_literal: true

class SearchController < ApplicationController
  def show
    @query = params[:q].to_s.strip
    if @query.present?
      like = "%#{ActiveRecord::Base.sanitize_sql_like(@query)}%"
      @episodes = Episode.includes(:podcast)
                         .where("title LIKE ? OR description LIKE ?", like, like)
                         .recent
                         .limit(30)
      @podcasts = Podcast.where("title LIKE ? OR description LIKE ?", like, like).limit(20)
    else
      @episodes = Episode.none
      @podcasts = Podcast.none
    end
  end
end
