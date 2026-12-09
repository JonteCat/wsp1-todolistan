require 'debug'
require "awesome_print"

class App < Sinatra::Base
    register Sinatra::Reloader

    def db
      return @db if @db

      @db = SQLite3::Database.new(DB_PATH)
      @db.results_as_hash = true

      return @db
    end

    # get '/' do        
    #     erb(:'todos/index')
    # end

    get '/todows' do
        @todos = db.execute('SELECT * FROM todos')
        ap @todos
        erb(:'todos/index')
    end

    post '/todows' do
        t_name = params["todo_name"]
        t_desc = params["todo_desc"]
        ap params
        db.execute('INSERT INTO todos (name, description) VALUES (?, ?)', [t_name, t_desc])
        redirect('/todows')
    end

    post '/todows/:id/delete' do |id|
        @todo = db.execute('DELETE FROM todos WHERE id=?', id).first
        redirect("todows")
    end

    get '/todows/:id/edit' do |id|
        @todo = db.execute('SELECT * FROM todos WHERE id=?', id).first
        erb(:'/todos/edit')
    end

    post '/todows/:id/update' do |id|
        @todo = db.execute('SELECT * FROM todos WHERE id=?', id).first
        t_name = params["todo_name"]
        t_desc = params["todo_desc"]
        ap t_name
        ap t_desc
        db.execute('UPDATE todos SET name=?, description=? WHERE id=?', [t_name, t_desc, id])
        redirect("todows")
    end

    get '/todows/:id' do |id|
        @todo = db.execute('SELECT * FROM todos WHERE id=?', id).first
        erb(:'/todos/show')
    end


    #categories----------------------------------------------------------------------------------------------

    get '/categories' do
        @categories = db.execute('SELECT * FROM todos')
        erb(:'/categories/index')
    end
end