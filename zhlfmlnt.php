<?php

class Car {
    private $brand;
    private $model;
    private $year;
    private $isRunning = false;

    public function __construct($brand, $model, $year) {
        $this->brand = $brand;
        $this->model = $model;
        $this->year = $year;
    }

    public function start() {
            $this->isRunning = true;
            echo "The {$this->year} {$this->brand} {$this->model} is now running.
";
        } else {
            echo "The car is already running.
";
        }
    }

    public function stop() {
        if ($this->isRunning) {
            $this->isRunning = false;
            echo "The {$this->year} {$this->brand} {$this->model} has been stopped.
";
        } else {
            echo "The car is already stopped.
";
        }
    }

    public function getBrand() {
        return $this->brand;
    }

    public function getModel() {
        return $this->model;
    }

    public function getYear() {
        return $this->year;
    }

    public function isRunning() {
        return $this->isRunning;
    }
}
