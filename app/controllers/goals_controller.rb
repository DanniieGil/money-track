class GoalsController < ApplicationController
  def index
    @goals = Current.user.goals
  end

  def new
    @goal = Goal.new
  end

  def create
    @goal = Current.user.goals.build(goal_params)

    if @goal.save
      redirect_to root_path, notice: "Meta creada exitosamente."
    else
      render :new, status: :unprocessable_entity
    end
  end


  def edit
    @goal = Current.user.goals.find(params[:id])
  end

  def update
    @goal = Current.user.goals.find(params[:id])

    if @goal.update(goal_params)
      redirect_to goals_path, notice: "Meta actualizada exitosamente."
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @goal = Current.user.goals.find(params[:id])
    @goal.destroy
    redirect_to goals_path, notice: "Meta eliminada exitosamente."
  end

  private

  def goal_params
    params.require(:goal).permit(:name, :target_amount, :current_amount, :deadline)
  end
end
