class Ability
    include CanCan::Ability

    def initialize(user)
        return unless user

        if user.admin?
            can :manage, Task
            can :assign, Task
        elsif user.member?
            can :read, Task
            can :complete, Task, task_assignments: { user_id: user.id }
        end 
    end
end