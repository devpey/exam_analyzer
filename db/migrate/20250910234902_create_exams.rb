class CreateExams < ActiveRecord::Migration[8.0]
  def change
    create_table :exams do |t|
      t.string :exam_type
      t.json :results

      t.timestamps
    end
  end
end
