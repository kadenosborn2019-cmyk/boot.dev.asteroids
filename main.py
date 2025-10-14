import pygame
from pygame.time import Clock
from constants import *
from player import Player

def main():
    pygame.init
    print("Starting Asteroids!")
    print(f"Screen width: {SCREEN_WIDTH}")
    print(f"Screen height: {SCREEN_HEIGHT}")
    screen = pygame.display.set_mode((SCREEN_WIDTH,SCREEN_HEIGHT))
    BLACK = (0,0,0)
    running = True
    game_clock = pygame.time.Clock()
    dt = 0
    x = SCREEN_WIDTH/2
    y = SCREEN_HEIGHT/2
    player_model = Player(x,y)
    while running:
        for event in pygame.event.get():
            if event.type == pygame.QUIT:
                return
        screen.fill(BLACK)
        player_model.draw(screen)
        pygame.display.flip()
        player_model.update(dt)
        game_clock.tick(60)
        dt =game_clock.tick(60)/1000
        


if __name__ == "__main__":
    main()
