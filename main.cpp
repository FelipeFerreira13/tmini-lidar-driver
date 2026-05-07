#include "lidar.h"

int main(){

    Lidar lidar;

    while (true)
    {
        lidar.readLidar();

        for (const auto& p : lidar.laser_scan)
        {
                std::cout << "Angle: " << p.angle << " deg, Distance: " << p.distance << " mm" << std::endl;
        }
    }

    return 0;
}