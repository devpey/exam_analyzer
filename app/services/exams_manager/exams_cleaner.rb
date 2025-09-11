module ExamsManager
  class ExamsCleaner
    def clean
      Exam.delete_all
    end
  end
end
