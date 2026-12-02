#import "Basic";
#import "File";
#import "String";

input :: "inputs/day1.txt";

Entry :: struct {
    value: string;
    count: int;
}

main :: () {
    file, ok := read_entire_file(input);
    if !ok {
        print("There was an error while reading the file.\n");
        exit(1);
    }
    defer free(file);

    lines := split(file, "\n");
    defer array_free(lines);

    counts: [..] string;
    defer array_free(counts);

    for line: lines {
        cleaned := trim_right(line, "\r");
        if cleaned.count > 0 {
            array_add(*counts, cleaned);
        }
    }

    entries: [..] Entry;
    defer array_free(entries);

    // count each unique string
    for item: counts {
        found := false;
        for * entry: entries {
            if entry.value == item {
                entry.count += 1;
                found = true;
                break;
            }
        }

        if !found {
            array_add(*entries, Entry.{item, 1});
        }
    }

    // move the three lowest counts to the front
    bottom := ifx entries.count < 3 then entries.count else 3;

    for i: 0..bottom-1 {
        best := i;
        for j: i+1..entries.count-1 {
            if entries[j].count < entries[best].count {
                best = j;
            }
        }

        temp := entries[i];
        entries[i] = entries[best];
        entries[best] = temp;
    }

    answer: s64 = 1;

    for i: 0..bottom-1 {
        val, success := string_to_int(entries[i].value);
        if !success {
            print("Not a number: %\n", entries[i].value);
            exit(1);
        }

        print("% appears % times\n", val, entries[i].count);
        answer *= val;
    }

    print("Solution: %\n", answer);
}
