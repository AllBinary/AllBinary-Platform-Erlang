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
% import org.allbinary.logic.communication.http.request.AbResponseHandler
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.logic.system.security.licensing.LicensingException
% import taghelpers.ValidatedViewHelperFactory
% import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory
% import org.allbinary.logic.communication.log.config.type.LogConfigTypes

-module('ValidationTransformTag').
-allbinary_package('tags').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['TransformTag']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('TransformTag', Function, Arguments).

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    allbinary_java:init_field(This, xslFile, undefined),
    allbinary_java:init_field(This, logic, false),
    ok.


new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
        'TransformTag':'$init'(This, 'ValidatedViewHelperFactory':new()),
        init_fields(This),
        erlang:put({This, logic}, true).

setXsl(This, Value) when (is_list(Value) orelse Value =:= undefined) ->
        erlang:put({This, xslFile}, Value),
        (erlang:get({This, '$class'})):setTemplateFile(This, erlang:get({This, xslFile}));
setXsl(This, Argument1) ->
    'TransformTag':setXsl(This, Argument1).

setLogic(This, Logic) when is_boolean(Logic) ->
        erlang:put({This, logic}, Logic);
setLogic(This, Argument1) ->
    'TransformTag':setLogic(This, Argument1).

% throws Exception
isValid(This) ->
        try
        try
            HelperClass = erlang:get({(erlang:get({This, '$class'})):getHelper(This), '$class'}),
            Method = 'Class':getMethod(HelperClass, erlang:get({erlang:get({This, commonStrings}), 'IS_VALID'}), undefined),
            Result = (erlang:get({Method, '$class'})):invoke(Method, (erlang:get({This, '$class'})):getHelper(This), undefined),
            throw({'$return', (erlang:get({Result, '$class'})):booleanValue(Result)})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N66481) -> (erlang:get({Target_N66481, '$class'})):contains(Target_N66481, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLTAGSERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N66540) -> (erlang:get({Target_N66540, '$class'})):put(Target_N66540, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, erlang:get({erlang:get({This, commonStrings}), 'IS_VALID'}), E) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            erlang:error(E)
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

% throws Exception
validationInfo(This) ->
        try
        try
            AddressHelperClass = erlang:get({(erlang:get({This, '$class'})):getHelper(This), '$class'}),
            Method = 'Class':getMethod(AddressHelperClass, "validationInfo", undefined),
            Result = (erlang:get({Method, '$class'})):invoke(Method, (erlang:get({This, '$class'})):getHelper(This), undefined),
            throw({'$return', Result})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N66892) -> (erlang:get({Target_N66892, '$class'})):contains(Target_N66892, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLTAGSERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N66951) -> (erlang:get({Target_N66951, '$class'})):put(Target_N66951, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, "validationInfo()", E) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            erlang:error(E)
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

