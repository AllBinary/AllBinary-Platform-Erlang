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
% package org.allbinary.image
% import javax.microedition.lcdui.MidpImage
% import org.allbinary.animation.IndexedAnimation

-module('IndexedAnimationToImageArrayUtil').
-allbinary_package('org.allbinary.image').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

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


% throws Exception
getInstance(Width, Height, SequentialAnimationInterface) when is_integer(Width), is_integer(Height) ->
        Size = (erlang:get({SequentialAnimationInterface, '$class'})):getAnimationSize(SequentialAnimationInterface),
        erlang:put({local, ?MODULE, 'N65629', imageArray}, array:new(Size, {default, undefined})),
        lists:foreach(fun(Index) ->
            (erlang:get({SequentialAnimationInterface, '$class'})):setFrame(SequentialAnimationInterface, Index),
            erlang:put({local, ?MODULE, 'N65629', imageArray}, array:set(Index, (fun(Target_N65803) -> (erlang:get({Target_N65803, '$class'})):getInstanceWH(Target_N65803, Width, Height, SequentialAnimationInterface) end)('AnimationFrameToImageUtil':getInstance()), erlang:get({local, ?MODULE, 'N65629', imageArray})))
        end, lists:seq(0, Size - 1)),
        erlang:get({local, ?MODULE, 'N65629', imageArray}).

