% Generated Code Do Not Modify
% package org.allbinary.graphics.form.item
% import org.allbinary.graphics.color.BasicColor
% import org.allbinary.graphics.color.BasicColorFactory

-module('ABStringComponent').
-allbinary_package('org.allbinary.graphics.form.item').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, 'NULL_STRING_COMPONENT'}, 'ABStringComponent':new(erlang:get({'BasicColorFactory':getInstance(), 'BLACK'}), erlang:get({'BasicColorFactory':getInstance(), 'WHITE'}))),
    ok.

init_fields(This) ->
    ok.


getBackgroundBasicColor(This) ->
        erlang:get({'BasicColorFactory':getInstance(), 'WHITE'}).

new(BackgroundBasicColor, ForegroundBasicColor) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, BackgroundBasicColor, ForegroundBasicColor),
    This.

'$init'(This, BackgroundBasicColor, ForegroundBasicColor) ->
    init_fields(This),
        ok.

getForegroundBasicColor(This) ->
        erlang:get({'BasicColorFactory':getInstance(), 'WHITE'}).

setForegroundBasicColor(This, ForegroundBasicColor) ->
        ok.

