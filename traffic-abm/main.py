

from dataclasses import dataclass
from turtle import position
from typing import List


INITIAL_SPEED = 20
CARS_TOTAL = 10
TICKS = 100
TRACK_LENGTH = 200
MAX_SPEED = 50
ACCELERATION = 0.5
SAFETY_DISTANCE = 5
MAX_BRAKE = 20


@dataclass
class Car:
    speed: float
    position: float
    next_car: 'Car'

    def step(self):
        self.adapt_speed()
        self._move()

    def _move(self):
        self.position = (self.position + self.speed) % TRACK_LENGTH

    def _adapt_speed(self):
        """Adapt the speed of the car based on the distance to the next car."""
        gap = (self.next_car.position - self.position) % TRACK_LENGTH
        if self.speed < MAX_SPEED:
            self.speed += ACCELERATION

        # If the gap is too small, brake hard
        if gap < SAFETY_DISTANCE:
            self.speed = max(0, self.speed - MAX_BRAKE)


def main():
    cars:List[Car] = []
    for car in range(CARS_TOTAL):
        cars.append(Car(speed=INITIAL_SPEED, position= car, next_car=None))
    
    for car_index in range(CARS_TOTAL):
        cars[car_index].next_car = cars[(car_index + 1) % CARS_TOTAL]

    for tick in range(TICKS):
        for car in cars:
            car.step()
            print(car)
    print(cars)

if __name__ == "__main__":
    main()
