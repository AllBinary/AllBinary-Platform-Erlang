% 
% AllBinary Open License Version 1 
% Copyright (c) 2025 AllBinary 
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
% import java.io.InputStream
% import javax.microedition.lcdui.MidpImage
% import org.allbinary.MIDPUtil

-module('ImageFactory').
-allbinary_package('org.allbinary.image').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, instance}, 'ImageFactory':new()),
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
        erlang:get(allbinary_java:static_key('ImageFactory', instance)).

% throws Exception
createImageUrl(This, Url) when (is_list(Url) orelse Url =:= undefined) ->
        'MidpImage':createImage(Url).

% throws Exception
createImage(This, Caller, Width, Height) when (is_list(Caller) orelse Caller =:= undefined), is_integer(Width), is_integer(Height) ->
        (fun(Target_N65868) -> (erlang:get({Target_N65868, '$class'})):createImageWH(Target_N65868, Width, Height) end)('MIDPUtil':getInstance()).

% throws Exception
createImageFromInputStream(This, Key, InputStream) ->
        Image = (fun(Target_N66039) -> (erlang:get({Target_N66039, '$class'})):createImageFromInputStream(Target_N66039, InputStream) end)('MIDPUtil':getInstance()),
        Image.

% throws Exception
createImageFromInputStream(This, InputStream) ->
        (fun(Target_N66203) -> (erlang:get({Target_N66203, '$class'})):createImageFromInputStream(Target_N66203, InputStream) end)('MIDPUtil':getInstance()).

