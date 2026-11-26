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
% import org.allbinary.logic.math.SmallIntegerSingletonFactory
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD

-module('NumberTextFieldItemValidator').
-allbinary_package('org.allbinary.graphics.form.item.validation').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['ValidatorBase']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('ValidatorBase', Function, Arguments).

init_fields(This) ->
    allbinary_java:init_field(This, textFieldItem, undefined),
    allbinary_java:init_field(This, min, 0),
    allbinary_java:init_field(This, max, 0),
    allbinary_java:init_field(This, maxChars, 0),
    ok.


new(TextFieldItem, MaxChars, Min, Max) when is_integer(MaxChars), is_integer(Min), is_integer(Max) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, TextFieldItem, MaxChars, Min, Max),
    This.

'$init'(This, TextFieldItem, MaxChars, Min, Max) when is_integer(MaxChars), is_integer(Min), is_integer(Max) ->
    'ValidatorBase':'$init'(This),
    init_fields(This),
        erlang:put({This, textFieldItem}, TextFieldItem),
        erlang:put({This, min}, Min),
        erlang:put({This, max}, Max),
        erlang:put({This, maxChars}, MaxChars).

isNumberValid(This, Value) ->
        erlang:get({'BooleanFactory':getInstance(), 'TRUE'}).

toNumberVector(This, Value) ->
        'BasicArrayListD':new().

isValid(This) ->
        erlang:put({local, ?MODULE, 'N66284', result}, erlang:get({'BooleanFactory':getInstance(), 'TRUE'})),
        String = (fun(Target_N66361) -> (erlang:get({Target_N66361, '$class'})):getString(Target_N66361) end)(erlang:get({This, textFieldItem})),
        TextLength = string:length(String),
        case ((TextLength > 0) andalso (TextLength < erlang:get({This, maxChars}))) of
            true ->
            try
                list_to_integer((fun(Target_N66669) -> (erlang:get({Target_N66669, '$class'})):getString(Target_N66669) end)(erlang:get({This, textFieldItem})))
            catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
                erlang:put({local, ?MODULE, 'N66284', result}, erlang:get({'BooleanFactory':getInstance(), 'FALSE'}))
            end;
            false ->
            case (TextLength < 1) of
                true ->
                erlang:put({local, ?MODULE, 'N66284', result}, erlang:get({'BooleanFactory':getInstance(), 'FALSE'}));
                false ->
                case (TextLength > erlang:get({This, maxChars})) of
                true ->
                erlang:put({local, ?MODULE, 'N66284', result}, erlang:get({'BooleanFactory':getInstance(), 'FALSE'}));
                false -> ok
            end
            end
        end,
        erlang:get({local, ?MODULE, 'N66284', result}).

toList(This) ->
        List = 'BasicArrayListD':new(),
        String = (fun(Target_N66894) -> (erlang:get({Target_N66894, '$class'})):getString(Target_N66894) end)(erlang:get({This, textFieldItem})),
        TextLength = string:length(String),
        Label = (fun(Target_N66986) -> (erlang:get({Target_N66986, '$class'})):getLabel(Target_N66986) end)(erlang:get({This, textFieldItem})),
        Name = string:slice(Label, 0, ((string:length(Label) - 2)) - (0)),
        SmallIntegerSingletonFactory = 'SmallIntegerSingletonFactory':getInstance(),
        StringMaker = 'StringMaker':new(),
        case ((TextLength > 0) andalso (TextLength < erlang:get({This, maxChars}))) of
            true ->
            try
                Number = (erlang:get({SmallIntegerSingletonFactory, '$class'})):createInstance(SmallIntegerSingletonFactory, list_to_integer((fun(Target_N67608) -> (erlang:get({Target_N67608, '$class'})):getString(Target_N67608) end)(erlang:get({This, textFieldItem})))),
                case ((erlang:get({Number, '$class'})):intValue(Number) > erlang:get({This, min})) of
                    true ->
                    (erlang:get({StringMaker, '$class'})):delete(StringMaker, 0, (erlang:get({StringMaker, '$class'})):length(StringMaker)),
                    (erlang:get({List, '$class'})):add(List, (fun(Target_N67909) -> (erlang:get({Target_N67909, '$class'})):toString(Target_N67909) end)((fun(Target_N67916) -> (erlang:get({Target_N67916, '$class'})):append(Target_N67916, " is to small") end)((erlang:get({StringMaker, '$class'})):append(StringMaker, Name))));
                    false ->
                    case ((erlang:get({Number, '$class'})):intValue(Number) > erlang:get({This, max})) of
                    true ->
                    (erlang:get({StringMaker, '$class'})):delete(StringMaker, 0, (erlang:get({StringMaker, '$class'})):length(StringMaker)),
                    (erlang:get({List, '$class'})):add(List, (fun(Target_N67785) -> (erlang:get({Target_N67785, '$class'})):toString(Target_N67785) end)((fun(Target_N67792) -> (erlang:get({Target_N67792, '$class'})):append(Target_N67792, " is to large") end)((erlang:get({StringMaker, '$class'})):append(StringMaker, Name))));
                    false -> ok
                end
                end
            catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
                (erlang:get({StringMaker, '$class'})):delete(StringMaker, 0, (erlang:get({StringMaker, '$class'})):length(StringMaker)),
                (erlang:get({List, '$class'})):add(List, (fun(Target_N68044) -> (erlang:get({Target_N68044, '$class'})):toString(Target_N68044) end)((fun(Target_N68051) -> (erlang:get({Target_N68051, '$class'})):append(Target_N68051, " is not a number") end)((erlang:get({StringMaker, '$class'})):append(StringMaker, Name))))
            end;
            false ->
            case (TextLength < 1) of
                true ->
                (erlang:get({StringMaker, '$class'})):delete(StringMaker, 0, (erlang:get({StringMaker, '$class'})):length(StringMaker)),
                (erlang:get({List, '$class'})):add(List, (fun(Target_N67492) -> (erlang:get({Target_N67492, '$class'})):toString(Target_N67492) end)((fun(Target_N67499) -> (erlang:get({Target_N67499, '$class'})):append(Target_N67499, " is to short") end)((erlang:get({StringMaker, '$class'})):append(StringMaker, Name))));
                false ->
                case (TextLength > erlang:get({This, maxChars})) of
                true ->
                (erlang:get({StringMaker, '$class'})):delete(StringMaker, 0, (erlang:get({StringMaker, '$class'})):length(StringMaker)),
                (erlang:get({List, '$class'})):add(List, (fun(Target_N67368) -> (erlang:get({Target_N67368, '$class'})):toString(Target_N67368) end)((fun(Target_N67375) -> (erlang:get({Target_N67375, '$class'})):append(Target_N67375, " is to long") end)((erlang:get({StringMaker, '$class'})):append(StringMaker, Name))));
                false -> ok
            end
            end
        end,
        List.

