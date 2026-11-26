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
% package org.allbinary.game
% import org.allbinary.time.TimeDelayHelper

-module('Intermission').
-allbinary_package('org.allbinary.game').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements IntermissionInterface
-allbinary_implements(['IntermissionInterface']).

init_fields(This) ->
    allbinary_java:init_field(This, enabled, false),
    erlang:put({This, timeElapsedHelper}, 'TimeDelayHelper':new(0)),
    erlang:put({This, intermissionEnableListener}, 'NullIntermissionEnableListener':getInstance()),
    ok.


new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This),
        ok.

setListener(This, EnableListener) ->
        erlang:put({This, intermissionEnableListener}, EnableListener).

getTimeDelayHelper(This) ->
        erlang:get({This, timeElapsedHelper}).

setEnabled(This, Enabled) when is_boolean(Enabled) ->
        erlang:put({This, enabled}, Enabled),
        case (erlang:get({This, '$class'})):isEnabled(This) of
            true ->
            (fun(Target_N65955) -> (erlang:get({Target_N65955, '$class'})):setStartTimeTNT(Target_N65955) end)((erlang:get({This, '$class'})):getTimeDelayHelper(This));
            false -> ok
        end,
        (fun(Target_N65981) -> (erlang:get({Target_N65981, '$class'})):notifyIntermission(Target_N65981, Enabled) end)(erlang:get({This, intermissionEnableListener})).

isEnabled(This) ->
        erlang:get({This, enabled}).

