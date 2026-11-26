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
% import javax.microedition.lcdui.Canvas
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
    erlang:put({This, isSingleKeyProcessing}, ((fun(Target_N66191) -> (erlang:get({Target_N66191, '$class'})):isFeature(Target_N66191, erlang:get({'InputFeatureFactory':getInstance(), 'SINGLE_KEY_REPEAT_PRESS'})) end)('Features':getInstance()) orelse (fun(Target_N66242) -> (erlang:get({Target_N66242, '$class'})):isFeature(Target_N66242, erlang:get({'InputFeatureFactory':getInstance(), 'SINGLE_KEY_PRESS'})) end)('Features':getInstance()))),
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
        TerrainTiledLayer = (fun(Target_N66656) -> (erlang:get({Target_N66656, '$class'})):getAllBinaryTiledLayer(Target_N66656) end)(erlang:get({This, geographicMapInterface})),
        (erlang:get({TerrainTiledLayer, '$class'})):moveDXY(TerrainTiledLayer, (-Dx), (-Dy)),
        (fun(Target_N66743) -> (erlang:get({Target_N66743, '$class'})):setDxDy(Target_N66743, (-Dx), (-Dy)) end)(erlang:get({This, scrollMapEvent})),
        (fun(Target_N66795) -> (erlang:get({Target_N66795, '$class'})):fireEvent(Target_N66795, erlang:get({This, scrollMapEvent})) end)('ScrollMapEventHandler':getInstance());
move(This, Argument1, Argument2) ->
    'PlayerGameInput':move(This, Argument1, Argument2).

init(This) ->
        erlang:put({This, maxBottom}, (erlang:get({This, '$class'})):getSpecialHeight(This)),
        erlang:put({This, maxRight}, (erlang:get({This, '$class'})):getSpecialWidth(This)).

% throws Exception
scrollMiddleX(This) ->
        TerrainTiledLayer = (fun(Target_N66997) -> (erlang:get({Target_N66997, '$class'})):getAllBinaryTiledLayer(Target_N66997) end)(erlang:get({This, geographicMapInterface})),
        DisplayInfo = 'DisplayInfoSingleton':getInstance(),
        (erlang:get({This, '$class'})):move(This, (-(erlang:get({TerrainTiledLayer, '$class'})):getXP(TerrainTiledLayer)), 0),
        case ((erlang:get({TerrainTiledLayer, '$class'})):getWidth(TerrainTiledLayer) < (erlang:get({DisplayInfo, '$class'})):getLastWidth(DisplayInfo)) of
            true ->
            erlang:put({local, ?MODULE, 'N66978', diffX}, (((((erlang:get({DisplayInfo, '$class'})):getLastWidth(DisplayInfo) - (erlang:get({TerrainTiledLayer, '$class'})):getWidth(TerrainTiledLayer))) bsr 1))),
            (erlang:get({This, '$class'})):move(This, (-erlang:get({local, ?MODULE, 'N66978', diffX})), 0);
            false ->
            erlang:put({local, ?MODULE, 'N66978', diffX}, (((((erlang:get({TerrainTiledLayer, '$class'})):getWidth(TerrainTiledLayer) - (erlang:get({DisplayInfo, '$class'})):getLastWidth(DisplayInfo))) bsr 1))),
            (erlang:get({This, '$class'})):move(This, erlang:get({local, ?MODULE, 'N66978', diffX}), 0)
        end.

