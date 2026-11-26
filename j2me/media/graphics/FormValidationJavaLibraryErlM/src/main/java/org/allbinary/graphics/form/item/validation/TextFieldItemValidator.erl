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
% package org.allbinary.graphics.form.item.validation
% import org.allbinary.graphics.form.item.ABTextFieldItem
% import org.allbinary.logic.control.validate.ValidatorBase
% import org.allbinary.logic.java.bool.BooleanFactory
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD

-module('TextFieldItemValidator').
-allbinary_package('org.allbinary.graphics.form.item.validation').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['ValidatorBase']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('ValidatorBase', Function, Arguments).

init_fields(This) ->
    allbinary_java:init_field(This, textFieldItem, undefined),
    allbinary_java:init_field(This, min, 0),
    allbinary_java:init_field(This, max, 0),
    allbinary_java:init_field(This, allowOnEmpty, false),
    ok.


new(TextFieldItem, Min, Max, AllowOnEmpty) when is_integer(Min), is_integer(Max), is_boolean(AllowOnEmpty) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, TextFieldItem, Min, Max, AllowOnEmpty),
    This.

'$init'(This, TextFieldItem, Min, Max, AllowOnEmpty) when is_integer(Min), is_integer(Max), is_boolean(AllowOnEmpty) ->
    'ValidatorBase':'$init'(This),
    init_fields(This),
        erlang:put({This, textFieldItem}, TextFieldItem),
        erlang:put({This, min}, Min),
        erlang:put({This, max}, Max),
        erlang:put({This, allowOnEmpty}, AllowOnEmpty).

isValid(This) ->
        BooleanFactory = 'BooleanFactory':getInstance(),
        erlang:put({local, ?MODULE, 'N66098', result}, erlang:get({BooleanFactory, 'TRUE'})),
        String = (fun(Target_N66210) -> (erlang:get({Target_N66210, '$class'})):getString(Target_N66210) end)(erlang:get({This, textFieldItem})),
        TextLength = string:length(String),
        case ((((TextLength =:= 0) andalso erlang:get({This, allowOnEmpty}))) orelse ((TextLength > erlang:get({This, min})) andalso (TextLength < erlang:get({This, max})))) of
            true ->
            ok;
            false ->
            case (TextLength < erlang:get({This, min})) of
                true ->
                erlang:put({local, ?MODULE, 'N66098', result}, erlang:get({BooleanFactory, 'FALSE'}));
                false ->
                case (TextLength > erlang:get({This, max})) of
                true ->
                erlang:put({local, ?MODULE, 'N66098', result}, erlang:get({BooleanFactory, 'FALSE'}));
                false -> ok
            end
            end
        end,
        erlang:get({local, ?MODULE, 'N66098', result}).

toList(This) ->
        List = 'BasicArrayListD':new(),
        String = (fun(Target_N66646) -> (erlang:get({Target_N66646, '$class'})):getString(Target_N66646) end)(erlang:get({This, textFieldItem})),
        TextLength = string:length(String),
        case ((TextLength > erlang:get({This, min})) andalso (TextLength < erlang:get({This, max}))) of
            true ->
            ok;
            false ->
            Label = (fun(Target_N66799) -> (erlang:get({Target_N66799, '$class'})):getLabel(Target_N66799) end)(erlang:get({This, textFieldItem})),
            Name = string:slice(Label, 0, ((string:length(Label) - 2)) - (0)),
            case (TextLength < erlang:get({This, min})) of
                true ->
                (erlang:get({List, '$class'})):add(List, (fun(Target_N67080) -> (erlang:get({Target_N67080, '$class'})):toString(Target_N67080) end)((fun(Target_N67087) -> (erlang:get({Target_N67087, '$class'})):append(Target_N67087, " is to short") end)((fun(Target_N67094) -> (erlang:get({Target_N67094, '$class'})):append(Target_N67094, Name) end)('StringMaker':new()))));
                false ->
                case (TextLength > erlang:get({This, max})) of
                true ->
                (erlang:get({List, '$class'})):add(List, (fun(Target_N66995) -> (erlang:get({Target_N66995, '$class'})):toString(Target_N66995) end)((fun(Target_N67002) -> (erlang:get({Target_N67002, '$class'})):append(Target_N67002, " is to long") end)((fun(Target_N67009) -> (erlang:get({Target_N67009, '$class'})):append(Target_N67009, Name) end)('StringMaker':new()))));
                false -> ok
            end
            end
        end,
        List.

