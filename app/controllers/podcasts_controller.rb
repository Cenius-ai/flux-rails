# frozen_string_literal: true

class PodcastsController < ApplicationController
  def show
    @podcast = Podcast.find(params[:id])
    @episodes = @podcast.episodes.recent
  end
end