% throws Exception
scrollY(This, Anchor) when is_integer(Anchor) ->
        TerrainTiledLayer = (fun(Target_N67443) -> (erlang:get({Target_N67443, '$class'})):getAllBinaryTiledLayer(Target_N67443) end)(erlang:get({This, geographicMapInterface})),
        DisplayInfo = 'DisplayInfoSingleton':getInstance(),
        case (Anchor =:= erlang:get(allbinary_java:static_key('Graphics', 'TOP'))) of
            true ->
            (fun(Target_N67946) -> (erlang:get({Target_N67946, '$class'})):putF(Target_N67946, "Top", This, "scrollY") end)(erlang:get({This, logUtil}));
            false ->
            case (Anchor =:= erlang:get(allbinary_java:static_key('Graphics', 'BOTTOM'))) of
            true ->
            (fun(Target_N67807) -> (erlang:get({Target_N67807, '$class'})):putF(Target_N67807, "Bottom", This, "scrollY") end)(erlang:get({This, logUtil})),
            erlang:put({local, ?MODULE, 'N67424', diffY}, (((erlang:get({TerrainTiledLayer, '$class'})):getHeight(TerrainTiledLayer) - (erlang:get({DisplayInfo, '$class'})):getLastHeight(DisplayInfo)))),
            (erlang:get({This, '$class'})):move(This, 0, erlang:get({local, ?MODULE, 'N67424', diffY}));
            false ->
            case (Anchor =:= erlang:get(allbinary_java:static_key('Graphics', 'VCENTER'))) of
            true ->
            (fun(Target_N67655) -> (erlang:get({Target_N67655, '$class'})):putF(Target_N67655, "Center", This, "scrollY") end)(erlang:get({This, logUtil})),
            erlang:put({local, ?MODULE, 'N67424', diffY}, allbinary_java:divide((((erlang:get({TerrainTiledLayer, '$class'})):getHeight(TerrainTiledLayer) - (erlang:get({DisplayInfo, '$class'})):getLastHeight(DisplayInfo))), 2)),
            (erlang:get({This, '$class'})):move(This, 0, erlang:get({local, ?MODULE, 'N67424', diffY}));
            false ->
            erlang:error({'Exception', "No Such Anchor Supported"})
        end
        end
        end;
scrollY(This, Argument1) ->
    'PlayerGameInput':scrollY(This, Argument1).

% throws Exception
up(This) ->
        Y = ((fun(Target_N68054) -> (erlang:get({Target_N68054, '$class'})):getYP(Target_N68054) end)((fun(Target_N68061) -> (erlang:get({Target_N68061, '$class'})):getAllBinaryTiledLayer(Target_N68061) end)(erlang:get({This, geographicMapInterface}))) - 10),
        case (erlang:get({This, '$class'})):keepOnMapMinY(This, Y) of
            true ->
            (erlang:get({This, '$class'})):move(This, 0, (-10));
            false -> ok
        end.

% throws Exception
down(This) ->
        Y = ((-(fun(Target_N68217) -> (erlang:get({Target_N68217, '$class'})):getYP(Target_N68217) end)((fun(Target_N68224) -> (erlang:get({Target_N68224, '$class'})):getAllBinaryTiledLayer(Target_N68224) end)(erlang:get({This, geographicMapInterface})))) + 10),
        case (erlang:get({This, '$class'})):keepOnMapMaxY(This, Y) of
            true ->
            (erlang:get({This, '$class'})):move(This, 0, 10);
            false -> ok
        end.

% throws Exception
right(This) ->
        X = ((fun(Target_N68372) -> (erlang:get({Target_N68372, '$class'})):getYP(Target_N68372) end)((fun(Target_N68379) -> (erlang:get({Target_N68379, '$class'})):getAllBinaryTiledLayer(Target_N68379) end)(erlang:get({This, geographicMapInterface}))) + 10),
        case (erlang:get({This, '$class'})):keepOnMapMinX(This, X) of
            true ->
            (erlang:get({This, '$class'})):move(This, 10, 0);
            false -> ok
        end.

% throws Exception
left(This) ->
        X = ((-(fun(Target_N68530) -> (erlang:get({Target_N68530, '$class'})):getYP(Target_N68530) end)((fun(Target_N68537) -> (erlang:get({Target_N68537, '$class'})):getAllBinaryTiledLayer(Target_N68537) end)(erlang:get({This, geographicMapInterface})))) - 10),
        case (erlang:get({This, '$class'})):keepOnMapMaxX(This, X) of
            true ->
            (erlang:get({This, '$class'})):move(This, (-10), 0);
            false -> ok
        end.

initInputProcessors(This) ->
        erlang:put({This, inputProcessorArray}, array:set(erlang:get(allbinary_java:static_key('Canvas', 'UP')), 'ScrollMapUpGameInputProcessor':new(This), erlang:get({This, inputProcessorArray}))),
        erlang:put({This, inputProcessorArray}, array:set(erlang:get(allbinary_java:static_key('Canvas', 'DOWN')), 'ScrollMapDownGameInputProcessor':new(This), erlang:get({This, inputProcessorArray}))),
        erlang:put({This, inputProcessorArray}, array:set(erlang:get(allbinary_java:static_key('Canvas', 'KEY_NUM9')), 'ScrollMapRightGameInputProcessor':new(This), erlang:get({This, inputProcessorArray}))),
        erlang:put({This, inputProcessorArray}, array:set(erlang:get(allbinary_java:static_key('Canvas', 'KEY_NUM7')), 'ScrollMapLeftGameInputProcessor':new(This), erlang:get({This, inputProcessorArray}))),
        'GameInputProcessorUtil':init(erlang:get({This, inputProcessorArray})).

