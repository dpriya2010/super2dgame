import pygame as pg, sys
from math import *

pg.init()
run = True

SCREEN_WIDTH = 1700
SCREEN_HEIGHT = 1000
FPS = 60
delta_time = 1
Clock = pg.time.Clock()
screen = pg.display.set_mode((SCREEN_WIDTH, SCREEN_HEIGHT))

class player(object):
    def __init__(self):
        pass
    
    def draw(x1, x2, y1, y2):
        pg.draw.rect(x1, x2, y1, y2)

def update():
    pg.display.flip()
    player.draw(100, 150, 50, 50)
    delta_time = Clock.tick(FPS)
    pg.display.set_caption(f'{Clock.get_fps() :.1f}')

while run:
    for event in pg.event.get():
        update()
        if event.type == pg.QUIT:
            run = False

pg.quit()