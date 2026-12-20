#Ignore this file. It is meant for manually checking small changes
fruits = ["Apple", "Banana", "Cherry", "Dragonfruit", "Elderberry", "Fig", "Grape", "Honeydew"]


def read_root():
    print(fruits)


def add_fruits(fruits):
    fruits.append("Indian Gooseberry")
    print(fruits)


def main():
    read_root()
    add_fruits(fruits)
    

if __name__ == "__main__":
    main()