% throws Exception
processInputKey(This, Key) when is_integer(Key) ->
        (fun(Target_N68969) -> (erlang:get({Target_N68969, '$class'})):processEvent(Target_N68969, 'AllBinaryGameLayerManager':getNullInstance(), erlang:get(allbinary_java:static_key('GameKeyEvent', 'NONE'))) end)(array:get(Key, erlang:get({This, inputProcessorArray})));
processInputKey(This, Argument1) ->
    'PlayerGameInput':processInputKey(This, Argument1).

% throws Exception
processInput(This, LayerManager) ->
        try
            Size = (fun(Target_N69107) -> (erlang:get({Target_N69107, '$class'})):size(Target_N69107) end)(erlang:get({This, inputList})),
            erlang:put({local, ?MODULE, 'N69080', key}, 0),
            lists:foreach(fun(Index) ->
                GameKeyEvent = (fun(Target_N69187) -> (erlang:get({Target_N69187, '$class'})):get(Target_N69187, Index) end)(erlang:get({This, inputList})),
                erlang:put({local, ?MODULE, 'N69080', key}, (erlang:get({GameKeyEvent, '$class'})):getKey(GameKeyEvent)),
                (erlang:get({This, '$class'})):processInputKey(This, erlang:get({local, ?MODULE, 'N69080', key}))
            end, lists:seq(0, Size - 1)),
            case erlang:get({This, isSingleKeyProcessing}) of
                true ->
                (erlang:get({This, '$class'})):clear(This);
                false ->
                (erlang:get({This, '$class'})):update(This)
            end
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            (fun(Target_N69441) -> (erlang:get({Target_N69441, '$class'})):put(Target_N69441, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, erlang:get({erlang:get({This, gameInputStrings}), 'PROCESS_INPUT'}), E) end)(erlang:get({This, logUtil}))
        end.

getSpecialHeight(This) ->
        try
        TerrainTiledLayer = (fun(Target_N69602) -> (erlang:get({Target_N69602, '$class'})):getAllBinaryTiledLayer(Target_N69602) end)(erlang:get({This, geographicMapInterface})),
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
        TerrainTiledLayer = (fun(Target_N69875) -> (erlang:get({Target_N69875, '$class'})):getAllBinaryTiledLayer(Target_N69875) end)(erlang:get({This, geographicMapInterface})),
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
        Y = (fun(Target_N70148) -> (erlang:get({Target_N70148, '$class'})):getYP(Target_N70148) end)((fun(Target_N70155) -> (erlang:get({Target_N70155, '$class'})):getAllBinaryTiledLayer(Target_N70155) end)(erlang:get({This, geographicMapInterface}))),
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
        Y = (fun(Target_N70318) -> (erlang:get({Target_N70318, '$class'})):getYP(Target_N70318) end)((fun(Target_N70325) -> (erlang:get({Target_N70325, '$class'})):getAllBinaryTiledLayer(Target_N70325) end)(erlang:get({This, geographicMapInterface}))),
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
        X = (fun(Target_N70477) -> (erlang:get({Target_N70477, '$class'})):getXP(Target_N70477) end)((fun(Target_N70484) -> (erlang:get({Target_N70484, '$class'})):getAllBinaryTiledLayer(Target_N70484) end)(erlang:get({This, geographicMapInterface}))),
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
        X = (fun(Target_N70652) -> (erlang:get({Target_N70652, '$class'})):getXP(Target_N70652) end)((fun(Target_N70659) -> (erlang:get({Target_N70659, '$class'})):getAllBinaryTiledLayer(Target_N70659) end)(erlang:get({This, geographicMapInterface}))),
        case (X > erlang:get({This, border})) of
            true ->
            throw({'$return', false});
            false ->
            throw({'$return', true})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end;
keepOnMapMinX(This, Argument1) ->
    'PlayerGameInput':keepOnMapMinX(This, Argument1).

