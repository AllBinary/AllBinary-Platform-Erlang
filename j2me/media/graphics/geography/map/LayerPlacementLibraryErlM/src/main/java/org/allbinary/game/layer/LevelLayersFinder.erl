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
% package org.allbinary.game.layer
% import java.util.Enumeration
% import org.allbinary.layer.Layer
% import org.allbinary.logic.math.SmallIntegerSingletonFactory
% import org.allbinary.util.ABHashtable
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.allbinary.util.EnumerationUtil

-module('LevelLayersFinder').
-allbinary_package('org.allbinary.game.layer').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, instance}, 'LevelLayersFinder':new()),
    ok.

init_fields(This) ->
    erlang:put({This, enumerationUtil}, 'EnumerationUtil':getInstance()),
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
        erlang:get(allbinary_java:static_key('LevelLayersFinder', instance)).

get(This, Hashtable) ->
        SmallIntegerSingletonFactory = 'SmallIntegerSingletonFactory':getInstance(),
        List = 'BasicArrayListD':new(),
        Enumeration = (erlang:get({Hashtable, '$class'})):keys(Hashtable),
        erlang:put({local, ?MODULE, 'N65916', layerHashtableCanBeNull}, undefined),
        erlang:put({local, ?MODULE, 'N65916', integerCanBeNull}, undefined),
        erlang:put({local, ?MODULE, 'N65916', cachedIntegerCanBeNull}, undefined),
        (fun Loop() -> case (fun(Target_N66491) -> (erlang:get({Target_N66491, '$class'})):hasMoreElements(Target_N66491, Enumeration) end)(erlang:get({This, enumerationUtil})) of true ->
            erlang:put({local, ?MODULE, 'N65916', layerHashtableCanBeNull}, (erlang:get({Hashtable, '$class'})):get(Hashtable, (fun(Target_N66216) -> (erlang:get({Target_N66216, '$class'})):nextElement(Target_N66216, Enumeration) end)(erlang:get({This, enumerationUtil})))),
            erlang:put({local, ?MODULE, 'N65916', integerCanBeNull}, (fun(Target_N66305) -> (erlang:get({Target_N66305, '$class'})):get(Target_N66305, erlang:get(allbinary_java:static_key('Layer', 'ID'))) end)(erlang:get({local, ?MODULE, 'N65916', layerHashtableCanBeNull}))),
            erlang:put({local, ?MODULE, 'N65916', cachedIntegerCanBeNull}, (erlang:get({SmallIntegerSingletonFactory, '$class'})):getAt(SmallIntegerSingletonFactory, (fun(Target_N66395) -> (erlang:get({Target_N66395, '$class'})):intValue(Target_N66395) end)(erlang:get({local, ?MODULE, 'N65916', integerCanBeNull})))),
            case (not (erlang:get({List, '$class'})):contains(List, erlang:get({local, ?MODULE, 'N65916', cachedIntegerCanBeNull}))) of
                true ->
                (erlang:get({List, '$class'})):add(List, erlang:get({local, ?MODULE, 'N65916', cachedIntegerCanBeNull}));
                false -> ok
            end,
            Loop();
        false -> ok end end)(),
        List.

