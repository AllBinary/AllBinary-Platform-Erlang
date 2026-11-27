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
% package org.allbinary.game.combat.destroy
% import org.allbinary.string.CommonStrings

-module('DestroyableBaseBehavior').
-allbinary_package('org.allbinary.game.combat.destroy').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements DestroyableInterface
-allbinary_implements(['DestroyableInterface']).

static_init() ->
    erlang:put({?MODULE, instance}, 'DestroyableBaseBehavior':new()),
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


getInstance() ->
        erlang:get(allbinary_java:static_key('DestroyableBaseBehavior', instance)).

getName(This) ->
        'Class':getName(erlang:get({This, '$class'})).

% throws Exception
isDestroyed(This) ->
        erlang:error({'Exception', erlang:get({'CommonStrings':getInstance(), 'NOT_IMPLEMENTED'})}).

setDestroyed(This, Destroyed) when is_boolean(Destroyed) ->
        ok.

