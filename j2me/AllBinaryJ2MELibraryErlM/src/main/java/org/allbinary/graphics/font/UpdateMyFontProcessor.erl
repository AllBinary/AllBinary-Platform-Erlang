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
% package org.allbinary.graphics.font
% import javax.microedition.lcdui.Graphics

-module('UpdateMyFontProcessor').
-allbinary_package('org.allbinary.graphics.font').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['MyFontProcessor']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('MyFontProcessor', Function, Arguments).

init_fields(This) ->
    allbinary_java:init_field(This, updateMeasurementProcessor, undefined),
    ok.


new(KeyValueDrawCharArray) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, KeyValueDrawCharArray),
    This.

'$init'(This, KeyValueDrawCharArray) ->
    'MyFontProcessor':'$init'(This),
    init_fields(This),
        erlang:put({This, updateMeasurementProcessor}, KeyValueDrawCharArray).

process(This, Graphics) ->
        (fun(Target_N65745) -> (erlang:get({Target_N65745, '$class'})):updateMeasurement(Target_N65745, Graphics) end)(erlang:get({This, updateMeasurementProcessor})).

