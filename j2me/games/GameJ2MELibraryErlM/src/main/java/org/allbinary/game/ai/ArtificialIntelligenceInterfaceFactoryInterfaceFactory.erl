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
% package org.allbinary.game.ai
% import org.allbinary.util.ABHashtable
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.allbinary.util.BasicArrayListUtil

-module('ArtificialIntelligenceInterfaceFactoryInterfaceFactory').
-allbinary_package('org.allbinary.game.ai').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, 'SINGLETON'}, 'ArtificialIntelligenceInterfaceFactoryInterfaceFactory':new()),
    ok.

init_fields(This) ->
    erlang:put({This, list}, (fun(Target_N65744) -> (erlang:get({Target_N65744, '$class'})):getImmutableInstance(Target_N65744) end)('BasicArrayListUtil':getInstance())),
    ok.

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This).


clear(This) ->
        erlang:put({This, list}, 'BasicArrayListD':new()).

getInstance() ->
        erlang:get(allbinary_java:static_key('ArtificialIntelligenceInterfaceFactoryInterfaceFactory', 'SINGLETON')).

getInstanceFromCollection(This, Hashtable) ->
        TypeInteger = (erlang:get({Hashtable, '$class'})):get(Hashtable, erlang:get(allbinary_java:static_key('BasicAI', 'ID'))),
        Type = (erlang:get({TypeInteger, '$class'})):intValue(TypeInteger),
        ArtificialIntelligenceInterfaceFactoryInterface = array:get((Type - 1), erlang:get({erlang:get({This, list}), objectArray})),
        ArtificialIntelligenceInterfaceFactoryInterface.

add(This, ArtificialIntelligenceInterfaceFactoryInterface) ->
        (fun(Target_N66211) -> (erlang:get({Target_N66211, '$class'})):add(Target_N66211, ArtificialIntelligenceInterfaceFactoryInterface) end)(erlang:get({This, list})).

