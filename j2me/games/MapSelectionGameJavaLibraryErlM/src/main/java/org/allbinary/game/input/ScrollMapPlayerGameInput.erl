%
% AllBinary Open License Version 1
% Copyright (c) 2011 AllBinary
% 
% By agreeing to this license you and any business entity you represent are
% legally bound to the AllBinary Open License Version 1 legal agreement.
% 
% You may obtain the AllBinary Open License Version 1 legal agreement from
% AllBinary or the root directory of AllBinary's AllBinary Platform repository.
% 
% Created By: Travis Berthelot
%  
% Generated Code Do Not Modify
% package org.allbinary.game.input
% import javax.microedition.lcdui.MidpCanvas
% import javax.microedition.lcdui.Graphics
% import org.allbinary.util.BasicArrayList
% import org.allbinary.game.configuration.feature.Features
% import org.allbinary.game.configuration.feature.InputFeatureFactory
% import org.allbinary.game.input.event.GameKeyEvent
% import org.allbinary.game.layer.AllBinaryGameLayerManager
% import org.allbinary.game.layer.AllBinaryTiledLayer
% import org.allbinary.graphics.displayable.DisplayInfoSingleton
% import org.allbinary.layer.AllBinaryLayerManager
% import org.allbinary.layer.event.ScrollMapEvent
% import org.allbinary.layer.event.ScrollMapEventHandler
% import org.allbinary.media.graphics.geography.map.BasicGeographicMap
% import org.allbinary.util.BasicArrayListD

-module('ScrollMapPlayerGameInput').
-allbinary_package('org.allbinary.game.input').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['PlayerGameInput']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('PlayerGameInput', Function, Arguments).

init_fields(This) ->
    erlang:put({This, inputProcessorArray}, array:new(erlang:get({'InputFactory':getInstance(), 'MAX'}), {default, undefined})),
    erlang:put({This, border}, 150),
    allbinary_java:init_field(This, inputList, undefined),
    erlang:put({This, isSingleKeyProcessing}, ((fun(Target_N66192) -> (erlang:get({Target_N66192, '$class'})):isFeature(Target_N66192, erlang:get({'InputFeatureFactory':getInstance(), 'SINGLE_KEY_REPEAT_PRESS'})) end)('Features':getInstance()) orelse (fun(Target_N66243) -> (erlang:get({Target_N66243, '$class'})):isFeature(Target_N66243, erlang:get({'InputFeatureFactory':getInstance(), 'SINGLE_KEY_PRESS'})) end)('Features':getInstance()))),
    allbinary_java:init_field(This, geographicMapInterface, undefined),
    allbinary_java:init_field(This, maxBottom, 0),
    allbinary_java:init_field(This, maxRight, 0),
    erlang:put({This, scrollMapEvent}, 'ScrollMapEvent':new(This)),
    ok.


new(GeographicMapInterface, List, PlayerInputId) when is_integer(PlayerInputId) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, GeographicMapInterface, List, PlayerInputId),
    This.

'$init'(This, GeographicMapInterface, List, PlayerInputId) when is_integer(PlayerInputId) ->
        'PlayerGameInput':'$init'(This, List, 'BasicArrayListD':new(), PlayerInputId),
        init_fields(This),
        (erlang:get({This, '$class'})):initInputProcessors(This),
        erlang:put({This, geographicMapInterface}, GeographicMapInterface),
        erlang:put({This, inputList}, List),
        (erlang:get({This, '$class'})):init(This).

% throws Exception
move(This, Dx, Dy) when is_integer(Dx), is_integer(Dy) ->
        TerrainTiledLayer = (fun(Target_N66657) -> (erlang:get({Target_N66657, '$class'})):getAllBinaryTiledLayer(Target_N66657) end)(erlang:get({This, geographicMapInterface})),
        (erlang:get({TerrainTiledLayer, '$class'})):moveDXY(TerrainTiledLayer, (-Dx), (-Dy)),
        (fun(Target_N66744) -> (erlang:get({Target_N66744, '$class'})):setDxDy(Target_N66744, (-Dx), (-Dy)) end)(erlang:get({This, scrollMapEvent})),
        (fun(Target_N66796) -> (erlang:get({Target_N66796, '$class'})):fireEvent(Target_N66796, erlang:get({This, scrollMapEvent})) end)('ScrollMapEventHandler':getInstance());
move(This, Argument1, Argument2) ->
    'PlayerGameInput':move(This, Argument1, Argument2).

init(This) ->
        erlang:put({This, maxBottom}, (erlang:get({This, '$class'})):getSpecialHeight(This)),
        erlang:put({This, maxRight}, (erlang:get({This, '$class'})):getSpecialWidth(This)).

