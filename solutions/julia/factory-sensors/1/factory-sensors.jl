function humiditycheck(pct_humidity)
    if pct_humidity > 70
        error("humidity check failed: $pct_humidity%")
    end
    @info "humidity level check passed: $pct_humidity%"
end

function temperaturecheck(temperature)
    if isnothing(temperature)
        throw(ArgumentError("sensor is broken"))
    elseif temperature > 500
        throw(DomainError(temperature, "overheating detected"))
    else
        @info "temperature check passed: $temperature °C"
    end
end

struct MachineError <: Exception end


function machinemonitor(pct_humidity, temperature)
    errors = false
    try
        humiditycheck(pct_humidity)
    catch problem
        if problem isa ErrorException
            @error "humidity level check failed: $pct_humidity%"
        end
        errors = true
    end

    try
        temperaturecheck(temperature)
    catch problem
        if problem isa ArgumentError
            @warn "sensor is broken"
        elseif problem isa DomainError
            @error "overheating detected: $temperature °C"
        end
        errors = true
    end

    if errors
        throw(MachineError())
    end
end
