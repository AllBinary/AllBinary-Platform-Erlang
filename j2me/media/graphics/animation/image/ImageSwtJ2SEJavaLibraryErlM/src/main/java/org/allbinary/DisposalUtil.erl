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
% package org.allbinary
% import javax.microedition.lcdui.MidpImage
% import org.allbinary.string.CommonStrings
% import org.eclipse.swt.graphics.Resource
% import org.microemu.device.swt.SwtMutableImage

-module('DisposalUtil').
-allbinary_package('org.allbinary').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, instance}, 'DisposalUtil':new()),
    ok.

init_fields(This) ->
    erlang:put({This, commonStrings}, 'CommonStrings':getInstance()),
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
        erlang:get(allbinary_java:static_key('DisposalUtil', instance)).

disposeImage(This, Image) ->
        try
        case (Image =:= undefined) of
            true ->
            throw({'$return', ok});
            false -> ok
        end,
        case (erlang:get({Image, '$class'})):isMutable(Image) of
            true ->
            MutableImage = Image,
            (erlang:get({This, '$class'})):disposeResource(This, (erlang:get({MutableImage, '$class'})):getImage(MutableImage));
            false ->
            ok
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

disposeResource(This, Resource) ->
        case (not (erlang:get({Resource, '$class'})):isDisposed(Resource)) of
            true ->
            io:format("~ts~n", [allbinary_java:to_string(erlang:get({erlang:get({This, commonStrings}), 'CLOSE'}))]),
            (erlang:get({Resource, '$class'})):dispose(Resource);
            false -> ok
        end.