% throws Exception
scrollMiddleX(This) ->
        TerrainTiledLayer = (fun(Target_N66998) -> (erlang:get({Target_N66998, '$class'})):getAllBinaryTiledLayer(Target_N66998) end)(erlang:get({This, geographicMapInterface})),
        DisplayInfo = 'DisplayInfoSingleton':getInstance(),
        (erlang:get({This, '$class'})):move(This, (-(erlang:get({TerrainTiledLayer, '$class'})):getXP(TerrainTiledLayer)), 0),
        case ((erlang:get({TerrainTiledLayer, '$class'})):getWidth(TerrainTiledLayer) < (erlang:get({DisplayInfo, '$class'})):getLastWidth(DisplayInfo)) of
            true ->
            erlang:put({local, ?MODULE, 'N66979', diffX}, (((((erlang:get({DisplayInfo, '$class'})):getLastWidth(DisplayInfo) - (erlang:get({TerrainTiledLayer, '$class'})):getWidth(TerrainTiledLayer))) bsr 1))),
            (erlang:get({This, '$class'})):move(This, (-erlang:get({local, ?MODULE, 'N66979', diffX})), 0);
            false ->
            erlang:put({local, ?MODULE, 'N66979', diffX}, (((((erlang:get({TerrainTiledLayer, '$class'})):getWidth(TerrainTiledLayer) - (erlang:get({DisplayInfo, '$class'})):getLastWidth(DisplayInfo))) bsr 1))),
            (erlang:get({This, '$class'})):move(This, erlang:get({local, ?MODULE, 'N66979', diffX}), 0)
        end.

% throws Exception
scrollY(This, Anchor) when is_integer(Anchor) ->
        TerrainTiledLayer = (fun(Target_N67444) -> (erlang:get({Target_N67444, '$class'})):getAllBinaryTiledLayer(Target_N67444) end)(erlang:get({This, geographicMapInterface})),
        DisplayInfo = 'DisplayInfoSingleton':getInstance(),
        case (Anchor =:= erlang:get(allbinary_java:static_key('Graphics', 'TOP'))) of
            true ->
            (fun(Target_N67947) -> (erlang:get({Target_N67947, '$class'})):putF(Target_N67947, "Top", This, "scrollY") end)(erlang:get({This, logUtil}));
            false ->
            case (Anchor =:= erlang:get(allbinary_java:static_key('Graphics', 'BOTTOM'))) of
            true ->
            (fun(Target_N67808) -> (erlang:get({Target_N67808, '$class'})):putF(Target_N67808, "Bottom", This, "scrollY") end)(erlang:get({This, logUtil})),
            erlang:put({local, ?MODULE, 'N67425', diffY}, (((erlang:get({TerrainTiledLayer, '$class'})):getHeight(TerrainTiledLayer) - (erlang:get({DisplayInfo, '$class'})):getLastHeight(DisplayInfo)))),
            (erlang:get({This, '$class'})):move(This, 0, erlang:get({local, ?MODULE, 'N67425', diffY}));
            false ->
            case (Anchor =:= erlang:get(allbinary_java:static_key('Graphics', 'VCENTER'))) of
            true ->
            (fun(Target_N67656) -> (erlang:get({Target_N67656, '$class'})):putF(Target_N67656, "Center", This, "scrollY") end)(erlang:get({This, logUtil})),
            erlang:put({local, ?MODULE, 'N67425', diffY}, allbinary_java:divide((((erlang:get({TerrainTiledLayer, '$class'})):getHeight(TerrainTiledLayer) - (erlang:get({DisplayInfo, '$class'})):getLastHeight(DisplayInfo))), 2)),
            (erlang:get({This, '$class'})):move(This, 0, erlang:get({local, ?MODULE, 'N67425', diffY}));
            false ->
            erlang:error({'Exception', "No Such Anchor Supported"})
        end
        end
        end;
scrollY(This, Argument1) ->
    'PlayerGameInput':scrollY(This, Argument1).

% throws Exception
up(This) ->
        Y = ((fun(Target_N68055) -> (erlang:get({Target_N68055, '$class'})):getYP(Target_N68055) end)((fun(Target_N68062) -> (erlang:get({Target_N68062, '$class'})):getAllBinaryTiledLayer(Target_N68062) end)(erlang:get({This, geographicMapInterface}))) - 10),
        case (erlang:get({This, '$class'})):keepOnMapMinY(This, Y) of
            true ->
            (erlang:get({This, '$class'})):move(This, 0, (-10));
            false -> ok
        end.

