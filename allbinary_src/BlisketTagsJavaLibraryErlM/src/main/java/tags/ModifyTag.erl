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
% package tags
% import java.lang.reflect.Method
% import javax.servlet.http.HttpServletRequest
% import javax.servlet.jsp.JspTagException
% import admin.taghelpers.TagHelperFactoryInterface
% import org.allbinary.logic.communication.http.request.AbResponseHandler
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.logic.system.security.licensing.LicensingException
% import org.allbinary.string.CommonStrings
% import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory
% import org.allbinary.logic.communication.log.config.type.LogConfigTypes

-module('ModifyTag').
-allbinary_package('tags').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['HelperTag']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('HelperTag', Function, Arguments).

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    ok.


new(TagHelperFactoryInterface) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, TagHelperFactoryInterface),
    This.

'$init'(This, TagHelperFactoryInterface) ->
        'HelperTag':'$init'(This, TagHelperFactoryInterface),
        init_fields(This),
        case (fun(Target_N66011) -> (erlang:get({Target_N66011, '$class'})):contains(Target_N66011, erlang:get({'LogConfigTypeFactory':getInstance(), 'JSPTAG'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
            true ->
            (fun(Target_N66070) -> (erlang:get({Target_N66070, '$class'})):putF(Target_N66070, erlang:get({erlang:get({This, commonStrings}), 'START'}), This, erlang:get({erlang:get({This, commonStrings}), 'CONSTRUCTOR'})) end)(erlang:get({This, logUtil}));
            false -> ok
        end.

% throws LicensingException
insert(This) ->
        try
        try
            HelperClass = erlang:get({(erlang:get({This, '$class'})):getHelper(This), '$class'}),
            Method = 'Class':getMethod(HelperClass, "insert", undefined),
            Result = (erlang:get({Method, '$class'})):invoke(Method, (erlang:get({This, '$class'})):getHelper(This), undefined),
            throw({'$return', Result})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            Error = "Failed to insert",
            case (fun(Target_N66416) -> (erlang:get({Target_N66416, '$class'})):contains(Target_N66416, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLTAGSERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N66475) -> (erlang:get({Target_N66475, '$class'})):put(Target_N66475, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, "insert()", E) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            throw({'$return', Error})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

% throws LicensingException
delete(This) ->
        try
        try
            HelperClass = erlang:get({(erlang:get({This, '$class'})):getHelper(This), '$class'}),
            Method = 'Class':getMethod(HelperClass, erlang:get({erlang:get({This, commonStrings}), delete}), undefined),
            Result = (erlang:get({Method, '$class'})):invoke(Method, (erlang:get({This, '$class'})):getHelper(This), undefined),
            throw({'$return', Result})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            Error = "Failed to delete",
            case (fun(Target_N66859) -> (erlang:get({Target_N66859, '$class'})):contains(Target_N66859, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLTAGSERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N66918) -> (erlang:get({Target_N66918, '$class'})):put(Target_N66918, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, "delete()", E) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            throw({'$return', Error})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

% throws LicensingException
update(This) ->
        try
        try
            HelperClass = erlang:get({(erlang:get({This, '$class'})):getHelper(This), '$class'}),
            Method = 'Class':getMethod(HelperClass, "update", undefined),
            Result = (erlang:get({Method, '$class'})):invoke(Method, (erlang:get({This, '$class'})):getHelper(This), undefined),
            throw({'$return', Result})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            Error = "Failed to update",
            case (fun(Target_N67290) -> (erlang:get({Target_N67290, '$class'})):contains(Target_N67290, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLTAGSERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N67349) -> (erlang:get({Target_N67349, '$class'})):put(Target_N67349, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, "update()", E) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            throw({'$return', Error})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

% throws JspTagException
doStartTag(This) ->
        try
        try
            case (fun(Target_N67495) -> (erlang:get({Target_N67495, '$class'})):contains(Target_N67495, erlang:get({'LogConfigTypeFactory':getInstance(), 'JSPTAG'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                Request = (fun(Target_N67565) -> (erlang:get({Target_N67565, '$class'})):getRequest(Target_N67565) end)(erlang:get({This, pageContext})),
                StringBuffer = 'StringMaker':new(),
                (erlang:get({StringBuffer, '$class'})):append(StringBuffer, "Command: "),
                (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (erlang:get({This, '$class'})):getCommand(This)),
                (erlang:get({StringBuffer, '$class'})):append(StringBuffer, " Request URI: "),
                (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (erlang:get({Request, '$class'})):getRequestURI(Request)),
                (fun(Target_N67778) -> (erlang:get({Target_N67778, '$class'})):putF(Target_N67778, (erlang:get({StringBuffer, '$class'})):toString(StringBuffer), This, erlang:get({erlang:get({This, tagStrings}), 'DO_START_TAG'})) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            case (fun(Target_N67842) -> (erlang:get({Target_N67842, '$class'})):contains(Target_N67842, erlang:get({'LogConfigTypeFactory':getInstance(), 'JSPTAG'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                ok;
                false -> ok
            end,
            case ((erlang:get({This, '$class'})):getCommand(This) =/= undefined) of
                true ->
                (erlang:get({This, '$class'})):setHelper(This),
                CommonStrings = 'CommonStrings':getInstance(),
                case ((fun(Target_N67996) -> (erlang:get({Target_N67996, '$class'})):compareTo(Target_N67996, erlang:get({CommonStrings, 'INSERT'})) end)((erlang:get({This, '$class'})):getCommand(This)) =:= 0) of
                    true ->
                    erlang:put({local, ?MODULE, 'N67476', output}, (erlang:get({This, '$class'})):insert(This)),
                    case (fun(Target_N68503) -> (erlang:get({Target_N68503, '$class'})):contains(Target_N68503, erlang:get({'LogConfigTypeFactory':getInstance(), 'JSPTAGEXTRAOUTPUT'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                        true ->
                        (fun(Target_N68562) -> (erlang:get({Target_N68562, '$class'})):print(Target_N68562, allbinary_java:string_concat([erlang:get({local, ?MODULE, 'N67476', output}), "<br />"])) end)((fun(Target_N68569) -> (erlang:get({Target_N68569, '$class'})):getOut(Target_N68569) end)(erlang:get({This, pageContext})));
                        false -> ok
                    end;
                    false ->
                    case ((fun(Target_N68046) -> (erlang:get({Target_N68046, '$class'})):compareTo(Target_N68046, erlang:get({CommonStrings, 'DELETE'})) end)((erlang:get({This, '$class'})):getCommand(This)) =:= 0) of
                    true ->
                    erlang:put({local, ?MODULE, 'N67476', output}, (erlang:get({This, '$class'})):delete(This)),
                    case (fun(Target_N68344) -> (erlang:get({Target_N68344, '$class'})):contains(Target_N68344, erlang:get({'LogConfigTypeFactory':getInstance(), 'JSPTAGEXTRAOUTPUT'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                        true ->
                        (fun(Target_N68403) -> (erlang:get({Target_N68403, '$class'})):print(Target_N68403, allbinary_java:string_concat([erlang:get({local, ?MODULE, 'N67476', output}), "<br />"])) end)((fun(Target_N68410) -> (erlang:get({Target_N68410, '$class'})):getOut(Target_N68410) end)(erlang:get({This, pageContext})));
                        false -> ok
                    end;
                    false ->
                    case ((fun(Target_N68096) -> (erlang:get({Target_N68096, '$class'})):compareTo(Target_N68096, erlang:get({CommonStrings, 'UPDATE'})) end)((erlang:get({This, '$class'})):getCommand(This)) =:= 0) of
                    true ->
                    erlang:put({local, ?MODULE, 'N67476', output}, (erlang:get({This, '$class'})):update(This)),
                    case (fun(Target_N68185) -> (erlang:get({Target_N68185, '$class'})):contains(Target_N68185, erlang:get({'LogConfigTypeFactory':getInstance(), 'JSPTAGEXTRAOUTPUT'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                        true ->
                        (fun(Target_N68244) -> (erlang:get({Target_N68244, '$class'})):print(Target_N68244, allbinary_java:string_concat([erlang:get({local, ?MODULE, 'N67476', output}), "<br />"])) end)((fun(Target_N68251) -> (erlang:get({Target_N68251, '$class'})):getOut(Target_N68251) end)(erlang:get({This, pageContext})));
                        false -> ok
                    end;
                    false -> ok
                end
                end
                end;
                false -> ok
            end,
            throw({'$return', erlang:get({This, 'EVAL_BODY_INCLUDE'})})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            'AbResponseHandler':sendJspTagLicensingRedirect(erlang:get({This, pageContext}), E),
            throw({'$return', erlang:get(allbinary_java:static_key('HelperTag', 'SKIP_BODY'))})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

