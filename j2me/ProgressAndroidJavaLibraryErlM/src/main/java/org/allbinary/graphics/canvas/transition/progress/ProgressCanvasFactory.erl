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
% package org.allbinary.graphics.canvas.transition.progress
% import org.allbinary.graphics.color.BasicColorFactory
% import org.allbinary.graphics.paint.NullPaintable
% import org.allbinary.graphics.paint.PaintableInterface
% import org.allbinary.logic.NullUtil
% import org.allbinary.logic.string.StringUtil

-module('ProgressCanvasFactory').
-allbinary_package('org.allbinary.graphics.canvas.transition.progress').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, 'PROGRESS_FORM_SCREEN'}, erlang:get({'NullUtil':getInstance(), 'NULL_OBJECT'})),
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
        case (erlang:get(allbinary_java:static_key('ProgressCanvasFactory', 'PROGRESS_FORM_SCREEN')) =:= erlang:get({'NullUtil':getInstance(), 'NULL_OBJECT'})) of
            true ->
            erlang:put(allbinary_java:static_key('ProgressCanvasFactory', 'PROGRESS_FORM_SCREEN'), 'AndroidBasicTitleProgressBar':new(erlang:get({'StringUtil':getInstance(), 'EMPTY_STRING'}), erlang:get({'BasicColorFactory':getInstance(), 'BLACK'}), erlang:get({'BasicColorFactory':getInstance(), 'WHITE'})));
            false -> ok
        end,
        erlang:get(allbinary_java:static_key('ProgressCanvasFactory', 'PROGRESS_FORM_SCREEN')).

getLazyInstance() ->
        'NullPaintable':getInstance().

