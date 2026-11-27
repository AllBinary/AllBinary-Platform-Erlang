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
% import org.allbinary.graphics.PointFactory
% import org.allbinary.graphics.GameRectangle
% import org.allbinary.graphics.displayable.DisplayInfoSingleton

-module('CommonButtons').
-allbinary_package('org.allbinary.input.motion.button').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, instance}, 'CommonButtons':new()),
    ok.

init_fields(This) ->
    allbinary_java:init_field(This, 'STANDARD_BUTTON_SIZE', 0),
    allbinary_java:init_field(This, 'NORMAL_BUTTON', undefined),
    allbinary_java:init_field(This, 'LARGE_BUTTON', undefined),
    ok.


getInstance() ->
        erlang:get(allbinary_java:static_key('CommonButtons', instance)).

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This),
        DisplayInfo = 'DisplayInfoSingleton':getInstance(),
        erlang:put({local, ?MODULE, 'N65877', commonButtonSize}, 128),
        try (fun Loop() -> case (erlang:get({local, ?MODULE, 'N65877', commonButtonSize}) > 64) of true ->
            TotalColumns = allbinary_java:divide((erlang:get({DisplayInfo, '$class'})):getLastWidth(DisplayInfo), erlang:get({local, ?MODULE, 'N65877', commonButtonSize})),
            TotalRows = allbinary_java:divide((erlang:get({DisplayInfo, '$class'})):getLastHeight(DisplayInfo), erlang:get({local, ?MODULE, 'N65877', commonButtonSize})),
            erlang:put({local, ?MODULE, 'N65877', max}, TotalColumns),
            case (TotalRows > erlang:get({local, ?MODULE, 'N65877', max})) of
                true ->
                erlang:put({local, ?MODULE, 'N65877', max}, TotalRows);
                false -> ok
            end,
            case (erlang:get({local, ?MODULE, 'N65877', max}) > 9) of
                true ->
                throw('$break');
                false -> ok
            end,
            erlang:put({local, ?MODULE, 'N65877', commonButtonSize}, (erlang:get({local, ?MODULE, 'N65877', commonButtonSize}) bsr 1)),
            Loop();
        false -> ok end end)() catch throw:'$break' -> ok end,
        erlang:put({This, 'STANDARD_BUTTON_SIZE'}, erlang:get({local, ?MODULE, 'N65877', commonButtonSize})),
        erlang:put({This, 'NORMAL_BUTTON'}, 'GameRectangle':new(erlang:get({'PointFactory':getInstance(), 'ZERO_ZERO'}), erlang:get({This, 'STANDARD_BUTTON_SIZE'}), erlang:get({This, 'STANDARD_BUTTON_SIZE'}))),
        erlang:put({This, 'LARGE_BUTTON'}, 'GameRectangle':new(erlang:get({'PointFactory':getInstance(), 'ZERO_ZERO'}), (erlang:get({This, 'STANDARD_BUTTON_SIZE'}) bsl 1), (erlang:get({This, 'STANDARD_BUTTON_SIZE'}) bsl 1))).

