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
% package org.allbinary.game.identification
% import org.allbinary.logic.NullUtil

-module('BasicGroupFactory').
-allbinary_package('org.allbinary.game.identification').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, instance}, erlang:get({'NullUtil':getInstance(), 'NULL_OBJECT'})),
    ok.

init_fields(This) ->
    erlang:put({This, 'NAME'}, "GROUP_NAME"),
    erlang:put({This, 'NO_SUCH_GROUP'}, "No Such Group: "),
    erlang:put({This, 'GOOD'}, 'GameGroup':new("Good Guys", 0)),
    erlang:put({This, 'ENEMY'}, 'GameGroup':new("Bad Guys", 1)),
    erlang:put({This, 'ENEMY_ON_LEVEL'}, 'GameGroup':new("Bad Guys on Level", 2)),
    erlang:put({This, 'NONE'}, 'GameGroup':new("Not On A Team", 3)),
    erlang:put({This, 'GOOD_ARRAY'}, array:from_list([erlang:get({This, 'GOOD'})])),
    erlang:put({This, 'ENEMY_ARRAY'}, array:from_list([erlang:get({This, 'ENEMY'})])),
    erlang:put({This, 'ENEMY_ON_LEVEL_ARRAY'}, array:from_list([erlang:get({This, 'ENEMY'}), erlang:get({This, 'ENEMY_ON_LEVEL'})])),
    erlang:put({This, 'NONE_ARRAY'}, array:from_list([erlang:get({This, 'NONE'})])),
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
        case (erlang:get(allbinary_java:static_key('BasicGroupFactory', instance)) =:= erlang:get({'NullUtil':getInstance(), 'NULL_OBJECT'})) of
            true ->
            erlang:put(allbinary_java:static_key('BasicGroupFactory', instance), 'BasicGroupFactory':new());
            false -> ok
        end,
        erlang:get(allbinary_java:static_key('BasicGroupFactory', instance)).

