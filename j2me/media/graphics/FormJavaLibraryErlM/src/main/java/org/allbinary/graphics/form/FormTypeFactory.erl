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
% package org.allbinary.graphics.form
% import org.allbinary.graphics.displayable.DisplayInfoSingleton
% import org.allbinary.logic.string.StringUtil

-module('FormTypeFactory').
-allbinary_package('org.allbinary.graphics.form').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, instance}, 'FormTypeFactory':new()),
    ok.

init_fields(This) ->
    erlang:put({This, 'UNK'}, "Unknown FormType"),
    erlang:put({This, 'NULL_FORM_TYPE'}, 'FormType':new(erlang:get({'StringUtil':getInstance(), 'NULL_STRING'}))),
    erlang:put({This, 'TEMP_HORIZONTAL_FORM'}, 'FormType':new("TempHorizontal")),
    erlang:put({This, 'HORIZONTAL_FORM'}, 'FormType':new("Horizontal")),
    erlang:put({This, 'VERTICAL_CENTER_FORM'}, 'FormType':new("Vertical")),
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
        erlang:get(allbinary_java:static_key('FormTypeFactory', instance)).

getFormType(This) ->
        DisplayInfo = 'DisplayInfoSingleton':getInstance(),
        erlang:put({local, ?MODULE, 'N66017', formType}, undefined),
        case (erlang:get({DisplayInfo, '$class'})):isPortrait(DisplayInfo) of
            true ->
            erlang:put({local, ?MODULE, 'N66017', formType}, erlang:get({This, 'VERTICAL_CENTER_FORM'}));
            false ->
            erlang:put({local, ?MODULE, 'N66017', formType}, erlang:get({This, 'HORIZONTAL_FORM'}))
        end,
        erlang:get({local, ?MODULE, 'N66017', formType}).

