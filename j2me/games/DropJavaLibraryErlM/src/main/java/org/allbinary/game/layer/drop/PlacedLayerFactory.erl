% Generated Code Do Not Modify
% package org.allbinary.game.layer.drop
% import org.allbinary.layer.AllBinaryLayerFactoryInterface
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.allbinary.util.BasicArrayListUtil

-module('PlacedLayerFactory').
-allbinary_package('org.allbinary.game.layer.drop').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, instance}, 'PlacedLayerFactory':new()),
    ok.

init_fields(This) ->
    erlang:put({This, list}, 'BasicArrayListD':new()),
    erlang:put({This, basicArrayListUtil}, 'BasicArrayListUtil':getInstance()),
    ok.


new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This),
        ok.

clear(This) ->
        (fun(Target_N65809) -> (erlang:get({Target_N65809, '$class'})):clear(Target_N65809) end)(erlang:get({This, list})).

getInstance() ->
        erlang:get(allbinary_java:static_key('PlacedLayerFactory', instance)).

getSize(This) ->
        (fun(Target_N65911) -> (erlang:get({Target_N65911, '$class'})):size(Target_N65911) end)(erlang:get({This, list})).

getRandomInstance(This) ->
        (fun(Target_N66013) -> (erlang:get({Target_N66013, '$class'})):getRandom(Target_N66013, erlang:get({This, list})) end)(erlang:get({This, basicArrayListUtil})).

add(This, LayerInterfaceFactoryInterface) ->
        (fun(Target_N66089) -> (erlang:get({Target_N66089, '$class'})):add(Target_N66089, LayerInterfaceFactoryInterface) end)(erlang:get({This, list})).

