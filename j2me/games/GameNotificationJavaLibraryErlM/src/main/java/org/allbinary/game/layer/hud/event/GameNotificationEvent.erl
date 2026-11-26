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
% package org.allbinary.game.layer.hud.event
% import org.allbinary.graphics.color.BasicColor
% import org.allbinary.graphics.color.BasicColorFactory
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.logic.util.event.AllBinaryEventObject

-module('GameNotificationEvent').
-allbinary_package('org.allbinary.game.layer.hud.event').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['AllBinaryEventObject']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('AllBinaryEventObject', Function, Arguments).

init_fields(This) ->
    erlang:put({This, string}, erlang:get({'StringUtil':getInstance(), 'EMPTY_STRING'})),
    allbinary_java:init_field(This, seconds, undefined),
    erlang:put({This, basicColor}, erlang:get({'BasicColorFactory':getInstance(), 'BLACK'})),
    allbinary_java:init_field(This, removeable, undefined),
    ok.


new(AnyType, String, Seconds, BasicColor, Permanent) when (is_list(String) orelse String =:= undefined) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, AnyType, String, Seconds, BasicColor, Permanent),
    This.

'$init'(This, AnyType, String, Seconds, BasicColor, Permanent) when (is_list(String) orelse String =:= undefined) ->
        'AllBinaryEventObject':'$init'(This, AnyType),
        init_fields(This),
        (erlang:get({This, '$class'})):setString(This, String),
        erlang:put({This, seconds}, Seconds),
        (erlang:get({This, '$class'})):setBasicColorP(This, BasicColor),
        erlang:put({This, removeable}, Permanent).

getString(This) ->
        erlang:get({This, string}).

getSeconds(This) ->
        erlang:get({This, seconds}).

getBasicColorP(This) ->
        erlang:get({This, basicColor}).

getPermanent(This) ->
        erlang:get({This, removeable}).

setString(This, String) when (is_list(String) orelse String =:= undefined) ->
        erlang:put({This, string}, String);
setString(This, Argument1) ->
    'AllBinaryEventObject':setString(This, Argument1).

setBasicColorP(This, BasicColor) ->
        erlang:put({This, basicColor}, BasicColor).

