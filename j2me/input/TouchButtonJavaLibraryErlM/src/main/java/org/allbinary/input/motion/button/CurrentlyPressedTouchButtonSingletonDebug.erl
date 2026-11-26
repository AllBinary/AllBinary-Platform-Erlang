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
% package org.allbinary.input.motion.button
% import org.allbinary.graphics.GPoint
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.string.CommonSeps

-module('CurrentlyPressedTouchButtonSingletonDebug').
-allbinary_package('org.allbinary.input.motion.button').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['CurrentlyPressedTouchButtonSingleton']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('CurrentlyPressedTouchButtonSingleton', Function, Arguments).

static_init() ->
    erlang:put({?MODULE, instanceC}, 'CurrentlyPressedTouchButtonSingletonDebug':new()),
    ok.

init_fields(This) ->
    erlang:put({This, string}, erlang:get({'StringUtil':getInstance(), 'EMPTY_STRING'})),
    erlang:put({This, listString}, erlang:get({'StringUtil':getInstance(), 'EMPTY_STRING'})),
    erlang:put({This, appendText}, erlang:get({'StringUtil':getInstance(), 'EMPTY_STRING'})),
    erlang:put({This, 'PRESSED_AND_FIRED'}, "pressed & fired"),
    erlang:put({This, 'PRESSED_AND_NOT_FIRED'}, "pressed in button but not fired"),
    erlang:put({This, 'ASSOCIATED_RELEASED_AND_FIRED'}, "assoc. rel & fired"),
    erlang:put({This, 'RELEASED_AND_FIRED'}, "rel & fired 1"),
    erlang:put({This, 'RELEASED_AND_FIRED_2'}, "rel & fired 2"),
    erlang:put({This, 'RELEASED_AND_NOT_FIRED'}, "rel & not fired"),
    ok.

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    'CurrentlyPressedTouchButtonSingleton':'$init'(This),
    init_fields(This).


getInstance() ->
        erlang:get(allbinary_java:static_key('CurrentlyPressedTouchButtonSingletonDebug', instanceC)).

appendTouchButtonInput(This, Append, TouchButtonInput) when (is_list(Append) orelse Append =:= undefined) ->
        StringBuffer = 'StringMaker':new(),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (erlang:get({TouchButtonInput, '$class'})):toString(TouchButtonInput)),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({'CommonSeps':getInstance(), 'SPACE'})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, Append),
        erlang:put({This, appendText}, (erlang:get({StringBuffer, '$class'})):toString(StringBuffer)),
        erlang:put({This, string}, (fun(Target_N66421) -> (erlang:get({Target_N66421, '$class'})):toString(Target_N66421) end)((fun(Target_N66428) -> (erlang:get({Target_N66428, '$class'})):append(Target_N66428, erlang:get({This, appendText})) end)((fun(Target_N66435) -> (erlang:get({Target_N66435, '$class'})):append(Target_N66435, erlang:get({This, listString})) end)('StringMaker':new()))));
appendTouchButtonInput(This, Argument1, Argument2) ->
    'CurrentlyPressedTouchButtonSingleton':appendTouchButtonInput(This, Argument1, Argument2).

append(This, Append) when (is_list(Append) orelse Append =:= undefined) ->
        erlang:put({This, appendText}, (fun(Target_N66567) -> (erlang:get({Target_N66567, '$class'})):toString(Target_N66567) end)((fun(Target_N66574) -> (erlang:get({Target_N66574, '$class'})):append(Target_N66574, Append) end)((fun(Target_N66581) -> (erlang:get({Target_N66581, '$class'})):append(Target_N66581, erlang:get({This, appendText})) end)('StringMaker':new())))),
        erlang:put({This, string}, (fun(Target_N66648) -> (erlang:get({Target_N66648, '$class'})):toString(Target_N66648) end)((fun(Target_N66655) -> (erlang:get({Target_N66655, '$class'})):append(Target_N66655, erlang:get({This, appendText})) end)((fun(Target_N66662) -> (erlang:get({Target_N66662, '$class'})):append(Target_N66662, erlang:get({This, listString})) end)('StringMaker':new()))));
append(This, Argument1) ->
    'CurrentlyPressedTouchButtonSingleton':append(This, Argument1).

