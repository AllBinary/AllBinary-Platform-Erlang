% Generated Code Do Not Modify
% package org.allbinary.graphics.opengles
% import javax.microedition.khronos.opengles.GL10
% import javax.microedition.lcdui.MidpImage
% import org.allbinary.device.LoadTextures
% import org.allbinary.device.OpenGLESGraphics
% import org.allbinary.graphics.canvas.transition.progress.ProgressCanvas
% import org.allbinary.graphics.canvas.transition.progress.ProgressCanvasFactory
% import org.allbinary.graphics.displayable.CanvasStrings
% import org.allbinary.graphics.displayable.DisplayInfoSingleton
% import org.allbinary.graphics.opengles.renderer.RendererStrings
% import org.allbinary.image.PreResourceImageUtil
% import org.allbinary.image.opengles.OpenGLESImage
% import org.allbinary.image.opengles.OpenGLImageCache
% import org.allbinary.image.opengles.OpenGLImageCacheFactory
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.communication.log.PreLogUtil
% import org.allbinary.string.CommonLabels
% import org.allbinary.string.CommonStrings
% import org.allbinary.thread.SynchObject
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD

-module('OpenGLUtil').
-allbinary_package('org.allbinary.graphics.opengles').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, instance}, 'OpenGLUtil':new()),
    ok.

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    erlang:put({This, commonStrings}, 'CommonStrings':getInstance()),
    erlang:put({This, renderStrings}, 'RendererStrings':getInstance()),
    erlang:put({This, canvasStrings}, 'CanvasStrings':getInstance()),
    erlang:put({This, displayInfoSingleton}, 'DisplayInfoSingleton':getInstance()),
    erlang:put({This, preResourceImageUtil}, 'PreResourceImageUtil':getInstance()),
    erlang:put({This, lockObject}, 'SynchObject':new()),
    erlang:put({This, anyType}, 'SynchObject':new()),
    erlang:put({This, list}, 'BasicArrayListD':new()),
    erlang:put({This, runnableList}, 'BasicArrayListD':new()),
    erlang:put({This, created}, false),
    erlang:put({This, surfaceCreatedAndInitialized}, false),
    ok.

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This).


getInstance() ->
        erlang:get(allbinary_java:static_key('OpenGLUtil', instance)).

onSurfaceCreated(This, Gl) ->
        try
            case (not erlang:get({This, created})) of
                true ->
                erlang:put({This, created}, true),
                'PreLogUtil':put(allbinary_java:string_concat([erlang:get({'CommonLabels':getInstance(), 'START_LABEL'}), (fun(Target_N66900) -> (erlang:get({Target_N66900, '$class'})):toString(Target_N66900) end)('OpenGLCapabilities':getInstance())]), This, erlang:get({erlang:get({This, renderStrings}), 'ON_SURFACE_CREATED'}));
                false -> ok
            end
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            (fun(Target_N66968) -> (erlang:get({Target_N66968, '$class'})):put(Target_N66968, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, erlang:get({erlang:get({This, renderStrings}), 'ON_SURFACE_CREATED'}), E) end)(erlang:get({This, logUtil}))
        end.

onSurfaceCreated(This, Gl, LoadTextures) ->
        try
            (erlang:get({LoadTextures, '$class'})):load(LoadTextures, Gl),
            (fun(Target_N67160) -> (erlang:get({Target_N67160, '$class'})):logError(Target_N67160, Gl) end)('OpenGLLogUtil':getInstance())
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            (fun(Target_N67211) -> (erlang:get({Target_N67211, '$class'})):put(Target_N67211, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, erlang:get({erlang:get({This, renderStrings}), 'ON_SURFACE_CREATED'}), E) end)(erlang:get({This, logUtil}))
        end.

