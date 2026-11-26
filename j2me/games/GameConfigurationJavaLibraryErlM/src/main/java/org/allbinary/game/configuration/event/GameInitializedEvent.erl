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
% package org.allbinary.game.configuration.event
% import org.allbinary.game.resource.ResourceLoadingLevel
% import org.allbinary.game.resource.ResourceLoadingLevelFactory
% import org.allbinary.logic.util.event.AllBinaryEventObject

-module('GameInitializedEvent').
-allbinary_package('org.allbinary.game.configuration.event').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['AllBinaryEventObject']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('AllBinaryEventObject', Function, Arguments).

init_fields(This) ->
    erlang:put({This, resourceLoadingLevel}, erlang:get({'ResourceLoadingLevelFactory':getInstance(), 'LEVEL'})),
    allbinary_java:init_field(This, level, 0),
    ok.


new(AnyType) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, AnyType),
    This.

'$init'(This, AnyType) ->
        'AllBinaryEventObject':'$init'(This, AnyType),
        init_fields(This).

setLevel(This, Level) when is_integer(Level) ->
        erlang:put({This, level}, Level),
        erlang:put({This, resourceLoadingLevel}, erlang:get({'ResourceLoadingLevelFactory':getInstance(), 'LEVEL'}));
setLevel(This, Argument1) ->
    'AllBinaryEventObject':setLevel(This, Argument1).

getLevel(This) ->
        erlang:get({This, level}).

setResourceLoadingLevel(This, ResourceLoadingLevel) ->
        erlang:put({This, resourceLoadingLevel}, ResourceLoadingLevel),
        erlang:put({This, level}, (fun(Target_N66040) -> (erlang:get({Target_N66040, '$class'})):getLevel(Target_N66040) end)(erlang:get({This, resourceLoadingLevel}))).

getResourceLoadingLevel(This) ->
        erlang:get({This, resourceLoadingLevel}).

