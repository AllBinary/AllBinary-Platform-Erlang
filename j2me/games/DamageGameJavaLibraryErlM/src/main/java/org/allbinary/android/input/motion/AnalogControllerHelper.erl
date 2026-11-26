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
% package org.allbinary.android.input.motion
% import org.allbinary.game.layer.special.CollidableDestroyableDamageableLayer
% import org.allbinary.time.TimeDelayHelper

-module('AnalogControllerHelper').
-allbinary_package('org.allbinary.android.input.motion').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

init_fields(This) ->
    allbinary_java:init_field(This, reduceTimeFactor, 0),
    erlang:put({This, 'SCALE_VALUE'}, erlang:get({'AnalogControllerConfigurationFactory':getInstance(), 'SCALE_VALUE'})),
    erlang:put({This, rightTimeElapsedHelper}, 'TimeDelayHelper':new(0)),
    erlang:put({This, leftTimeElapsedHelper}, 'TimeDelayHelper':new(0)),
    erlang:put({This, downTimeElapsedHelper}, 'TimeDelayHelper':new(0)),
    erlang:put({This, upTimeElapsedHelper}, 'TimeDelayHelper':new(0)),
    ok.


new(ReduceTimeFactor) when is_integer(ReduceTimeFactor) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, ReduceTimeFactor),
    This.

'$init'(This, ReduceTimeFactor) when is_integer(ReduceTimeFactor) ->
    init_fields(This),
        erlang:put({This, reduceTimeFactor}, ReduceTimeFactor).

% throws Exception
right(This, CollidableDestroyableDamageableLayer, XAnalogValue) when is_integer(XAnalogValue) ->
        erlang:put({erlang:get({This, rightTimeElapsedHelper}), delay}, ((((erlang:get({This, 'SCALE_VALUE'}) - XAnalogValue)) bsr erlang:get({This, reduceTimeFactor})))),
        case (fun(Target_N66097) -> (erlang:get({Target_N66097, '$class'})):isTimeTNT(Target_N66097) end)(erlang:get({This, rightTimeElapsedHelper})) of
            true ->
            (erlang:get({CollidableDestroyableDamageableLayer, '$class'})):right(CollidableDestroyableDamageableLayer);
            false -> ok
        end.

% throws Exception
left(This, CollidableDestroyableDamageableLayer, XAnalogValue) when is_integer(XAnalogValue) ->
        erlang:put({erlang:get({This, leftTimeElapsedHelper}), delay}, ((((erlang:get({This, 'SCALE_VALUE'}) + XAnalogValue)) bsr erlang:get({This, reduceTimeFactor})))),
        case (fun(Target_N66292) -> (erlang:get({Target_N66292, '$class'})):isTimeTNT(Target_N66292) end)(erlang:get({This, leftTimeElapsedHelper})) of
            true ->
            (erlang:get({CollidableDestroyableDamageableLayer, '$class'})):left(CollidableDestroyableDamageableLayer);
            false -> ok
        end.

% throws Exception
up(This, CollidableDestroyableDamageableLayer, XAnalogValue) when is_integer(XAnalogValue) ->
        erlang:put({erlang:get({This, upTimeElapsedHelper}), delay}, ((((erlang:get({This, 'SCALE_VALUE'}) - XAnalogValue)) bsr erlang:get({This, reduceTimeFactor})))),
        case (fun(Target_N66487) -> (erlang:get({Target_N66487, '$class'})):isTimeTNT(Target_N66487) end)(erlang:get({This, upTimeElapsedHelper})) of
            true ->
            (erlang:get({CollidableDestroyableDamageableLayer, '$class'})):up(CollidableDestroyableDamageableLayer);
            false -> ok
        end.

% throws Exception
down(This, CollidableDestroyableDamageableLayer, XAnalogValue) when is_integer(XAnalogValue) ->
        erlang:put({erlang:get({This, downTimeElapsedHelper}), delay}, ((((erlang:get({This, 'SCALE_VALUE'}) + XAnalogValue)) bsr erlang:get({This, reduceTimeFactor})))),
        case (fun(Target_N66682) -> (erlang:get({Target_N66682, '$class'})):isTimeTNT(Target_N66682) end)(erlang:get({This, downTimeElapsedHelper})) of
            true ->
            (erlang:get({CollidableDestroyableDamageableLayer, '$class'})):down(CollidableDestroyableDamageableLayer);
            false -> ok
        end.

