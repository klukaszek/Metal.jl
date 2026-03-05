# Contains definitions for api from MPSGraphCore.h, MPSGraphDevice.h

## MPSGraphCore.h
# @objcwrapper MPSGraphObject <: NSObject
# @objcwrapper MPSGraphType <: MPSGraphObject

# @objcwrapper MPSGraph <: MPSGraphObject
function MPSGraph()
    MPSGraph(@objc [MPSGraph new]::id{MPSGraph})
end

# @objcwrapper immutable=true MPSGraphShapedType <: MPSGraphType

MPSGraphShapedType(shape, dataType) = MPSGraphShapedType(convert(MPSShape, shape), dataType)
function MPSGraphShapedType(shape::MPSShape, dataType)
    tmp = @objc [MPSGraphShapedType alloc]::id{MPSGraphShapedType}
    obj = MPSGraphShapedType(tmp)
    finalizer(release, obj)
    @objc [obj::id{MPSGraphShapedType} initWithShape:shape::id{MPSShape}
                                       dataType:dataType::MPSDataType]::id{MPSGraphShapedType}
    return obj
end

## MPSGraphDevice.h
# @objcwrapper MPSGraphDevice <: MPSGraphType

function MPSGraphDevice(device::MTLDevice)
    obj = @objc [MPSGraphDevice deviceWithMTLDevice:device::id{MTLDevice}]::id{MPSGraphDevice}
    MPSGraphDevice(obj)
end

# @objcwrapper MPSGraphExecutionDescriptor <: MPSGraphObject

function MPSGraphExecutionDescriptor()
    MPSGraphExecutionDescriptor(@objc [MPSGraphExecutionDescriptor new]::id{MPSGraphExecutionDescriptor})
end

# @objcwrapper MPSGraphCompilationDescriptor <: MPSGraphObject

function MPSGraphCompilationDescriptor()
    MPSGraphCompilationDescriptor(@objc [MPSGraphCompilationDescriptor new]::id{MPSGraphCompilationDescriptor})
end

# @objcwrapper immutable=true MPSGraphConvolution2DOpDescriptor <: MPSGraphObject

function MPSGraphConvolution2DOpDescriptor()
    MPSGraphConvolution2DOpDescriptor(@objc [MPSGraphConvolution2DOpDescriptor new]::id{MPSGraphConvolution2DOpDescriptor})
end

# @objcwrapper immutable=true MPSGraphPooling2DOpDescriptor <: MPSGraphObject

function MPSGraphPooling2DOpDescriptor()
    MPSGraphPooling2DOpDescriptor(@objc [MPSGraphPooling2DOpDescriptor new]::id{MPSGraphPooling2DOpDescriptor})
end
