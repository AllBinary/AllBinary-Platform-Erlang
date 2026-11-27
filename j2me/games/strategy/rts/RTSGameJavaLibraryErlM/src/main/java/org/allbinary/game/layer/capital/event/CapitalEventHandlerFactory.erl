% 
% AllBinary Open License Version 1 
% Copyright (c) 2003 AllBinary 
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
% package org.allbinary.game.layer.capital.event
% import org.allbinary.game.identification.GameGroup

-module('CapitalEventHandlerFactory').
-allbinary_package('org.allbinary.game.layer.capital.event').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, capitalEventHandlerArray}, array:new(10, {default, undefined})),
        lists:foreach(fun(Index) ->
            erlang:put(allbinary_java:static_key('CapitalEventHandlerFactory', capitalEventHandlerArray), array:set(Index, 'CapitalEventHandler':new(), erlang:get(allbinary_java:static_key('CapitalEventHandlerFactory', capitalEventHandlerArray))))
        end, lists:seq((array:size(erlang:get(allbinary_java:static_key('CapitalEventHandlerFactory', capitalEventHandlerArray))) - 1), 0, -1)),
    ok.

init_fields(This) ->
    ok.

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This).


getInstance(GroupInterface) ->
        GroupId = trunc((erlang:get({GroupInterface, '$class'})):getGroupId(GroupInterface)),
        array:get(GroupId, erlang:get(allbinary_java:static_key('CapitalEventHandlerFactory', capitalEventHandlerArray))).

removeAll() ->
        lists:foreach(fun(Index) ->
            (fun(Target_N66018) -> (erlang:get({Target_N66018, '$class'})):removeAllListeners(Target_N66018) end)(array:get(Index, erlang:get(allbinary_java:static_key('CapitalEventHandlerFactory', capitalEventHandlerArray))))
        end, lists:seq((array:size(erlang:get(allbinary_java:static_key('CapitalEventHandlerFactory', capitalEventHandlerArray))) - 1), 0, -1)).

