# frozen_string_literal: true

class EpisodesController < ApplicationController
  PER_PAGE = 12

  def index
    @page = [params[:page].to_i, 1].max
    @episodes = Episode.includes(:podcast).recent
                       .offset((@page - 1) * PER_PAGE)
                       .limit(PER_PAGE)
    @total_episodes = Episode.count
    @total_pages = (@total_episodes.to_f / PER_PAGE).ceil
  end

  def show
    @episode = Episode.includes(:podcast).find(params[:id])
    @podcast = @episode.podcast
  end
end
