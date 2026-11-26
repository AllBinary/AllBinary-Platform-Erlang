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
% import org.allbinary.game.input.TextNotificationUtil
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.java.bool.BooleanFactory
% import org.allbinary.logic.string.StringValidationUtil
% import org.allbinary.logic.util.visitor.Visitor
% import org.allbinary.string.CommonStrings

-module('TextItemNumberVisitor').
-allbinary_package('org.allbinary.graphics.form.item.validation').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['Visitor']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('Visitor', Function, Arguments).

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    ok.


new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    'Visitor':'$init'(This),
    init_fields(This),
        ok.

visit(This, AnyType) ->
        try
        Value = AnyType,
        case (string:length(Value) < 2) of
            true ->
            StringValidationUtil = 'StringValidationUtil':getInstance(),
            case (erlang:get({StringValidationUtil, '$class'})):isNumber(StringValidationUtil, Value) of
                true ->
                throw({'$return', erlang:get({'BooleanFactory':getInstance(), 'TRUE'})});
                false ->
                try
                    (fun(Target_N66081) -> (erlang:get({Target_N66081, '$class'})):fireError(Target_N66081, "Numbers Only") end)('TextNotificationUtil':getInstance())
                catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
                    CommonStrings = 'CommonStrings':getInstance(),
                    (fun(Target_N66178) -> (erlang:get({Target_N66178, '$class'})):put(Target_N66178, erlang:get({CommonStrings, 'EXCEPTION'}), This, erlang:get({CommonStrings, 'VISIT'}), E) end)(erlang:get({This, logUtil}))
                end,
                throw({'$return', erlang:get({'BooleanFactory':getInstance(), 'FALSE'})})
            end;
            false ->
            throw({'$return', erlang:get({'BooleanFactory':getInstance(), 'FALSE'})})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

