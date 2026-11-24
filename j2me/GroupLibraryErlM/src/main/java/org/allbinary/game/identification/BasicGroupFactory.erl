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
    put({?MODULE, instance}, get({'NullUtil':getInstance(), 'NULL_OBJECT'})),
    ok.

init_fields(This) ->
    put({This, 'NAME'}, "GROUP_NAME"),
    put({This, 'NO_SUCH_GROUP'}, "No Such Group: "),
    put({This, 'GOOD'}, 'JGroup':new("Good Guys", 0)),
    put({This, 'ENEMY'}, 'JGroup':new("Bad Guys", 1)),
    put({This, 'ENEMY_ON_LEVEL'}, 'JGroup':new("Bad Guys on Level", 2)),
    put({This, 'NONE'}, 'JGroup':new("Not On A Team", 3)),
    put({This, 'GOOD_ARRAY'}, array:from_list([get({This, 'GOOD'})])),
    put({This, 'ENEMY_ARRAY'}, array:from_list([get({This, 'ENEMY'})])),
    put({This, 'ENEMY_ON_LEVEL_ARRAY'}, array:from_list([get({This, 'ENEMY'}), get({This, 'ENEMY_ON_LEVEL'})])),
    put({This, 'NONE_ARRAY'}, array:from_list([get({This, 'NONE'})])),
    ok.

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This).


getInstance() ->
        case (get(allbinary_java:static_key('BasicGroupFactory', instance)) =:= get({'NullUtil':getInstance(), 'NULL_OBJECT'})) of
            true ->
            put(allbinary_java:static_key('BasicGroupFactory', instance), 'BasicGroupFactory':new());
            false -> ok
        end,
        get(allbinary_java:static_key('BasicGroupFactory', instance)).

