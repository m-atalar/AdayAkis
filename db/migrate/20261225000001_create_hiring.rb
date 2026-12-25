class CreateHiring < ActiveRecord::Migration[8.1]
  def change
    create_table :jobs do |t|
      t.string :title, null: false
      t.string :department, null: false
      t.timestamps
    end

    create_table :scorecard_templates do |t|
      t.string :name, null: false
      t.text :criteria, null: false
      t.timestamps
    end

    create_table :candidates do |t|
      t.references :job, null: false, foreign_key: true
      t.references :scorecard_template, null: false, foreign_key: true
      t.string :name, null: false
      t.string :email, null: false
      t.string :stage, null: false, default: "applied"
      t.datetime :stage_changed_at, null: false
      t.datetime :offer_expires_at
      t.timestamps
    end

    create_table :scorecards do |t|
      t.references :candidate, null: false, foreign_key: true
      t.string :interviewer, null: false
      t.json :ratings, null: false, default: {}
      t.text :note
      t.timestamps
    end
  end
end
