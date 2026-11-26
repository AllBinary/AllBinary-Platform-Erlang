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
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    ok.


new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
        'TransformInfoTag':'$init'(This, 'ViewHelperFactory':new()),
        init_fields(This),
        case (fun(Target_N65980) -> (erlang:get({Target_N65980, '$class'})):contains(Target_N65980, erlang:get({'LogConfigTypeFactory':getInstance(), 'JSPTAG'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
            true ->
            (fun(Target_N66039) -> (erlang:get({Target_N66039, '$class'})):putF(Target_N66039, erlang:get({erlang:get({This, commonStrings}), 'START'}), This, erlang:get({erlang:get({This, commonStrings}), 'CONSTRUCTOR'})) end)(erlang:get({This, logUtil}));
            false -> ok
        end.

new(TagHelperFactoryInterface) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, TagHelperFactoryInterface),
    This.

'$init'(This, TagHelperFactoryInterface) ->
        'TransformInfoTag':'$init'(This, TagHelperFactoryInterface),
        init_fields(This),
        case (fun(Target_N66155) -> (erlang:get({Target_N66155, '$class'})):contains(Target_N66155, erlang:get({'LogConfigTypeFactory':getInstance(), 'JSPTAG'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
            true ->
            (fun(Target_N66214) -> (erlang:get({Target_N66214, '$class'})):putF(Target_N66214, erlang:get({erlang:get({This, commonStrings}), 'START'}), This, erlang:get({erlang:get({This, commonStrings}), 'CONSTRUCTOR'})) end)(erlang:get({This, logUtil}));
            false -> ok
        end.

% throws Exception
view(This) ->
        try
        try
            Result = (fun(Target_N66345) -> (erlang:get({Target_N66345, '$class'})):invoke(Target_N66345, (erlang:get({This, '$class'})):getHelper(This), undefined) end)((fun(Target_N66352) -> (erlang:get({Target_N66352, '$class'})):getMethod(Target_N66352, "view", undefined) end)(erlang:get({(erlang:get({This, '$class'})):getHelper(This), '$class'}))),
            throw({'$return', Result})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N66459) -> (erlang:get({Target_N66459, '$class'})):contains(Target_N66459, erlang:get({'LogConfigTypeFactory':getInstance(), 'JSPTAGERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N66518) -> (erlang:get({Target_N66518, '$class'})):put(Target_N66518, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, "view()", E) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            erlang:error(E)
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

% throws JspTagException
doStartTag(This) ->
        try
        try
            case (fun(Target_N66664) -> (erlang:get({Target_N66664, '$class'})):contains(Target_N66664, erlang:get({'LogConfigTypeFactory':getInstance(), 'JSPTAG'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N66723) -> (erlang:get({Target_N66723, '$class'})):putF(Target_N66723, allbinary_java:string_concat(["Creating with: \n", (fun(Target_N66751) -> (erlang:get({Target_N66751, '$class'})):toString(Target_N66751) end)((erlang:get({This, '$class'})):getPropertiesHashMap(This))]), This, erlang:get({erlang:get({This, tagStrings}), 'DO_START_TAG'})) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            case (fun(Target_N66799) -> (erlang:get({Target_N66799, '$class'})):contains(Target_N66799, erlang:get({'LogConfigTypeFactory':getInstance(), 'JSPTAG'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                StringBuffer = 'StringMaker':new(),
                (erlang:get({StringBuffer, '$class'})):append(StringBuffer, "ViewTag Start For: "),
                (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (erlang:get({This, '$class'})):getName(This)),
                (erlang:get({StringBuffer, '$class'})):append(StringBuffer, "\nViewFile: "),
                (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (erlang:get({This, '$class'})):getObjectFile(This)),
                (fun(Target_N67019) -> (erlang:get({Target_N67019, '$class'})):putF(Target_N67019, (erlang:get({StringBuffer, '$class'})):toString(StringBuffer), This, erlang:get({erlang:get({This, tagStrings}), 'DO_START_TAG'})) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            (erlang:get({This, '$class'})):setHelper(This),
            (fun(Target_N67098) -> (erlang:get({Target_N67098, '$class'})):print(Target_N67098, (erlang:get({This, '$class'})):view(This)) end)((fun(Target_N67105) -> (erlang:get({Target_N67105, '$class'})):getOut(Target_N67105) end)(erlang:get({This, pageContext}))),
            case (fun(Target_N67140) -> (erlang:get({Target_N67140, '$class'})):contains(Target_N67140, erlang:get({'LogConfigTypeFactory':getInstance(), 'JSPTAG'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N67199) -> (erlang:get({Target_N67199, '$class'})):putF(Target_N67199, "Tag End", This, erlang:get({erlang:get({This, tagStrings}), 'DO_START_TAG'})) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            throw({'$return', erlang:get(allbinary_java:static_key('TransformInfoTag', 'SKIP_BODY'))})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            'AbResponseHandler':sendJspTagLicensingRedirect(erlang:get({This, pageContext}), E),
            throw({'$return', erlang:get(allbinary_java:static_key('TransformInfoTag', 'SKIP_BODY'))})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

