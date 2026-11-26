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
% package org.allbinary.layer
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.string.CommonStrings
% import org.allbinary.util.ABHashtable
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.allbinary.util.BasicArrayListUtil

-module('LayerInterfaceFactory').
-allbinary_package('org.allbinary.layer').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, 'SINGLETON'}, 'LayerInterfaceFactory':new()),
    ok.

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    erlang:put({This, list}, (fun(Target_N65913) -> (erlang:get({Target_N65913, '$class'})):getImmutableInstance(Target_N65913) end)('BasicArrayListUtil':getInstance())),
    erlang:put({This, 'HASHTABLE_LABEL'}, "Hashtable: "),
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
        erlang:get(allbinary_java:static_key('LayerInterfaceFactory', 'SINGLETON')).

init(This) ->
        erlang:put({This, list}, 'BasicArrayListD':new()).

% throws Exception
getNexInstance(This, Hashtable, X, Y, Z) when is_integer(X), is_integer(Y), is_integer(Z) ->
        CommonStrings = 'CommonStrings':getInstance(),
        (fun(Target_N66162) -> (erlang:get({Target_N66162, '$class'})):putF(Target_N66162, (fun(Target_N66182) -> (erlang:get({Target_N66182, '$class'})):toString(Target_N66182) end)((fun(Target_N66189) -> (erlang:get({Target_N66189, '$class'})):append(Target_N66189, (fun(Target_N66232) -> (erlang:get({Target_N66232, '$class'})):toString(Target_N66232, Hashtable) end)('StringUtil':getInstance())) end)((fun(Target_N66196) -> (erlang:get({Target_N66196, '$class'})):append(Target_N66196, erlang:get({This, 'HASHTABLE_LABEL'})) end)('StringMaker':new()))), This, erlang:get({CommonStrings, 'GET_INSTANCE'})) end)(erlang:get({This, logUtil})),
        TypeInteger = (erlang:get({Hashtable, '$class'})):get(Hashtable, erlang:get(allbinary_java:static_key('Layer', 'ID'))),
        LayerInterfaceFactoryInterface = array:get(((erlang:get({TypeInteger, '$class'})):intValue(TypeInteger) - 1), erlang:get({erlang:get({This, list}), objectArray})),
        (erlang:get({LayerInterfaceFactoryInterface, '$class'})):getNextInstance(LayerInterfaceFactoryInterface, Hashtable, X, Y, Z).

add(This, LayerInterfaceFactoryInterface) ->
        (fun(Target_N66685) -> (erlang:get({Target_N66685, '$class'})):add(Target_N66685, LayerInterfaceFactoryInterface) end)(erlang:get({This, list})).

