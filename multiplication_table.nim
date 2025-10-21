proc padLeft(s: string, width: int): string =
  ## Pads a string with spaces on the left to make it at least `width` characters wide
  if s.len >= width:
    return s
  else:
    result = ""
    for i in 1..(width - s.len):
      result.add(' ')
    result.add(s)

proc printMultiplicationTable(size: int) =
  ## Prints a multiplication table of the given size
  # Print the header row
  stdout.write("   |")
  for i in 1..size:
    stdout.write(padLeft($i, 4))
  stdout.write("\n")
  
  # Print separator line
  stdout.write("---|")
  for i in 1..size:
    stdout.write("----")
  stdout.write("\n")
  
  # Print the multiplication table
  for i in 1..size:
    stdout.write(padLeft($i, 3) & "|")
    for j in 1..size:
      stdout.write(padLeft($(i * j), 4))
    stdout.write("\n")

# Example usage
printMultiplicationTable(10)