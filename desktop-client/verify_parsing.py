import sys
import os
import json
from data_parser import DataStorage, DataParser

# Add the current directory to sys.path to ensure imports work
sys.path.append(os.getcwd())

def verify_parsing():
    # Sample JSON provided by the user
    sample_json = '{"time_step":834,"timestamp":131544000,"round":834,"anchors":[{"id":"0x1001","distance":2.003,"valid":true,"pos":{"x":0.5,"y":1.3}},{"id":"0x1002","distance":1.366,"valid":true,"pos":{"x":1.8,"y":0.0}},{"id":"0x1003","distance":2.554,"valid":true,"pos":{"x":3.1,"y":4.0}},{"id":"0x1004","distance":2.808,"valid":true,"pos":{"x":0.3,"y":3.1}}],"position":{"x":2.468,"y":1.347,"z":1.000,"vx":-0.010,"vy":-0.006,"var_x":0.0256,"var_y":0.0223,"errors":[0.005,0.133,0.147,0.037],"method":"ekf"},"success":true}'

    print("Testing with sample JSON:")
    print(sample_json)
    print("-" * 20)

    storage = DataStorage()
    parser = DataParser(storage)

    success = parser.parse_and_store(sample_json)

    if not success:
        print("FAIL: Parser returned False")
        return

    # Verify Timestamp and Time Step
    print(f"Timestamp: {storage.timestamps[0]}")
    assert storage.timestamps[0] == 131544000, f"Expected 131544000, got {storage.timestamps[0]}"
    
    print(f"Time Step: {storage.time_steps[0]}")
    assert storage.time_steps[0] == 834, f"Expected 834, got {storage.time_steps[0]}"

    # Verify Anchor Distances
    expected_distances = {
        "0x1001": 2.003,
        "0x1002": 1.366,
        "0x1003": 2.554,
        "0x1004": 2.808
    }

    for anchor_id, expected_dist in expected_distances.items():
        distances = storage.anchor_distances.get(anchor_id)
        print(f"Anchor {anchor_id} distances: {distances}")
        assert distances is not None, f"No data for anchor {anchor_id}"
        assert len(distances) == 1, f"Expected 1 distance for {anchor_id}, got {len(distances)}"
        assert abs(distances[0] - expected_dist) < 0.001, f"Expected {expected_dist} for {anchor_id}, got {distances[0]}"

    # Verify Position
    print(f"Position X: {storage.positions['x'][0]}")
    assert abs(storage.positions['x'][0] - 2.468) < 0.001, f"Expected 2.468, got {storage.positions['x'][0]}"
    
    print(f"Position Y: {storage.positions['y'][0]}")
    assert abs(storage.positions['y'][0] - 1.347) < 0.001, f"Expected 1.347, got {storage.positions['y'][0]}"
    
    print(f"Position Z: {storage.positions['z'][0]}")
    assert abs(storage.positions['z'][0] - 1.000) < 0.001, f"Expected 1.000, got {storage.positions['z'][0]}"

    print("-" * 20)
    print("SUCCESS: All checks passed!")

if __name__ == "__main__":
    verify_parsing()
