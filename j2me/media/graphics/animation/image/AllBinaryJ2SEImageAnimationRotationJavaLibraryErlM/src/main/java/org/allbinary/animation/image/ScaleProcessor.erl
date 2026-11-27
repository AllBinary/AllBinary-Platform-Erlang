% 
% AllBinary Open License Version 1 
% Copyright (c) 2022 AllBinary 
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
% package org.allbinary.animation.image
% import javax.microedition.lcdui.MidpImage
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.media.image.ImageScaleUtil
% import org.allbinary.string.CommonStrings

-module('ScaleProcessor').
-allbinary_package('org.allbinary.animation.image').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['ScaleBaseProcessor']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('ScaleBaseProcessor', Function, Arguments).

static_init() ->
    erlang:put({?MODULE, instanceC}, 'ScaleProcessor':new()),
    ok.

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    erlang:put({This, commonStrings}, 'CommonStrings':getInstance()),
    erlang:put({This, imageScaleUtil}, 'ImageScaleUtil':getInstance()),
    ok.

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    'ScaleBaseProcessor':'$init'(This),
    init_fields(This).


getInstance() ->
        erlang:get(allbinary_java:static_key('ScaleProcessor', instanceC)).

update(This, OriginalImage, OriginalImageArray, XimageToShowArray, Unused, ScaleX, ScaleY, MaxScaleX, MaxScaleY) when (is_tuple(OriginalImageArray) orelse OriginalImageArray =:= undefined), (is_tuple(XimageToShowArray) orelse XimageToShowArray =:= undefined), is_integer(Unused), is_number(ScaleX), is_number(ScaleY), is_number(MaxScaleX), is_number(MaxScaleY) ->
        try
            (fun(Target_N65991) -> (erlang:get({Target_N65991, '$class'})):scale2(Target_N65991, OriginalImage, OriginalImageArray, XimageToShowArray, Unused, ScaleX, ScaleY, MaxScaleX, MaxScaleY) end)(erlang:get({This, imageScaleUtil}))
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            (fun(Target_N66093) -> (erlang:get({Target_N66093, '$class'})):put(Target_N66093, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, erlang:get({erlang:get({This, commonStrings}), 'UPDATE'}), E) end)(erlang:get({This, logUtil}))
        end;
update(This, Argument1, Argument2, Argument3, Argument4, Argument5, Argument6, Argument7, Argument8) ->
    'ScaleBaseProcessor':update(This, Argument1, Argument2, Argument3, Argument4, Argument5, Argument6, Argument7, Argument8).

