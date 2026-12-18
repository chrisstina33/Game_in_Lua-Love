--setting up the game state
function love.load()
    image=love.graphics.newImage('fish.png')
end

--updating that state
function love.update(dt)

end

--drawing the state to the screen
function love.draw()
    love.graphics.draw(image, love.math.random(0, 800), love.math.random(0, 600))
end


function love.run()
     --check if love.math is not nil
    end
    if love.math then     
        love.math.setRandomSeed(os.time()) 
    if love.load then love.load(arg) end
    --arg-> command line arguments passed to the LÖVE executable when it runs the project


    -- love.timer--> measures the time taken between the two last frames
    if love.timer then love.timer.step() end

    local dt=0

    while true do
        if love.event then
            love.event.pump()
            for name, a,b,c,d,e,f in love.event.poll() do
                if name=="quit" then
                    if not love.quit or not love.quit() then
                        return a
                    end
                end
                love.handlers[name](a,b,c,d,e,f)
            end
        end

        if love.timer then 
            love.timer.step()
            dt=love.timer.getDelta()
        end

        if love.update then love.update(dt) end

        if love.graphics and love.graphics.isActive() then
            love.graphics.clear(love.graphics.getBackgroundColor())
            love.graphics.origin()
            if love.draw then love.draw() end
            love.graphics.present()
        end
        --we use a function to reduce cpu usage, give control back to the OS, and limit FPS to 1000 if vsync is not enabled
        if love.timer then love.timer.sleep(0.001) end
        --It's (in theory) a 1-millisecond CPU-side sleep per frame. 60 FPS (the refresh rate of a typical monitor) is 16.6 milliseconds per frame, so in reality the sleep isn't using much of the total CPU time you have available to maintain 60 FPS (and it doesn't sleep the GPU - keep in mind the GPU runs asynchronously as well, so sleeping the CPU won't slow down the GPU if you're GPU-bound.)
    end
end


