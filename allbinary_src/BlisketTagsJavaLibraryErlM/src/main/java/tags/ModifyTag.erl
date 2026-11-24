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
    put({This, logUtil}, 'LogUtil':getInstance()),
    ok.


new(TagHelperFactoryInterface) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    put({This, '$class'}, ?MODULE),
    '$init'(This, TagHelperFactoryInterface),
    This.

'$init'(This, TagHelperFactoryInterface) ->
        'HelperTag':'$init'(This, TagHelperFactoryInterface),
        init_fields(This),
        case (fun(Target_N66011) -> (get({Target_N66011, '$class'})):contains(Target_N66011, get({'LogConfigTypeFactory':getInstance(), 'JSPTAG'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
            true ->
            (get({get({This, logUtil}), '$class'})):putF(get({This, logUtil}), get({get({This, commonStrings}), 'START'}), This, get({get({This, commonStrings}), 'CONSTRUCTOR'}));
            false -> ok
        end.

% throws LicensingException
insert(This) ->
        try
        try
            HelperClass = get({(get({This, '$class'})):getHelper(This), '$class'}),
            Method = 'Class':getMethod(HelperClass, "insert", undefined),
            Result = (get({Method, '$class'})):invoke(Method, (get({This, '$class'})):getHelper(This), undefined),
            throw({'$return', Result})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            Error = "Failed to insert",
            case (fun(Target_N66416) -> (get({Target_N66416, '$class'})):contains(Target_N66416, get({'LogConfigTypeFactory':getInstance(), 'SQLTAGSERROR'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (get({get({This, logUtil}), '$class'})):put(get({This, logUtil}), get({get({This, commonStrings}), 'EXCEPTION'}), This, "insert()", E);
                false -> ok
            end,
            throw({'$return', Error})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

% throws LicensingException
delete(This) ->
        try
        try
            HelperClass = get({(get({This, '$class'})):getHelper(This), '$class'}),
            Method = 'Class':getMethod(HelperClass, get({get({This, commonStrings}), delete}), undefined),
            Result = (get({Method, '$class'})):invoke(Method, (get({This, '$class'})):getHelper(This), undefined),
            throw({'$return', Result})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            Error = "Failed to delete",
            case (fun(Target_N66859) -> (get({Target_N66859, '$class'})):contains(Target_N66859, get({'LogConfigTypeFactory':getInstance(), 'SQLTAGSERROR'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (get({get({This, logUtil}), '$class'})):put(get({This, logUtil}), get({get({This, commonStrings}), 'EXCEPTION'}), This, "delete()", E);
                false -> ok
            end,
            throw({'$return', Error})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

% throws LicensingException
update(This) ->
        try
        try
            HelperClass = get({(get({This, '$class'})):getHelper(This), '$class'}),
            Method = 'Class':getMethod(HelperClass, "update", undefined),
            Result = (get({Method, '$class'})):invoke(Method, (get({This, '$class'})):getHelper(This), undefined),
            throw({'$return', Result})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            Error = "Failed to update",
            case (fun(Target_N67290) -> (get({Target_N67290, '$class'})):contains(Target_N67290, get({'LogConfigTypeFactory':getInstance(), 'SQLTAGSERROR'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (get({get({This, logUtil}), '$class'})):put(get({This, logUtil}), get({get({This, commonStrings}), 'EXCEPTION'}), This, "update()", E);
                false -> ok
            end,
            throw({'$return', Error})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

% throws JspTagException
doStartTag(This) ->
        try
        try
            case (fun(Target_N67495) -> (get({Target_N67495, '$class'})):contains(Target_N67495, get({'LogConfigTypeFactory':getInstance(), 'JSPTAG'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                Request = (get({get({This, pageContext}), '$class'})):getRequest(get({This, pageContext})),
                StringBuffer = 'StringMaker':new(),
                (get({StringBuffer, '$class'})):append(StringBuffer, "Command: "),
                (get({StringBuffer, '$class'})):append(StringBuffer, (get({This, '$class'})):getCommand(This)),
                (get({StringBuffer, '$class'})):append(StringBuffer, " Request URI: "),
                (get({StringBuffer, '$class'})):append(StringBuffer, (get({Request, '$class'})):getRequestURI(Request)),
                (get({get({This, logUtil}), '$class'})):putF(get({This, logUtil}), (get({StringBuffer, '$class'})):toString(StringBuffer), This, get({get({This, tagStrings}), 'DO_START_TAG'}));
                false -> ok
            end,
            case (fun(Target_N67842) -> (get({Target_N67842, '$class'})):contains(Target_N67842, get({'LogConfigTypeFactory':getInstance(), 'JSPTAG'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                ok;
                false -> ok
            end,
            case ((get({This, '$class'})):getCommand(This) =/= undefined) of
                true ->
                (get({This, '$class'})):setHelper(This),
                CommonStrings = 'CommonStrings':getInstance(),
                case ((fun(Target_N67996) -> (get({Target_N67996, '$class'})):compareTo(Target_N67996, get({CommonStrings, 'INSERT'})) end)((get({This, '$class'})):getCommand(This)) =:= 0) of
                    true ->
                    put({local, output}, (get({This, '$class'})):insert(This)),
                    case (fun(Target_N68503) -> (get({Target_N68503, '$class'})):contains(Target_N68503, get({'LogConfigTypeFactory':getInstance(), 'JSPTAGEXTRAOUTPUT'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                        true ->
                        (fun(Target_N68562) -> (get({Target_N68562, '$class'})):print(Target_N68562, allbinary_java:string_concat([get({local, output}), "<br />"])) end)((get({get({This, pageContext}), '$class'})):getOut(get({This, pageContext})));
                        false -> ok
                    end;
                    false ->
                    case ((fun(Target_N68046) -> (get({Target_N68046, '$class'})):compareTo(Target_N68046, get({CommonStrings, 'DELETE'})) end)((get({This, '$class'})):getCommand(This)) =:= 0) of
                    true ->
                    put({local, output}, (get({This, '$class'})):delete(This)),
                    case (fun(Target_N68344) -> (get({Target_N68344, '$class'})):contains(Target_N68344, get({'LogConfigTypeFactory':getInstance(), 'JSPTAGEXTRAOUTPUT'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                        true ->
                        (fun(Target_N68403) -> (get({Target_N68403, '$class'})):print(Target_N68403, allbinary_java:string_concat([get({local, output}), "<br />"])) end)((get({get({This, pageContext}), '$class'})):getOut(get({This, pageContext})));
                        false -> ok
                    end;
                    false ->
                    case ((fun(Target_N68096) -> (get({Target_N68096, '$class'})):compareTo(Target_N68096, get({CommonStrings, 'UPDATE'})) end)((get({This, '$class'})):getCommand(This)) =:= 0) of
                    true ->
                    put({local, output}, (get({This, '$class'})):update(This)),
                    case (fun(Target_N68185) -> (get({Target_N68185, '$class'})):contains(Target_N68185, get({'LogConfigTypeFactory':getInstance(), 'JSPTAGEXTRAOUTPUT'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                        true ->
                        (fun(Target_N68244) -> (get({Target_N68244, '$class'})):print(Target_N68244, allbinary_java:string_concat([get({local, output}), "<br />"])) end)((get({get({This, pageContext}), '$class'})):getOut(get({This, pageContext})));
                        false -> ok
                    end;
                    false -> ok
                end
                end
                end;
                false -> ok
            end,
            throw({'$return', get({This, 'EVAL_BODY_INCLUDE'})})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            'AbResponseHandler':sendJspTagLicensingRedirect(get({This, pageContext}), E),
            throw({'$return', get(allbinary_java:static_key('HelperTag', 'SKIP_BODY'))})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

