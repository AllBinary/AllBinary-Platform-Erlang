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
% package org.allbinary.game.terrain
% import org.allbinary.logic.NullUtil
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.logic.util.event.AllBinaryEventObject

-module('TerrainEvent').
-allbinary_package('org.allbinary.game.terrain').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['AllBinaryEventObject']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('AllBinaryEventObject', Function, Arguments).

init_fields(This) ->
    erlang:put({This, basicTerrainInfo}, erlang:get(allbinary_java:static_key('BasicTerrainInfo', 'NULL_BASIC_TERRAIN_INFO'))),
    ok.


new(BasicTerrainInfo) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, BasicTerrainInfo),
    This.

'$init'(This, BasicTerrainInfo) ->
        'AllBinaryEventObject':'$init'(This, BasicTerrainInfo),
        init_fields(This),
        (erlang:get({This, '$class'})):setBasicTerrainInfo(This, erlang:get({This, basicTerrainInfo})).

toString(This) ->
        StringBuffer = 'StringMaker':new(),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, "TerrainEvent: \n"),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, "LayerInterface: "),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (fun(Target_N65952) -> (erlang:get({Target_N65952, '$class'})):toString(Target_N65952) end)(erlang:get({This, basicTerrainInfo}))),
        (erlang:get({StringBuffer, '$class'})):toString(StringBuffer).

getBasicTerrainInfo(This) ->
        erlang:get({This, basicTerrainInfo}).

setBasicTerrainInfo(This, BasicTerrainInfo) ->
        erlang:put({This, basicTerrainInfo}, BasicTerrainInfo).

setBasicTerrainInfoForCircularStaticPool(This, BasicTerrainInfo) ->
        erlang:put({This, basicTerrainInfo}, BasicTerrainInfo).

