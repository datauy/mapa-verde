class ResourcesController < ApplicationController
  def index
    @active_filters = []
    @active_filters_rtype = []
    @subjects = Subject.all.map {|z| {
      value: z.id,
      name: z.name,
      icon: z.icon.attached? ? url_for(z.icon) : '/images/icon_default.svg'
    }}
    if params['subjects'].present?
      @active_filters = params['subjects'].split(',')
      res = Resource.includes(:subjects).where.not(fcom: true).where('subjects.id': @active_filters)
      resFcom = Resource.includes(:subjects).where(fcom: true).where('subjects.id': @active_filters)
    else
      res = Resource.where.not(fcom: true)
      resFcom = Resource.where(fcom: true)
    end
    if params['types'].present?
      @active_filters_rtype = params['types'].split(',')
      res = res.where('rtype': @active_filters_rtype)
      resFcom = res.where('rtype': @active_filters_rtype)
    end

    res = res.order(weight: 'ASC', created_at: 'DESC')
    resFcom = resFcom.order(weight: 'ASC', created_at: 'DESC')

    @pagy, @resources = pagy(res, items: 3, page_param: :page, link_extra: 'data-turbo-stream=true', request_path: '/recursos')
    @pagyFcom, @resourcesFcom = pagy(resFcom, items: 3, page_param: :pagefcom, link_extra: 'data-turbo-stream=true', request_path: '/recursos')
    respond_to do |format|
      format.html
      format.turbo_stream
    end
  end
  def show
    if params[:id].is_number?
      @resource = Resource.find(params[:id])
    else
      @resource = Resource.where(slug: params[:id]).first
    end
    @subjects = []
    @resource.subjects.each do |org|
      @subjects.push({
        name: org.name,
        icon: org.icon.attached? ? url_for(org.icon) : '/images/icon_default.svg'
      })
    end
  end
end
