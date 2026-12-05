SCB.UVScroll = {}

SCB.UVScroll.tex    = nil
SCB.UVScroll.offset = 0

function SCB.UVScroll:Bind(texture)
    self.tex    = texture
    self.offset = 0
end

function SCB.UVScroll:Update(elapsed, speed, dir)
    if not self.tex then return end
    self.offset = (self.offset + elapsed * speed * dir) % 1
    local o = self.offset

    self.tex:SetTexCoord(o, 0,  o, 1,  o+1, 0,  o+1, 1)
end

function SCB.UVScroll:Reset()
    self.offset = 0
    if self.tex then
        self.tex:SetTexCoord(0, 0,  0, 1,  1, 0,  1, 1)
    end
end
