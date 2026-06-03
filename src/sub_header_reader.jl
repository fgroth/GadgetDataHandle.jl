using GadgetIO

# subfind header reading functions
"""
    get_sub_header(data::GadgetFilename)

Read subfind header from `data.sub`.
"""
function get_sub_header(data::GadgetFilename)
    return read_subfind_header(data.sub)
end
"""
    get_sub_header(data::GadgetFilenameWithData)

Get subfind header from `data.sub_data` if present, otherwise read from `data.sub`.
"""
function get_sub_header(data::GadgetFilenameWithData)
    if haskey(data.sub_data,"HEAD")
        return data.sub_data["HEAD"]
    else
        return read_subfind_header(data.sub)
    end
end
"""
    get_sub_header(data::GadgetOnlyData)

Get subfind header from `data.sub_data`.
"""
function get_sub_header(data::GadgetOnlyData)
    return data.sub_data["HEAD"]
end

# subfind reading functions to add to the header just read
"""
    get_sub_header!(data::GadgetData)

See `get_sub_header(data::GadgetData)`
"""
function get_sub_header!(data::GadgetData)
    return get_sub_header(data)
end
"""
    get_sub_header(data::GadgetFilenameWithData)

Get subfind header from `data.sub_data` if present, otherwise read from `data.sub` and save in `data.sub_data`.
"""
function get_sub_header!(data::GadgetFilenameWithData)
    if haskey(data.sub_data,"HEAD")
        return data.sub_data["HEAD"]
    else
        new_sub_data = read_subfind_header(data.sub)
        data.sub_data["HEAD"] = new_sub_data
        return new_sub_data
    end
end
