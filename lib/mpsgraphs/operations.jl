
function broadcastTensor(graph::MPSGraph, tensor::MPSGraphTensor, shape::MPSShape, name="broadcast")
    obj = @objc [graph::id{MPSGraph} broadcastTensor:tensor::id{MPSGraphTensor}
                                toShape:shape::id{MPSShape}
                                name:name::id{NSString}]::id{MPSGraphTensor}
    MPSGraphTensor(obj)
end
function broadcastTensor(graph::MPSGraph, tensor::MPSGraphTensor, shapeTensor::MPSGraphTensor, name="broadcast")
    obj = @objc [graph::id{MPSGraph} broadcastTensor:tensor::id{MPSGraphTensor}
                                toShapeTensor:shapeTensor::id{MPSGraphTensor}
                                name:name::id{NSString}]::id{MPSGraphTensor}
    MPSGraphTensor(obj)
end

function castTensor(graph::MPSGraph, tensor::MPSGraphTensor, toType, name = "cast")
    obj = @objc [graph::id{MPSGraph} castTensor:tensor::id{MPSGraphTensor}
                                toType:toType::MPSDataType
                                name:name::id{NSString}]::id{MPSGraphTensor}
    MPSGraphTensor(obj)
end

function constantWithScalar(graph::MPSGraph, scalar::Number, dataType)
    obj = @objc [graph::id{MPSGraph} constantWithScalar:scalar::Float64
                                dataType:dataType::MPSDataType]::id{MPSGraphTensor}
    MPSGraphTensor(obj)
end

function matrixMultiplicationWithPrimaryTensor(graph::MPSGraph, primary::MPSGraphTensor, secondary::MPSGraphTensor, name = "matmul")
    obj = @objc [graph::id{MPSGraph} matrixMultiplicationWithPrimaryTensor:primary::id{MPSGraphTensor}
                                secondaryTensor:secondary::id{MPSGraphTensor}
                                name:name::id{NSString}]::id{MPSGraphTensor}
    MPSGraphTensor(obj)
end

function multiplicationWithPrimaryTensor(graph::MPSGraph, primary::MPSGraphTensor, secondary::MPSGraphTensor, name = "mul")
    obj = @objc [graph::id{MPSGraph} multiplicationWithPrimaryTensor:primary::id{MPSGraphTensor}
                                secondaryTensor:secondary::id{MPSGraphTensor}
                                name:name::id{NSString}]::id{MPSGraphTensor}
    MPSGraphTensor(obj)
end
function additionWithPrimaryTensor(graph::MPSGraph, primary::MPSGraphTensor, secondary::MPSGraphTensor, name = "add")
    obj = @objc [graph::id{MPSGraph} additionWithPrimaryTensor:primary::id{MPSGraphTensor}
                                secondaryTensor:secondary::id{MPSGraphTensor}
                                name:name::id{NSString}]::id{MPSGraphTensor}
    MPSGraphTensor(obj)
end

function transposeTensor(graph::MPSGraph, tensor::MPSGraphTensor, dimension, withDimension, name = "transpose")
    obj = @objc [graph::id{MPSGraph} transposeTensor:tensor::id{MPSGraphTensor}
                                dimension:dimension::NSUInteger
                                withDimension:withDimension::NSUInteger
                                name:name::id{NSString}]::id{MPSGraphTensor}
    MPSGraphTensor(obj)
end

function reverseTensor(graph::MPSGraph, tensor::MPSGraphTensor, axes::NSArray, name = "reverse")
    obj = @objc [graph::id{MPSGraph} reverseTensor:tensor::id{MPSGraphTensor}
                                     axes:axes::id{NSArray}
                                     name:name::id{NSString}]::id{MPSGraphTensor}
    MPSGraphTensor(obj)
end

function shapeOfTensor(graph::MPSGraph, tensor::MPSGraphTensor, name = "shapeOfTensor")
    obj = @objc [graph::id{MPSGraph} shapeOfTensor:tensor::id{MPSGraphTensor}
                                name:name::id{NSString}]::id{MPSGraphTensor}
    MPSGraphTensor(obj)
end

function identityWithTensor(graph::MPSGraph, tensor::MPSGraphTensor, name = "identity")
    obj = @objc [graph::id{MPSGraph} identityWithTensor:tensor::id{MPSGraphTensor}
                                name:name::id{NSString}]::id{MPSGraphTensor}
    MPSGraphTensor(obj)
end

"""
    dump_graph(graph::MPSGraph)

Dumps the `graph`.

!!! warning
    This function is undocumented from Apple so it may stop working at any time.
"""
dump_graph(graph::MPSGraph) = @objc [graph::id{MPSGraph} dump]::Nothing ## COV_EXCL_LINE

