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
% package org.allbinary.animation
% import org.allbinary.graphics.color.BasicColor
% import org.allbinary.time.GameTickTimeDelayHelperFactory
% import org.allbinary.time.TimeDelayHelper

-module('TimedVectorAnimation').
-allbinary_package('org.allbinary.animation').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['VectorAnimation']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('VectorAnimation', Function, Arguments).

init_fields(This) ->
    erlang:put({This, timeElapsedHelper}, 'TimeDelayHelper':new(200)),
    ok.


new(CurrentPoints, BasicColor, AnimationBehavior) when (is_tuple(CurrentPoints) orelse CurrentPoints =:= undefined) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, CurrentPoints, BasicColor, AnimationBehavior),
    This.

'$init'(This, CurrentPoints, BasicColor, AnimationBehavior) when (is_tuple(CurrentPoints) orelse CurrentPoints =:= undefined) ->
        'VectorAnimation':'$init'(This, CurrentPoints, BasicColor, AnimationBehavior),
        init_fields(This).

nextFrame(This) ->
        case (fun(Target_N65873) -> (erlang:get({Target_N65873, '$class'})):isTime(Target_N65873, erlang:get({'GameTickTimeDelayHelperFactory':getInstance(), startTime})) end)(erlang:get({This, timeElapsedHelper})) of
            true ->
            'VectorAnimation':nextFrame(This);
            false -> ok
        end.

