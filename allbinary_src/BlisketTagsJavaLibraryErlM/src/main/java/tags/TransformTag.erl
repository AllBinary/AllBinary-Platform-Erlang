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
% import javax.servlet.jsp.JspTagException
% import admin.taghelpers.TagHelperFactoryInterface
% import org.allbinary.logic.communication.http.request.AbResponseHandler
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.logic.system.security.licensing.LicensingException
% import taghelpers.ViewHelperFactory
% import tags.transform.info.TransformInfoTag
% import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory
% import org.allbinary.logic.communication.log.config.type.LogConfigTypes

-module('TransformTag').
-allbinary_package('tags').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['TransformInfoTag']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('TransformInfoTag', Function, Arguments).

init_fields(This) ->
    put({This, logUtil}, 'LogUtil':getInstance()),
    ok.


new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
        'TransformInfoTag':'$init'(This, 'ViewHelperFactory':new()),
        init_fields(This),
        case (fun(Target_N65980) -> (get({Target_N65980, '$class'})):contains(Target_N65980, get({'LogConfigTypeFactory':getInstance(), 'JSPTAG'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
            true ->
            (get({get({This, logUtil}), '$class'})):putF(get({This, logUtil}), get({get({This, commonStrings}), 'START'}), This, get({get({This, commonStrings}), 'CONSTRUCTOR'}));
            false -> ok
        end.

new(TagHelperFactoryInterface) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    put({This, '$class'}, ?MODULE),
    '$init'(This, TagHelperFactoryInterface),
    This.

'$init'(This, TagHelperFactoryInterface) ->
        'TransformInfoTag':'$init'(This, TagHelperFactoryInterface),
        init_fields(This),
        case (fun(Target_N66155) -> (get({Target_N66155, '$class'})):contains(Target_N66155, get({'LogConfigTypeFactory':getInstance(), 'JSPTAG'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
            true ->
            (get({get({This, logUtil}), '$class'})):putF(get({This, logUtil}), get({get({This, commonStrings}), 'START'}), This, get({get({This, commonStrings}), 'CONSTRUCTOR'}));
            false -> ok
        end.

% throws Exception
view(This) ->
        try
        try
            Result = (fun(Target_N66345) -> (get({Target_N66345, '$class'})):invoke(Target_N66345, (get({This, '$class'})):getHelper(This), undefined) end)((fun(Target_N66352) -> (get({Target_N66352, '$class'})):getMethod(Target_N66352, "view", undefined) end)(get({(get({This, '$class'})):getHelper(This), '$class'}))),
            throw({'$return', Result})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N66459) -> (get({Target_N66459, '$class'})):contains(Target_N66459, get({'LogConfigTypeFactory':getInstance(), 'JSPTAGERROR'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (get({get({This, logUtil}), '$class'})):put(get({This, logUtil}), get({get({This, commonStrings}), 'EXCEPTION'}), This, "view()", E);
                false -> ok
            end,
            erlang:error(E)
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

% throws JspTagException
doStartTag(This) ->
        try
        try
            case (fun(Target_N66664) -> (get({Target_N66664, '$class'})):contains(Target_N66664, get({'LogConfigTypeFactory':getInstance(), 'JSPTAG'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (get({get({This, logUtil}), '$class'})):putF(get({This, logUtil}), allbinary_java:string_concat(["Creating with: \n", (fun(Target_N66751) -> (get({Target_N66751, '$class'})):toString(Target_N66751) end)((get({This, '$class'})):getPropertiesHashMap(This))]), This, get({get({This, tagStrings}), 'DO_START_TAG'}));
                false -> ok
            end,
            case (fun(Target_N66799) -> (get({Target_N66799, '$class'})):contains(Target_N66799, get({'LogConfigTypeFactory':getInstance(), 'JSPTAG'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                StringBuffer = 'StringMaker':new(),
                (get({StringBuffer, '$class'})):append(StringBuffer, "ViewTag Start For: "),
                (get({StringBuffer, '$class'})):append(StringBuffer, (get({This, '$class'})):getName(This)),
                (get({StringBuffer, '$class'})):append(StringBuffer, "\nViewFile: "),
                (get({StringBuffer, '$class'})):append(StringBuffer, (get({This, '$class'})):getObjectFile(This)),
                (get({get({This, logUtil}), '$class'})):putF(get({This, logUtil}), (get({StringBuffer, '$class'})):toString(StringBuffer), This, get({get({This, tagStrings}), 'DO_START_TAG'}));
                false -> ok
            end,
            (get({This, '$class'})):setHelper(This),
            (fun(Target_N67098) -> (get({Target_N67098, '$class'})):print(Target_N67098, (get({This, '$class'})):view(This)) end)((get({get({This, pageContext}), '$class'})):getOut(get({This, pageContext}))),
            case (fun(Target_N67140) -> (get({Target_N67140, '$class'})):contains(Target_N67140, get({'LogConfigTypeFactory':getInstance(), 'JSPTAG'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (get({get({This, logUtil}), '$class'})):putF(get({This, logUtil}), "Tag End", This, get({get({This, tagStrings}), 'DO_START_TAG'}));
                false -> ok
            end,
            throw({'$return', get(allbinary_java:static_key('TransformInfoTag', 'SKIP_BODY'))})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            'AbResponseHandler':sendJspTagLicensingRedirect(get({This, pageContext}), E),
            throw({'$return', get(allbinary_java:static_key('TransformInfoTag', 'SKIP_BODY'))})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