% throws JspTagException
doStartTag(This) ->
        try
        try
            case (fun(Target_N67097) -> (erlang:get({Target_N67097, '$class'})):contains(Target_N67097, erlang:get({'LogConfigTypeFactory':getInstance(), 'JSPTAG'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                erlang:put({local, ?MODULE, 'N67078', stringBuffer}, 'StringMaker':new()),
                Request = (fun(Target_N67206) -> (erlang:get({Target_N67206, '$class'})):getRequest(Target_N67206) end)(erlang:get({This, pageContext})),
                (fun(Target_N67253) -> (erlang:get({Target_N67253, '$class'})):append(Target_N67253, "ValidationViewTag Start For: ") end)(erlang:get({local, ?MODULE, 'N67078', stringBuffer})),
                (fun(Target_N67280) -> (erlang:get({Target_N67280, '$class'})):append(Target_N67280, (erlang:get({This, '$class'})):getName(This)) end)(erlang:get({local, ?MODULE, 'N67078', stringBuffer})),
                (fun(Target_N67314) -> (erlang:get({Target_N67314, '$class'})):append(Target_N67314, "\nView FIle: ") end)(erlang:get({local, ?MODULE, 'N67078', stringBuffer})),
                (fun(Target_N67341) -> (erlang:get({Target_N67341, '$class'})):append(Target_N67341, (erlang:get({This, '$class'})):getObjectFile(This)) end)(erlang:get({local, ?MODULE, 'N67078', stringBuffer})),
                (fun(Target_N67375) -> (erlang:get({Target_N67375, '$class'})):append(Target_N67375, "\nRequest URI: ") end)(erlang:get({local, ?MODULE, 'N67078', stringBuffer})),
                (fun(Target_N67402) -> (erlang:get({Target_N67402, '$class'})):append(Target_N67402, (erlang:get({Request, '$class'})):getRequestURI(Request)) end)(erlang:get({local, ?MODULE, 'N67078', stringBuffer})),
                (fun(Target_N67441) -> (erlang:get({Target_N67441, '$class'})):putF(Target_N67441, (fun(Target_N67461) -> (erlang:get({Target_N67461, '$class'})):toString(Target_N67461) end)(erlang:get({local, ?MODULE, 'N67078', stringBuffer})), This, erlang:get({erlang:get({This, tagStrings}), 'DO_START_TAG'})) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            (erlang:get({This, '$class'})):setHelper(This),
            case (erlang:get({This, '$class'})):isValid(This) of
                true ->
                'TransformTag':doStartTag(This),
                case (fun(Target_N67971) -> (erlang:get({Target_N67971, '$class'})):contains(Target_N67971, erlang:get({'LogConfigTypeFactory':getInstance(), 'JSPTAG'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                    true ->
                    erlang:put({local, ?MODULE, 'N67078', stringBuffer}, 'StringMaker':new()),
                    (fun(Target_N68069) -> (erlang:get({Target_N68069, '$class'})):append(Target_N68069, "View File: ") end)(erlang:get({local, ?MODULE, 'N67078', stringBuffer})),
                    (fun(Target_N68096) -> (erlang:get({Target_N68096, '$class'})):append(Target_N68096, (erlang:get({This, '$class'})):getObjectFile(This)) end)(erlang:get({local, ?MODULE, 'N67078', stringBuffer})),
                    (fun(Target_N68130) -> (erlang:get({Target_N68130, '$class'})):append(Target_N68130, "\nLogic includes body if true=") end)(erlang:get({local, ?MODULE, 'N67078', stringBuffer})),
                    (fun(Target_N68157) -> (erlang:get({Target_N68157, '$class'})):appendboolean(Target_N68157, erlang:get({This, logic})) end)(erlang:get({local, ?MODULE, 'N67078', stringBuffer})),
                    (fun(Target_N68191) -> (erlang:get({Target_N68191, '$class'})):putF(Target_N68191, (fun(Target_N68211) -> (erlang:get({Target_N68211, '$class'})):toString(Target_N68211) end)(erlang:get({local, ?MODULE, 'N67078', stringBuffer})), This, erlang:get({erlang:get({This, tagStrings}), 'DO_START_TAG'})) end)(erlang:get({This, logUtil}));
                    false -> ok
                end,
                case erlang:get({This, logic}) of
                    true ->
                    throw({'$return', erlang:get(allbinary_java:static_key('TransformTag', 'EVAL_BODY_INCLUDE'))});
                    false ->
                    throw({'$return', erlang:get(allbinary_java:static_key('TransformTag', 'SKIP_BODY'))})
                end;
                false ->
                (fun(Target_N67539) -> (erlang:get({Target_N67539, '$class'})):print(Target_N67539, (erlang:get({This, '$class'})):validationInfo(This)) end)((fun(Target_N67546) -> (erlang:get({Target_N67546, '$class'})):getOut(Target_N67546) end)(erlang:get({This, pageContext}))),
                case (fun(Target_N67585) -> (erlang:get({Target_N67585, '$class'})):contains(Target_N67585, erlang:get({'LogConfigTypeFactory':getInstance(), 'JSPTAG'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                    true ->
                    erlang:put({local, ?MODULE, 'N67078', stringBuffer}, 'StringMaker':new()),
                    (fun(Target_N67683) -> (erlang:get({Target_N67683, '$class'})):append(Target_N67683, "View File: ") end)(erlang:get({local, ?MODULE, 'N67078', stringBuffer})),
                    (fun(Target_N67710) -> (erlang:get({Target_N67710, '$class'})):append(Target_N67710, (erlang:get({This, '$class'})):getObjectFile(This)) end)(erlang:get({local, ?MODULE, 'N67078', stringBuffer})),
                    (fun(Target_N67744) -> (erlang:get({Target_N67744, '$class'})):append(Target_N67744, "\nisValid()=false") end)(erlang:get({local, ?MODULE, 'N67078', stringBuffer})),
                    (fun(Target_N67771) -> (erlang:get({Target_N67771, '$class'})):append(Target_N67771, "\nLogic skips body if true=") end)(erlang:get({local, ?MODULE, 'N67078', stringBuffer})),
                    (fun(Target_N67798) -> (erlang:get({Target_N67798, '$class'})):appendboolean(Target_N67798, erlang:get({This, logic})) end)(erlang:get({local, ?MODULE, 'N67078', stringBuffer})),
                    (fun(Target_N67832) -> (erlang:get({Target_N67832, '$class'})):putF(Target_N67832, (fun(Target_N67852) -> (erlang:get({Target_N67852, '$class'})):toString(Target_N67852) end)(erlang:get({local, ?MODULE, 'N67078', stringBuffer})), This, erlang:get({erlang:get({This, tagStrings}), 'DO_START_TAG'})) end)(erlang:get({This, logUtil}));
                    false -> ok
                end,
                case erlang:get({This, logic}) of
                    true ->
                    throw({'$return', erlang:get(allbinary_java:static_key('TransformTag', 'SKIP_BODY'))});
                    false ->
                    throw({'$return', erlang:get(allbinary_java:static_key('TransformTag', 'EVAL_BODY_INCLUDE'))})
                end
            end
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            'AbResponseHandler':sendJspTagLicensingRedirect(erlang:get({This, pageContext}), E),
            throw({'$return', erlang:get(allbinary_java:static_key('TransformTag', 'SKIP_BODY'))})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

doEndTag(This) ->
        case (fun(Target_N68518) -> (erlang:get({Target_N68518, '$class'})):contains(Target_N68518, erlang:get({'LogConfigTypeFactory':getInstance(), 'JSPTAG'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
            true ->
            (fun(Target_N68577) -> (erlang:get({Target_N68577, '$class'})):putF(Target_N68577, "Tag Ended", This, "doEndTag") end)(erlang:get({This, logUtil}));
            false -> ok
        end,
        erlang:put({This, logic}, true),
        'TransformTag':doEndTag(This).