# ── 2D Convolution ────────────────────────────────────────────────────────────

function convolution2D(graph::MPSGraph, source::MPSGraphTensor, weights::MPSGraphTensor,
                       desc::MPSGraphConvolution2DOpDescriptor, name = "conv2d")
    obj = @objc [graph::id{MPSGraph} convolution2DWithSourceTensor:source::id{MPSGraphTensor}
                                     weightsTensor:weights::id{MPSGraphTensor}
                                     descriptor:desc::id{MPSGraphConvolution2DOpDescriptor}
                                     name:name::id{NSString}]::id{MPSGraphTensor}
    MPSGraphTensor(obj)
end

# macOS 26 beta: outputShapeTensor: variant crashes ("unrecognized selector").
# Use the static outputShape: overload with a pre-computed MPSShape.
function convolution2DDataGradient(graph::MPSGraph, incomingGradient::MPSGraphTensor,
                                   weights::MPSGraphTensor, outputShape::MPSShape,
                                   desc::MPSGraphConvolution2DOpDescriptor, name = "conv2d_dgrad")
    obj = @objc [graph::id{MPSGraph} convolution2DDataGradientWithIncomingGradientTensor:incomingGradient::id{MPSGraphTensor}
                                     weightsTensor:weights::id{MPSGraphTensor}
                                     outputShape:outputShape::id{MPSShape}
                                     forwardConvolutionDescriptor:desc::id{MPSGraphConvolution2DOpDescriptor}
                                     name:name::id{NSString}]::id{MPSGraphTensor}
    MPSGraphTensor(obj)
end

function convolution2DWeightsGradient(graph::MPSGraph, incomingGradient::MPSGraphTensor,
                                      source::MPSGraphTensor, outputShape::MPSShape,
                                      desc::MPSGraphConvolution2DOpDescriptor, name = "conv2d_wgrad")
    obj = @objc [graph::id{MPSGraph} convolution2DWeightsGradientWithIncomingGradientTensor:incomingGradient::id{MPSGraphTensor}
                                     sourceTensor:source::id{MPSGraphTensor}
                                     outputShape:outputShape::id{MPSShape}
                                     forwardConvolutionDescriptor:desc::id{MPSGraphConvolution2DOpDescriptor}
                                     name:name::id{NSString}]::id{MPSGraphTensor}
    MPSGraphTensor(obj)
end

# ── 2D Pooling ────────────────────────────────────────────────────────────────

function avgPooling2D(graph::MPSGraph, source::MPSGraphTensor,
                     desc::MPSGraphPooling2DOpDescriptor, name = "avgpool2d")
    obj = @objc [graph::id{MPSGraph} avgPooling2DWithSourceTensor:source::id{MPSGraphTensor}
                                     descriptor:desc::id{MPSGraphPooling2DOpDescriptor}
                                     name:name::id{NSString}]::id{MPSGraphTensor}
    MPSGraphTensor(obj)
end

function avgPooling2DGradient(graph::MPSGraph, gradient::MPSGraphTensor,
                              source::MPSGraphTensor,
                              desc::MPSGraphPooling2DOpDescriptor, name = "avgpool2d_grad")
    obj = @objc [graph::id{MPSGraph} avgPooling2DGradientWithGradientTensor:gradient::id{MPSGraphTensor}
                                     sourceTensor:source::id{MPSGraphTensor}
                                     descriptor:desc::id{MPSGraphPooling2DOpDescriptor}
                                     name:name::id{NSString}]::id{MPSGraphTensor}
    MPSGraphTensor(obj)
end

function maxPooling2D(graph::MPSGraph, source::MPSGraphTensor,
                     desc::MPSGraphPooling2DOpDescriptor, name = "maxpool2d")
    obj = @objc [graph::id{MPSGraph} maxPooling2DWithSourceTensor:source::id{MPSGraphTensor}
                                     descriptor:desc::id{MPSGraphPooling2DOpDescriptor}
                                     name:name::id{NSString}]::id{MPSGraphTensor}
    MPSGraphTensor(obj)
end

function maxPooling2DGradient(graph::MPSGraph, gradient::MPSGraphTensor,
                              source::MPSGraphTensor,
                              desc::MPSGraphPooling2DOpDescriptor, name = "maxpool2d_grad")
    obj = @objc [graph::id{MPSGraph} maxPooling2DGradientWithGradientTensor:gradient::id{MPSGraphTensor}
                                     sourceTensor:source::id{MPSGraphTensor}
                                     descriptor:desc::id{MPSGraphPooling2DOpDescriptor}
                                     name:name::id{NSString}]::id{MPSGraphTensor}
    MPSGraphTensor(obj)
end
