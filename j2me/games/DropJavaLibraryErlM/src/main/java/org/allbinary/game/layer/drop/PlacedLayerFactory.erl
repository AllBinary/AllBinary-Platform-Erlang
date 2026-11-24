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
    put({?MODULE, instance}, 'PlacedLayerFactory':new()),
    ok.

init_fields(This) ->
    put({This, list}, 'BasicArrayListD':new()),
    put({This, basicArrayListUtil}, 'BasicArrayListUtil':getInstance()),
    ok.


new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This),
        ok.

clear(This) ->
        (get({get({This, list}), '$class'})):clear(get({This, list})).

getInstance() ->
        get(allbinary_java:static_key('PlacedLayerFactory', instance)).

getSize(This) ->
        (get({get({This, list}), '$class'})):size(get({This, list})).

getRandomInstance(This) ->
        (get({get({This, basicArrayListUtil}), '$class'})):getRandom(get({This, basicArrayListUtil}), get({This, list})).

add(This, LayerInterfaceFactoryInterface) ->
        (get({get({This, list}), '$class'})):add(get({This, list}), LayerInterfaceFactoryInterface).

