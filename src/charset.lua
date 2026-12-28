dofile 'data.lua'
dofile 'error.lua'

MainSprite = app.sprite

Layer = nil
Frame = nil
TargetLayerName = "Custom Sprites"
TargetGroupName = "Charset Group"
TargetFrameNumber = 1

function charsetInit()

    local cel = nil

    if not validations() then
        return
    end

    app.layer = Layer
    app.frame = Frame

    cel = Layer:cel(Frame)

    local sourceImage = cel.image
    local grid = MainSprite.gridBounds
    local tileW = grid.width
    local tileH = grid.height
    local layers = {}

    for index, charsetPage in ipairs(charset.pages) do
        MainSprite:newLayer()
        local pageLayer = app.layer
        pageLayer.name = charsetPage.name
        layers[index] = pageLayer
        local destCel = MainSprite:newCel(pageLayer, 1)
        for _, spriteSet in ipairs(charsetPage.SpriteSets) do
            for _, tile in ipairs(spriteSet.tiles) do

                app.layer = Layer

                local srcCol = (tile.templatePosition.x-1==0 and (tile.templatePosition.x) or (tile.templatePosition.x-1))
                local srcRow = (tile.templatePosition.y-1==0 and (tile.templatePosition.y) or (tile.templatePosition.y-1))
                local srcRect = Rectangle(srcCol * tileW, srcRow * tileH, tileW, tileH)

                local dstCol = (tile.charSetPosition.x-1)
                local dstRow = (tile.charSetPosition.y-1)
                local dstPoint = Point((dstCol * tileW), dstRow * tileH)
        
                local tileImg = Image(sourceImage, srcRect)
                app.layer = pageLayer
                destCel.image:drawImage(tileImg, dstPoint)
            end
        end
    end

    local groupLayer = MainSprite:newGroup()
    groupLayer.name = TargetGroupName

    for _, selectedLayer in ipairs(layers) do
        selectedLayer.parent = groupLayer
    end
  
    app.range.layers = layers
    app.command.ExportSpriteSheet{ui=true}
    app.range:clear()

    app.refresh()
end