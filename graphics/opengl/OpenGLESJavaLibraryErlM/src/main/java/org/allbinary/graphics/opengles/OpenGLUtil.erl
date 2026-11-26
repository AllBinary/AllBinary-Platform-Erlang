% Generated Code Do Not Modify
% package org.allbinary.graphics.opengles
% import javax.microedition.khronos.opengles.GL10
% import javax.microedition.lcdui.Image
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
                'PreLogUtil':put(allbinary_java:string_concat([erlang:get({'CommonLabels':getInstance(), 'START_LABEL'}), (fun(Target_N66899) -> (erlang:get({Target_N66899, '$class'})):toString(Target_N66899) end)('OpenGLCapabilities':getInstance())]), This, erlang:get({erlang:get({This, renderStrings}), 'ON_SURFACE_CREATED'}));
                false -> ok
            end
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            (fun(Target_N66967) -> (erlang:get({Target_N66967, '$class'})):put(Target_N66967, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, erlang:get({erlang:get({This, renderStrings}), 'ON_SURFACE_CREATED'}), E) end)(erlang:get({This, logUtil}))
        end.

onSurfaceCreated(This, Gl, LoadTextures) ->
        try
            (erlang:get({LoadTextures, '$class'})):load(LoadTextures, Gl),
            (fun(Target_N67159) -> (erlang:get({Target_N67159, '$class'})):logError(Target_N67159, Gl) end)('OpenGLLogUtil':getInstance())
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            (fun(Target_N67210) -> (erlang:get({Target_N67210, '$class'})):put(Target_N67210, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, erlang:get({erlang:get({This, renderStrings}), 'ON_SURFACE_CREATED'}), E) end)(erlang:get({This, logUtil}))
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
        (fun(Target_N67589) -> (erlang:get({Target_N67589, '$class'})):update(Target_N67589, Gl) end)(('OpenGLImageCacheFactory':getInstance())),
        (erlang:get({This, '$class'})):processRunnables(This),
        (erlang:get({This, '$class'})):set(This, Gl).

addImage(This, Image) ->
        try
        EncapsulateImage = (fun(Target_N67791) -> (erlang:get({Target_N67791, '$class'})):encapsulate(Target_N67791, Image) end)(erlang:get({This, preResourceImageUtil})),
        case (EncapsulateImage =/= Image) of
            true ->
            begin % synchronized
                (fun(Target_N67877) -> (erlang:get({Target_N67877, '$class'})):add(Target_N67877, EncapsulateImage) end)(erlang:get({This, list}))
            end,
            throw({'$return', EncapsulateImage});
            false -> ok
        end,
        Image
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

clear(This) ->
        begin % synchronized
            (fun(Target_N68025) -> (erlang:get({Target_N68025, '$class'})):clear(Target_N68025) end)(erlang:get({This, list}))
        end.

addRunnable(This, Runnable) ->
        begin % synchronized
            case (not (fun(Target_N68103) -> (erlang:get({Target_N68103, '$class'})):contains(Target_N68103, Runnable) end)(erlang:get({This, runnableList}))) of
                true ->
                (fun(Target_N68142) -> (erlang:get({Target_N68142, '$class'})):add(Target_N68142, Runnable) end)(erlang:get({This, runnableList})),
                (fun(Target_N68180) -> (erlang:get({Target_N68180, '$class'})):add(Target_N68180, erlang:get({erlang:get({This, canvasStrings}), 'SCALED_IMAGES'})) end)(erlang:get({This, displayInfoSingleton}));
                false -> ok
            end
        end.

processRunnables(This) ->
        begin % synchronized
            erlang:put({local, ?MODULE, 'N68287', runnable}, undefined),
            Size = (fun(Target_N68348) -> (erlang:get({Target_N68348, '$class'})):size(Target_N68348) end)(erlang:get({This, runnableList})),
            lists:foreach(fun(Index) ->
                erlang:put({local, ?MODULE, 'N68287', runnable}, (fun(Target_N68405) -> (erlang:get({Target_N68405, '$class'})):get(Target_N68405, Index) end)(erlang:get({This, runnableList}))),
                (fun(Target_N68449) -> (erlang:get({Target_N68449, '$class'})):run(Target_N68449) end)(erlang:get({local, ?MODULE, 'N68287', runnable}))
            end, lists:seq(0, Size - 1)),
            (fun(Target_N68539) -> (erlang:get({Target_N68539, '$class'})):clear(Target_N68539) end)(erlang:get({This, runnableList}))
        end.

% throws Exception
set(This, Gl) ->
        Size = (fun(Target_N68616) -> (erlang:get({Target_N68616, '$class'})):size(Target_N68616) end)(erlang:get({This, list})),
        erlang:put({local, ?MODULE, 'N68590', image}, undefined),
        lists:foreach(fun(Index2) ->
            erlang:put({local, ?MODULE, 'N68590', image}, (fun(Target_N68704) -> (erlang:get({Target_N68704, '$class'})):get(Target_N68704, Index2) end)(erlang:get({This, list}))),
            (fun(Target_N68748) -> (erlang:get({Target_N68748, '$class'})):set(Target_N68748, Gl) end)(erlang:get({local, ?MODULE, 'N68590', image}))
        end, lists:seq(0, Size - 1)).

