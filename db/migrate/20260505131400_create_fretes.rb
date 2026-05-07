class CreateFretes < ActiveRecord::Migration[8.0]
  def change
    create_table :fretes do |t|
      t.string :destino, null: false
      t.decimal :peso, null: false, default: 0.0
      t.string :transportadora, null: false
      t.string :status, null: false, default: 'ativo'

      t.timestamps
    end
  end
end
