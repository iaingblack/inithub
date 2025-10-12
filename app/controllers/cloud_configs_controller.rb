class CloudConfigsController < ApplicationController
  before_action :set_cloud_config, only: %i[ show edit update destroy ]

  # GET /cloud_configs or /cloud_configs.json
  def index
    @cloud_configs = CloudConfig.all
  end

  # GET /cloud_configs/1 or /cloud_configs/1.json
  def show
  end

  # GET /cloud_configs/new
  def new
    @cloud_config = CloudConfig.new
  end

  # GET /cloud_configs/1/edit
  def edit
  end

  # POST /cloud_configs or /cloud_configs.json
  def create
    @cloud_config = CloudConfig.new(cloud_config_params)

    respond_to do |format|
      if @cloud_config.save
        format.html { redirect_to @cloud_config, notice: "Cloud config was successfully created." }
        format.json { render :show, status: :created, location: @cloud_config }
      else
        format.html { render :new, status: :unprocessable_entity }
        format.json { render json: @cloud_config.errors, status: :unprocessable_entity }
      end
    end
  end

  # PATCH/PUT /cloud_configs/1 or /cloud_configs/1.json
  def update
    respond_to do |format|
      if @cloud_config.update(cloud_config_params)
        format.html { redirect_to @cloud_config, notice: "Cloud config was successfully updated.", status: :see_other }
        format.json { render :show, status: :ok, location: @cloud_config }
      else
        format.html { render :edit, status: :unprocessable_entity }
        format.json { render json: @cloud_config.errors, status: :unprocessable_entity }
      end
    end
  end

  # DELETE /cloud_configs/1 or /cloud_configs/1.json
  def destroy
    @cloud_config.destroy!

    respond_to do |format|
      format.html { redirect_to cloud_configs_path, notice: "Cloud config was successfully destroyed.", status: :see_other }
      format.json { head :no_content }
    end
  end

  private
    # Use callbacks to share common setup or constraints between actions.
    def set_cloud_config
      @cloud_config = CloudConfig.find(params.expect(:id))
    end

    # Only allow a list of trusted parameters through.
    def cloud_config_params
      params.expect(cloud_config: [ :name, :config ])
    end
end
