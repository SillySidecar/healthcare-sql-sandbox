reader = input()

if reader[0:3] == "PV1":
  fields = reader.split("|")

  if len(fields) < 45:

    ## I chose to make 45 the required number of fields because PV1-45 contains Discharge Date/Time which is crucial for billing
    print(f"Alert Not all required fields are present!")

  else:
    print(fields[2], fields[3])

else:
  print(f"Alert This is not the Patient Visit Line!")
