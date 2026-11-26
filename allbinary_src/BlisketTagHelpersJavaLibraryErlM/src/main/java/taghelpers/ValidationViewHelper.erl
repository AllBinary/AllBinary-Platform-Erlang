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
% package taghelpers
% import java.util.HashMap
% import javax.servlet.jsp.PageContext
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.control.validate.ValidationComponentInterface
% import org.w3c.dom.Document
% import org.w3c.dom.Node
% import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory
% import org.allbinary.logic.communication.log.config.type.LogConfigTypes

-module('ValidationViewHelper').
-allbinary_package('taghelpers').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements ValidationComponentInterface
-allbinary_super(['ViewHelper']).
-allbinary_implements(['ValidationComponentInterface']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('ViewHelper', Function, Arguments).

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    allbinary_java:init_field(This, viewInterface, undefined),
    ok.


new(HashMap, PageContext) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, HashMap, PageContext),
    This.

'$init'(This, HashMap, PageContext) ->
        'ViewHelper':'$init'(This, HashMap, PageContext),
        init_fields(This),
        erlang:put({This, viewInterface}, (erlang:get({This, '$class'})):getViewObject(This)),
        case (fun(Target_N66003) -> (erlang:get({Target_N66003, '$class'})):contains(Target_N66003, erlang:get({'LogConfigTypeFactory':getInstance(), 'TAGHELPER'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
            true ->
            (fun(Target_N66062) -> (erlang:get({Target_N66062, '$class'})):putF(Target_N66062, erlang:get({erlang:get({This, commonStrings}), 'START'}), This, erlang:get({erlang:get({This, commonStrings}), 'CONSTRUCTOR'})) end)(erlang:get({This, logUtil}));
            false -> ok
        end.

isValid(This) ->
        try
        try
            case (fun(Target_N66210) -> (erlang:get({Target_N66210, '$class'})):contains(Target_N66210, erlang:get({'LogConfigTypeFactory':getInstance(), 'TAGHELPER'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N66269) -> (erlang:get({Target_N66269, '$class'})):putF(Target_N66269, "Started", This, erlang:get({erlang:get({This, commonStrings}), 'IS_VALID'})) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            throw({'$return', (fun(Target_N66324) -> (erlang:get({Target_N66324, '$class'})):isValid(Target_N66324) end)(erlang:get({This, viewInterface}))})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N66359) -> (erlang:get({Target_N66359, '$class'})):contains(Target_N66359, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLTAGSERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N66418) -> (erlang:get({Target_N66418, '$class'})):put(Target_N66418, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, erlang:get({erlang:get({This, commonStrings}), 'IS_VALID'}), E) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            throw({'$return', false})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

validationInfo(This) ->
        try
        try
            throw({'$return', (fun(Target_N66580) -> (erlang:get({Target_N66580, '$class'})):validationInfo(Target_N66580) end)(erlang:get({This, viewInterface}))})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N66615) -> (erlang:get({Target_N66615, '$class'})):contains(Target_N66615, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLTAGSERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N66674) -> (erlang:get({Target_N66674, '$class'})):put(Target_N66674, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, "validationInfo()", E) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            throw({'$return', "Unknown Validation Error"})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

toValidationInfoDoc(This) ->
        try
        try
            throw({'$return', (fun(Target_N66809) -> (erlang:get({Target_N66809, '$class'})):toValidationInfoDoc(Target_N66809) end)(erlang:get({This, viewInterface}))})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N66844) -> (erlang:get({Target_N66844, '$class'})):contains(Target_N66844, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLTAGSERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N66903) -> (erlang:get({Target_N66903, '$class'})):put(Target_N66903, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, "toValidationInfoDoc()", E) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            throw({'$return', undefined})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

toValidationInfoNode(This, Document) ->
        try
        try
            throw({'$return', (fun(Target_N67037) -> (erlang:get({Target_N67037, '$class'})):toValidationInfoNode(Target_N67037, Document) end)(erlang:get({This, viewInterface}))})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N67083) -> (erlang:get({Target_N67083, '$class'})):contains(Target_N67083, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLTAGSERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N67142) -> (erlang:get({Target_N67142, '$class'})):put(Target_N67142, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, "toValidationInfoNode()", E) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            throw({'$return', undefined})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