% throws Exception
down(This) ->
        Y = ((-(fun(Target_N68218) -> (erlang:get({Target_N68218, '$class'})):getYP(Target_N68218) end)((fun(Target_N68225) -> (erlang:get({Target_N68225, '$class'})):getAllBinaryTiledLayer(Target_N68225) end)(erlang:get({This, geographicMapInterface})))) + 10),
        case (erlang:get({This, '$class'})):keepOnMapMaxY(This, Y) of
            true ->
            (erlang:get({This, '$class'})):move(This, 0, 10);
            false -> ok
        end.

% throws Exception
right(This) ->
        X = ((fun(Target_N68373) -> (erlang:get({Target_N68373, '$class'})):getYP(Target_N68373) end)((fun(Target_N68380) -> (erlang:get({Target_N68380, '$class'})):getAllBinaryTiledLayer(Target_N68380) end)(erlang:get({This, geographicMapInterface}))) + 10),
        case (erlang:get({This, '$class'})):keepOnMapMinX(This, X) of
            true ->
            (erlang:get({This, '$class'})):move(This, 10, 0);
            false -> ok
        end.

% throws Exception
left(This) ->
        X = ((-(fun(Target_N68531) -> (erlang:get({Target_N68531, '$class'})):getYP(Target_N68531) end)((fun(Target_N68538) -> (erlang:get({Target_N68538, '$class'})):getAllBinaryTiledLayer(Target_N68538) end)(erlang:get({This, geographicMapInterface})))) - 10),
        case (erlang:get({This, '$class'})):keepOnMapMaxX(This, X) of
            true ->
            (erlang:get({This, '$class'})):move(This, (-10), 0);
            false -> ok
        end.

initInputProcessors(This) ->
        erlang:put({This, inputProcessorArray}, array:set(erlang:get(allbinary_java:static_key('MidpCanvas', 'UP')), 'ScrollMapUpGameInputProcessor':new(This), erlang:get({This, inputProcessorArray}))),
        erlang:put({This, inputProcessorArray}, array:set(erlang:get(allbinary_java:static_key('MidpCanvas', 'DOWN')), 'ScrollMapDownGameInputProcessor':new(This), erlang:get({This, inputProcessorArray}))),
        erlang:put({This, inputProcessorArray}, array:set(erlang:get(allbinary_java:static_key('MidpCanvas', 'KEY_NUM9')), 'ScrollMapRightGameInputProcessor':new(This), erlang:get({This, inputProcessorArray}))),
        erlang:put({This, inputProcessorArray}, array:set(erlang:get(allbinary_java:static_key('MidpCanvas', 'KEY_NUM7')), 'ScrollMapLeftGameInputProcessor':new(This), erlang:get({This, inputProcessorArray}))),
        'GameInputProcessorUtil':init(erlang:get({This, inputProcessorArray})).

% throws Exception
processInputKey(This, Key) when is_integer(Key) ->
        (fun(Target_N68974) -> (erlang:get({Target_N68974, '$class'})):processEvent(Target_N68974, 'AllBinaryGameLayerManager':getNullInstance(), erlang:get(allbinary_java:static_key('GameKeyEvent', 'NONE'))) end)(array:get(Key, erlang:get({This, inputProcessorArray})));
processInputKey(This, Argument1) ->
    'PlayerGameInput':processInputKey(This, Argument1).

% throws Exception
processInput(This, LayerManager) ->
        try
            Size = (fun(Target_N69112) -> (erlang:get({Target_N69112, '$class'})):size(Target_N69112) end)(erlang:get({This, inputList})),
            erlang:put({local, ?MODULE, 'N69085', key}, 0),
            lists:foreach(fun(Index) ->
                GameKeyEvent = (fun(Target_N69192) -> (erlang:get({Target_N69192, '$class'})):get(Target_N69192, Index) end)(erlang:get({This, inputList})),
                erlang:put({local, ?MODULE, 'N69085', key}, (erlang:get({GameKeyEvent, '$class'})):getKey(GameKeyEvent)),
                (erlang:get({This, '$class'})):processInputKey(This, erlang:get({local, ?MODULE, 'N69085', key}))
            end, lists:seq(0, Size - 1)),
            case erlang:get({This, isSingleKeyProcessing}) of
                true ->
                (erlang:get({This, '$class'})):clear(This);
                false ->
                (erlang:get({This, '$class'})):update(This)
            end
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            (fun(Target_N69446) -> (erlang:get({Target_N69446, '$class'})):put(Target_N69446, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, erlang:get({erlang:get({This, gameInputStrings}), 'PROCESS_INPUT'}), E) end)(erlang:get({This, logUtil}))
        end.

