using GadgetIO

# snapshot header reading functions
"""
    get_snap_header(data::GadgetFilename)

Read snapshot header from `data.snap` with `fieldname` and `parttype`.
"""
function get_snap_header(data::GadgetFilename)
    return read_header(data.snap)
end
"""
    get_snap_header(data::GadgetFilenameWithData)

Get snapshot header from `data.snap_data` if present, otherwise read from `data.snap`.
"""
function get_snap_header(data::GadgetFilenameWithData)
    if haskey(data.snap_data,"HEAD")
        return data.snap_data["HEAD"]
    else
        return read_header(data.snap)
    end
end
"""
    get_snap_header(data::GadgetOnlyData)

Get snapshot header from `data.snap_data`.
"""
function get_snap_header(data::GadgetOnlyData)
    return data.snap_data["HEAD"]
end

# snapshot reading functions to add the header just read
"""
    get_snap_header!(data::GadgetData)

See `get_snap_header(data::GadgetData)`
"""
function get_snap_header!(data::GadgetData)
    return get_snap_header(data)
end
"""
    get_snap_header(data::GadgetFilenameWithData)

Get snapshot header from `data.snap_data` if present, otherwise read from `data.snap` and save in `data.snap_data`.
"""
function get_snap_header!(data::GadgetFilenameWithData)
    if haskey(data.snap_data,"HEAD")
        return data.snap_data["HEAD"]
    else
        new_snap_data = read_header(data.snap)
        data.snap_data["HEAD"] = new_snap_data
        return new_snap_data
    end
end