clearLog(This, X, Y) when is_integer(X), is_integer(Y) ->
        erlang:put({This, appendText}, (fun(Target_N66777) -> (erlang:get({Target_N66777, '$class'})):toString(Target_N66777) end)((fun(Target_N66784) -> (erlang:get({Target_N66784, '$class'})):append(Target_N66784, erlang:get({'CommonSeps':getInstance(), 'SPACE'})) end)((fun(Target_N66791) -> (erlang:get({Target_N66791, '$class'})):append(Target_N66791, 'GPoint':toStringStatic(X, Y, 0)) end)('StringMaker':new())))),
        erlang:put({This, string}, (fun(Target_N66902) -> (erlang:get({Target_N66902, '$class'})):toString(Target_N66902) end)((fun(Target_N66909) -> (erlang:get({Target_N66909, '$class'})):append(Target_N66909, erlang:get({This, appendText})) end)((fun(Target_N66916) -> (erlang:get({Target_N66916, '$class'})):append(Target_N66916, erlang:get({This, listString})) end)('StringMaker':new()))));
clearLog(This, Argument1, Argument2) ->
    'CurrentlyPressedTouchButtonSingleton':clearLog(This, Argument1, Argument2).

releaseAndNotFired(This) ->
        (erlang:get({This, '$class'})):append(This, erlang:get({This, 'RELEASED_AND_NOT_FIRED'})).

releaseAndFired(This, TouchButtonInput) ->
        (erlang:get({This, '$class'})):appendTouchButtonInput(This, erlang:get({This, 'RELEASED_AND_FIRED'}), TouchButtonInput).

releaseAndFired2(This, TouchButtonInput) ->
        (erlang:get({This, '$class'})):appendTouchButtonInput(This, erlang:get({This, 'RELEASED_AND_FIRED_2'}), TouchButtonInput).

releaseAndFiredAssociated(This, TouchButtonInput) ->
        (erlang:get({This, '$class'})):appendTouchButtonInput(This, erlang:get({This, 'ASSOCIATED_RELEASED_AND_FIRED'}), TouchButtonInput).

pressedAndFired(This, TouchButtonInput) ->
        (erlang:get({This, '$class'})):appendTouchButtonInput(This, erlang:get({This, 'PRESSED_AND_FIRED'}), TouchButtonInput).

pressedAndNotFired(This, TouchButtonInput) ->
        (erlang:get({This, '$class'})):appendTouchButtonInput(This, erlang:get({This, 'PRESSED_AND_NOT_FIRED'}), TouchButtonInput).

removeAt(This, Index) when is_integer(Index) ->
        TouchButtonInput = 'CurrentlyPressedTouchButtonSingleton':removeAt(This, Index),
        erlang:put({This, listString}, (fun(Target_N67553) -> (erlang:get({Target_N67553, '$class'})):toString(Target_N67553) end)(erlang:get({This, list}))),
        erlang:put({This, string}, (fun(Target_N67592) -> (erlang:get({Target_N67592, '$class'})):toString(Target_N67592) end)((fun(Target_N67599) -> (erlang:get({Target_N67599, '$class'})):append(Target_N67599, erlang:get({This, appendText})) end)((fun(Target_N67606) -> (erlang:get({Target_N67606, '$class'})):append(Target_N67606, erlang:get({This, listString})) end)('StringMaker':new())))),
        TouchButtonInput;
removeAt(This, Argument1) ->
    'CurrentlyPressedTouchButtonSingleton':removeAt(This, Argument1).

remove(This, TouchButtonInput) ->
        IsRemoved = 'CurrentlyPressedTouchButtonSingleton':remove(This, TouchButtonInput),
        erlang:put({This, listString}, (fun(Target_N67790) -> (erlang:get({Target_N67790, '$class'})):toString(Target_N67790) end)(erlang:get({This, list}))),
        erlang:put({This, string}, (fun(Target_N67829) -> (erlang:get({Target_N67829, '$class'})):toString(Target_N67829) end)((fun(Target_N67836) -> (erlang:get({Target_N67836, '$class'})):append(Target_N67836, erlang:get({This, appendText})) end)((fun(Target_N67843) -> (erlang:get({Target_N67843, '$class'})):append(Target_N67843, erlang:get({This, listString})) end)('StringMaker':new())))),
        IsRemoved.

add(This, TouchButtonInput) ->
        'CurrentlyPressedTouchButtonSingleton':add(This, TouchButtonInput),
        erlang:put({This, listString}, (fun(Target_N68008) -> (erlang:get({Target_N68008, '$class'})):toString(Target_N68008) end)(erlang:get({This, list}))),
        erlang:put({This, string}, (fun(Target_N68047) -> (erlang:get({Target_N68047, '$class'})):toString(Target_N68047) end)((fun(Target_N68054) -> (erlang:get({Target_N68054, '$class'})):append(Target_N68054, erlang:get({This, appendText})) end)((fun(Target_N68061) -> (erlang:get({Target_N68061, '$class'})):append(Target_N68061, erlang:get({This, listString})) end)('StringMaker':new())))).

toString(This) ->
        erlang:get({This, string}).

