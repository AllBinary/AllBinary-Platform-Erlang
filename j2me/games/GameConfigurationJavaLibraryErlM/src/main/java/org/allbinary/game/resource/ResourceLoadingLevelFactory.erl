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
% package org.allbinary.game.resource

-module('ResourceLoadingLevelFactory').
-allbinary_package('org.allbinary.game.resource').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, instance}, 'ResourceLoadingLevelFactory':new()),
    ok.

init_fields(This) ->
    erlang:put({This, 'LOAD_EARLY'}, 'ResourceLoadingLevel':new("Load Early", 'Integer':'MAX_VALUE'())),
    erlang:put({This, 'LOAD_TOUCH'}, 'ResourceLoadingLevel':new("Load Touch", ('Integer':'MAX_VALUE'() - 1))),
    erlang:put({This, 'LOAD_GAME'}, 'ResourceLoadingLevel':new("Load Game", ('Integer':'MAX_VALUE'() - 2))),
    erlang:put({This, 'LEVEL'}, 'ResourceLoadingLevel':new("Level", ('Integer':'MAX_VALUE'() - 99))),
    erlang:put({This, 'MAX_LEVEL'}, 'ResourceLoadingLevel':new("Max Level", ('Integer':'MAX_VALUE'() - 100))),
    erlang:put({This, 'LOAD_ALL'}, 'ResourceLoadingLevel':new("Load All", (-1))),
    erlang:put({This, 'RESOURCE_LOADING_LEVEL_ARRAY'}, array:from_list([erlang:get({This, 'LOAD_ALL'}), erlang:get({This, 'MAX_LEVEL'}), erlang:get({This, 'LEVEL'}), erlang:get({This, 'LOAD_GAME'}), erlang:get({This, 'LOAD_TOUCH'}), erlang:get({This, 'LOAD_EARLY'})])),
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
        erlang:get(allbinary_java:static_key('ResourceLoadingLevelFactory', instance)).

getLevelString(This, Level) when is_integer(Level) ->
        try
        lists:foreach(fun(Index) ->
            case (Level =:= (fun(Target_N66274) -> (erlang:get({Target_N66274, '$class'})):getLevel(Target_N66274) end)(array:get(Index, erlang:get({This, 'RESOURCE_LOADING_LEVEL_ARRAY'})))) of
                true ->
                throw({'$return', (fun(Target_N66314) -> (erlang:get({Target_N66314, '$class'})):getName(Target_N66314) end)(array:get(Index, erlang:get({This, 'RESOURCE_LOADING_LEVEL_ARRAY'})))});
                false -> ok
            end
        end, lists:seq(0, array:size(erlang:get({This, 'RESOURCE_LOADING_LEVEL_ARRAY'})) - 1)),
        allbinary_java:to_string(Level)
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

