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
% package org.allbinary.media.graphics.geography.map
% import org.allbinary.string.CommonStrings
% import org.allbinary.game.layer.AllBinaryTiledLayer
% import org.allbinary.logic.StdUtil
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.util.ABHashtable

-module('GeographicMapCellPositionFactory').
-allbinary_package('org.allbinary.media.graphics.geography.map').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['GeographicMapCellPositionBaseFactory']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('GeographicMapCellPositionBaseFactory', Function, Arguments).

static_init() ->
    erlang:put({?MODULE, hashtable}, (fun(Target_N65847) -> (erlang:get({Target_N65847, '$class'})):createHashtable(Target_N65847) end)('StdUtil':getInstance())),
    ok.

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    ok.

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    'GeographicMapCellPositionBaseFactory':'$init'(This),
    init_fields(This).


% throws Exception
getInstance(This, GeographicMapInterface) ->
        try
        CommonStrings = 'CommonStrings':getInstance(),
        AllBinaryTiledLayer = (erlang:get({GeographicMapInterface, '$class'})):getAllBinaryTiledLayer(GeographicMapInterface),
        erlang:put({local, ?MODULE, 'N65905', geographicMapCellPositionFactoryCanBeNull}, (fun(Target_N66024) -> (erlang:get({Target_N66024, '$class'})):get(Target_N66024, (erlang:get({AllBinaryTiledLayer, '$class'})):getDataId(AllBinaryTiledLayer)) end)(erlang:get(allbinary_java:static_key('GeographicMapCellPositionFactory', hashtable)))),
        case (erlang:get({local, ?MODULE, 'N65905', geographicMapCellPositionFactoryCanBeNull}) =:= undefined) of
            true ->
            (fun(Target_N66256) -> (erlang:get({Target_N66256, '$class'})):putF(Target_N66256, (fun(Target_N66276) -> (erlang:get({Target_N66276, '$class'})):toString(Target_N66276) end)((fun(Target_N66283) -> (erlang:get({Target_N66283, '$class'})):appendint(Target_N66283, trunc((fun(Target_N66319) -> (erlang:get({Target_N66319, '$class'})):intValue(Target_N66319) end)((erlang:get({AllBinaryTiledLayer, '$class'})):getDataId(AllBinaryTiledLayer)))) end)((fun(Target_N66290) -> (erlang:get({Target_N66290, '$class'})):append(Target_N66290, "Creating GeographicMapCellPositionFactory for TileLayer: ") end)('StringMaker':new()))), This, erlang:get({CommonStrings, 'GET_INSTANCE'})) end)(erlang:get({This, logUtil})),
            erlang:put({local, ?MODULE, 'N65905', geographicMapCellPositionFactoryCanBeNull}, 'BasicGeographicMapCellPositionFactory':new(GeographicMapInterface)),
            (fun(Target_N66411) -> (erlang:get({Target_N66411, '$class'})):put(Target_N66411, (erlang:get({AllBinaryTiledLayer, '$class'})):getDataId(AllBinaryTiledLayer), erlang:get({local, ?MODULE, 'N65905', geographicMapCellPositionFactoryCanBeNull})) end)(erlang:get(allbinary_java:static_key('GeographicMapCellPositionFactory', hashtable))),
            throw({'$return', erlang:get({local, ?MODULE, 'N65905', geographicMapCellPositionFactoryCanBeNull})});
            false ->
            (fun(Target_N66110) -> (erlang:get({Target_N66110, '$class'})):putF(Target_N66110, (fun(Target_N66130) -> (erlang:get({Target_N66130, '$class'})):toString(Target_N66130) end)((fun(Target_N66137) -> (erlang:get({Target_N66137, '$class'})):appendint(Target_N66137, trunc((fun(Target_N66173) -> (erlang:get({Target_N66173, '$class'})):intValue(Target_N66173) end)((erlang:get({AllBinaryTiledLayer, '$class'})):getDataId(AllBinaryTiledLayer)))) end)((fun(Target_N66144) -> (erlang:get({Target_N66144, '$class'})):append(Target_N66144, "Reusing GeographicMapCellPositionFactory for TileLayer: ") end)('StringMaker':new()))), This, erlang:get({CommonStrings, 'GET_INSTANCE'})) end)(erlang:get({This, logUtil})),
            throw({'$return', erlang:get({local, ?MODULE, 'N65905', geographicMapCellPositionFactoryCanBeNull})})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

getHashtable() ->
        erlang:get(allbinary_java:static_key('GeographicMapCellPositionFactory', hashtable)).

