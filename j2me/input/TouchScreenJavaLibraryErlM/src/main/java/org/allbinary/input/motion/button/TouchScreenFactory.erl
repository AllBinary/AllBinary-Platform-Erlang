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
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.string.CommonStrings

-module('TouchScreenFactory').
-allbinary_package('org.allbinary.input.motion.button').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, 'SINGLETON'}, 'TouchScreenFactory':new()),
    ok.

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    allbinary_java:init_field(This, touch, false),
    allbinary_java:init_field(This, multiTouch, false),
    allbinary_java:init_field(This, multiTouchDistinct, false),
    erlang:put({This, touchScreenType}, erlang:get({'TouchScreenTypesFactory':getInstance(), 'NOTOUCH'})),
    ok.


new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This),
        try
            (erlang:get({This, '$class'})):setTouch(This, true),
            (erlang:get({This, '$class'})):setMultiTouch(This, false)
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            CommonStrings = 'CommonStrings':getInstance(),
            (fun(Target_N66073) -> (erlang:get({Target_N66073, '$class'})):put(Target_N66073, erlang:get({CommonStrings, 'EXCEPTION'}), erlang:get(allbinary_java:static_key('TouchScreenFactory', 'SINGLETON')), erlang:get({CommonStrings, 'GET_INSTANCE'}), E) end)(erlang:get({This, logUtil}))
        end.

getInstance() ->
        erlang:get(allbinary_java:static_key('TouchScreenFactory', 'SINGLETON')).

setMultiTouch(This, MultiTouch) when is_boolean(MultiTouch) ->
        erlang:put({This, multiTouch}, MultiTouch).

isMultiTouch(This) ->
        erlang:get({This, multiTouch}).

setTouch(This, Touch) when is_boolean(Touch) ->
        erlang:put({This, touch}, Touch).

isTouch(This) ->
        erlang:get({This, touch}).

setMultiTouchDistinct(This, MultiTouchDistinct) when is_boolean(MultiTouchDistinct) ->
        erlang:put({This, multiTouchDistinct}, MultiTouchDistinct).

isMultiTouchDistinct(This) ->
        erlang:get({This, multiTouchDistinct}).

setTouchScreenType(This, TouchScreenType) ->
        erlang:put({This, touchScreenType}, TouchScreenType).

getTouchScreenType(This) ->
        erlang:get({This, touchScreenType}).

toString(This) ->
        StringBuffer = 'StringMaker':new(),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, "TouchScreen: "),
        (erlang:get({StringBuffer, '$class'})):appendboolean(StringBuffer, (erlang:get({This, '$class'})):isTouch(This)),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, " MultiTouch: "),
        (erlang:get({StringBuffer, '$class'})):appendboolean(StringBuffer, (erlang:get({This, '$class'})):isMultiTouch(This)),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, " Distinct MultiTouch: "),
        (erlang:get({StringBuffer, '$class'})):appendboolean(StringBuffer, (erlang:get({This, '$class'})):isMultiTouchDistinct(This)),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, " TouchScreenType: "),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (fun(Target_N66975) -> (erlang:get({Target_N66975, '$class'})):toString(Target_N66975, (erlang:get({This, '$class'})):getTouchScreenType(This)) end)('StringUtil':getInstance())),
        (erlang:get({StringBuffer, '$class'})):toString(StringBuffer).

