with open('/Users/mitch/Developer/forge.mitch.science/hwh-decompiled/scripts/unpack_rf.py', 'r') as f:
    content = f.read()

old_code = """                                    frames = struct.unpack('>I', data[header_off+4:header_off+8])[0]
                                    sampleSize = 8
                                    data_start = header_off + 22"""

new_code = """                                    frames = struct.unpack('>I', data[header_off+4:header_off+8])[0]
                                    numChan = 1
                                    sampleSize = 8
                                    data_start = header_off + 22"""

content = content.replace(old_code, new_code)

with open('/Users/mitch/Developer/forge.mitch.science/hwh-decompiled/scripts/unpack_rf.py', 'w') as f:
    f.write(content)