getSpecialHeight(This) ->
        try
        TerrainTiledLayer = (fun(Target_N69607) -> (erlang:get({Target_N69607, '$class'})):getAllBinaryTiledLayer(Target_N69607) end)(erlang:get({This, geographicMapInterface})),
        DisplayInfo = 'DisplayInfoSingleton':getInstance(),
        case ((erlang:get({TerrainTiledLayer, '$class'})):getHeight(TerrainTiledLayer) > (erlang:get({DisplayInfo, '$class'})):getLastHeight(DisplayInfo)) of
            true ->
            throw({'$return', ((erlang:get({TerrainTiledLayer, '$class'})):getHeight(TerrainTiledLayer) - (erlang:get({DisplayInfo, '$class'})):getLastHeight(DisplayInfo))});
            false ->
            throw({'$return', (((erlang:get({DisplayInfo, '$class'})):getLastHeight(DisplayInfo) - (erlang:get({TerrainTiledLayer, '$class'})):getHeight(TerrainTiledLayer)) + (erlang:get({TerrainTiledLayer, '$class'})):getCellHeight(TerrainTiledLayer))})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

getSpecialWidth(This) ->
        try
        TerrainTiledLayer = (fun(Target_N69880) -> (erlang:get({Target_N69880, '$class'})):getAllBinaryTiledLayer(Target_N69880) end)(erlang:get({This, geographicMapInterface})),
        DisplayInfo = 'DisplayInfoSingleton':getInstance(),
        case ((erlang:get({TerrainTiledLayer, '$class'})):getWidth(TerrainTiledLayer) > (erlang:get({DisplayInfo, '$class'})):getLastWidth(DisplayInfo)) of
            true ->
            throw({'$return', ((erlang:get({TerrainTiledLayer, '$class'})):getWidth(TerrainTiledLayer) - (erlang:get({DisplayInfo, '$class'})):getLastWidth(DisplayInfo))});
            false ->
            throw({'$return', (((erlang:get({DisplayInfo, '$class'})):getLastWidth(DisplayInfo) - (erlang:get({TerrainTiledLayer, '$class'})):getWidth(TerrainTiledLayer)) + (erlang:get({TerrainTiledLayer, '$class'})):getCellWidth(TerrainTiledLayer))})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

keepOnMapMaxY(This, NewY) when is_integer(NewY) ->
        try
        Y = (fun(Target_N70153) -> (erlang:get({Target_N70153, '$class'})):getYP(Target_N70153) end)((fun(Target_N70160) -> (erlang:get({Target_N70160, '$class'})):getAllBinaryTiledLayer(Target_N70160) end)(erlang:get({This, geographicMapInterface}))),
        case (Y > (erlang:get({This, maxBottom}) + erlang:get({This, border}))) of
            true ->
            throw({'$return', false});
            false ->
            throw({'$return', true})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end;
keepOnMapMaxY(This, Argument1) ->
    'PlayerGameInput':keepOnMapMaxY(This, Argument1).

keepOnMapMinY(This, NewY) when is_integer(NewY) ->
        try
        Y = (fun(Target_N70323) -> (erlang:get({Target_N70323, '$class'})):getYP(Target_N70323) end)((fun(Target_N70330) -> (erlang:get({Target_N70330, '$class'})):getAllBinaryTiledLayer(Target_N70330) end)(erlang:get({This, geographicMapInterface}))),
        case (Y < (-erlang:get({This, border}))) of
            true ->
            throw({'$return', false});
            false ->
            throw({'$return', true})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end;
keepOnMapMinY(This, Argument1) ->
    'PlayerGameInput':keepOnMapMinY(This, Argument1).

keepOnMapMaxX(This, NewX) when is_integer(NewX) ->
        try
        X = (fun(Target_N70482) -> (erlang:get({Target_N70482, '$class'})):getXP(Target_N70482) end)((fun(Target_N70489) -> (erlang:get({Target_N70489, '$class'})):getAllBinaryTiledLayer(Target_N70489) end)(erlang:get({This, geographicMapInterface}))),
        case (X < ((-erlang:get({This, maxRight})) - erlang:get({This, border}))) of
            true ->
            throw({'$return', false});
            false ->
            throw({'$return', true})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end;
keepOnMapMaxX(This, Argument1) ->
    'PlayerGameInput':keepOnMapMaxX(This, Argument1).

keepOnMapMinX(This, NewX) when is_integer(NewX) ->
        try
        X = (fun(Target_N70657) -> (erlang:get({Target_N70657, '$class'})):getXP(Target_N70657) end)((fun(Target_N70664) -> (erlang:get({Target_N70664, '$class'})):getAllBinaryTiledLayer(Target_N70664) end)(erlang:get({This, geographicMapInterface}))),
        case (X > erlang:get({This, border})) of
            true ->
            throw({'$return', false});
            false ->
            throw({'$return', true})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end;
keepOnMapMinX(This, Argument1) ->
    'PlayerGameInput':keepOnMapMinX(This, Argument1).