% throws Exception
onSurfaceChanged(This, Gl, Graphics) ->
        case (not erlang:get({This, surfaceCreatedAndInitialized})) of
            true ->
            (erlang:get({Graphics, '$class'})):init(Graphics),
            erlang:put({This, surfaceCreatedAndInitialized}, true);
            false -> ok
        end,
        (erlang:get({Graphics, '$class'})):update(Graphics),
        ProgressCanvas = 'ProgressCanvasFactory':getInstance(),
        (erlang:get({ProgressCanvas, '$class'})):update(ProgressCanvas, Graphics),
        (fun(Target_N67590) -> (erlang:get({Target_N67590, '$class'})):update(Target_N67590, Gl) end)(('OpenGLImageCacheFactory':getInstance())),
        (erlang:get({This, '$class'})):processRunnables(This),
        (erlang:get({This, '$class'})):set(This, Gl).

addImage(This, Image) ->
        try
        EncapsulateImage = (fun(Target_N67792) -> (erlang:get({Target_N67792, '$class'})):encapsulate(Target_N67792, Image) end)(erlang:get({This, preResourceImageUtil})),
        case (EncapsulateImage =/= Image) of
            true ->
            begin % synchronized
                (fun(Target_N67879) -> (erlang:get({Target_N67879, '$class'})):add(Target_N67879, EncapsulateImage) end)(erlang:get({This, list}))
            end,
            throw({'$return', EncapsulateImage});
            false -> ok
        end,
        Image
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

clear(This) ->
        begin % synchronized
            (fun(Target_N68029) -> (erlang:get({Target_N68029, '$class'})):clear(Target_N68029) end)(erlang:get({This, list}))
        end.

addRunnable(This, Runnable) ->
        begin % synchronized
            case (not (fun(Target_N68107) -> (erlang:get({Target_N68107, '$class'})):contains(Target_N68107, Runnable) end)(erlang:get({This, runnableList}))) of
                true ->
                (fun(Target_N68146) -> (erlang:get({Target_N68146, '$class'})):add(Target_N68146, Runnable) end)(erlang:get({This, runnableList})),
                (fun(Target_N68184) -> (erlang:get({Target_N68184, '$class'})):add(Target_N68184, erlang:get({erlang:get({This, canvasStrings}), 'SCALED_IMAGES'})) end)(erlang:get({This, displayInfoSingleton}));
                false -> ok
            end
        end.

processRunnables(This) ->
        begin % synchronized
            erlang:put({local, ?MODULE, 'N68291', runnable}, undefined),
            Size = (fun(Target_N68352) -> (erlang:get({Target_N68352, '$class'})):size(Target_N68352) end)(erlang:get({This, runnableList})),
            lists:foreach(fun(Index) ->
                erlang:put({local, ?MODULE, 'N68291', runnable}, (fun(Target_N68409) -> (erlang:get({Target_N68409, '$class'})):get(Target_N68409, Index) end)(erlang:get({This, runnableList}))),
                (fun(Target_N68453) -> (erlang:get({Target_N68453, '$class'})):run(Target_N68453) end)(erlang:get({local, ?MODULE, 'N68291', runnable}))
            end, lists:seq(0, Size - 1)),
            (fun(Target_N68543) -> (erlang:get({Target_N68543, '$class'})):clear(Target_N68543) end)(erlang:get({This, runnableList}))
        end.

% throws Exception
set(This, Gl) ->
        Size = (fun(Target_N68620) -> (erlang:get({Target_N68620, '$class'})):size(Target_N68620) end)(erlang:get({This, list})),
        erlang:put({local, ?MODULE, 'N68594', image}, undefined),
        lists:foreach(fun(Index2) ->
            erlang:put({local, ?MODULE, 'N68594', image}, (fun(Target_N68708) -> (erlang:get({Target_N68708, '$class'})):get(Target_N68708, Index2) end)(erlang:get({This, list}))),
            (fun(Target_N68752) -> (erlang:get({Target_N68752, '$class'})):set(Target_N68752, Gl) end)(erlang:get({local, ?MODULE, 'N68594', image}))
        end, lists:seq(0, Size - 1)).

