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
% package admin.tags
% import java.util.HashMap
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import javax.servlet.jsp.JspTagException
% import javax.servlet.jsp.tagext.Tag
% import admin.taghelpers.MultipartRequestParamForwardHelper
% import org.allbinary.logic.StdUtil
% import org.allbinary.logic.communication.http.request.AbResponseHandler
% import org.allbinary.logic.system.security.licensing.LicensingException
% import tags.CustomTagSupport
% import tags.HelperTag

-module('MultipartRequestParamForwardTag').
-allbinary_package('admin.tags').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['CustomTagSupport']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('CustomTagSupport', Function, Arguments).

init_fields(This) ->
    allbinary_java:init_field(This, page, undefined),
    allbinary_java:init_field(This, command, undefined),
    allbinary_java:init_field(This, paramVector, undefined),
    ok.

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    'CustomTagSupport':'$init'(This),
    init_fields(This).


setPage(This, Page) when (is_list(Page) orelse Page =:= undefined) ->
        erlang:put({This, page}, Page);
setPage(This, Argument1) ->
    'CustomTagSupport':setPage(This, Argument1).

setCommand(This, Command) when (is_list(Command) orelse Command =:= undefined) ->
        erlang:put({This, command}, Command);
setCommand(This, Argument1) ->
    'CustomTagSupport':setCommand(This, Argument1).

setParamVector(This, ParamVector) ->
        erlang:put({This, paramVector}, ParamVector).

% throws JspTagException
doStartTag(This) ->
        try
        try
            ParentTag = (erlang:get({This, '$class'})):getParent(This),
            (fun(Target_N66254) -> (erlang:get({Target_N66254, '$class'})):isValid(Target_N66254, This, ParentTag) end)('ParentInventoryTagHelper':getInstance()),
            HashMap = (fun(Target_N66304) -> (erlang:get({Target_N66304, '$class'})):createHashMap(Target_N66304) end)('StdUtil':getInstance()),
            (erlang:get({HashMap, '$class'})):put(HashMap, erlang:get(allbinary_java:static_key('AbTagData', 'PARENT')), ParentTag),
            MultipartRequestParamForwardHelper = 'MultipartRequestParamForwardHelper':new(ParentTag, erlang:get({This, page}), erlang:get({This, command}), erlang:get({This, paramVector}), erlang:get({This, pageContext})),
            (erlang:get({MultipartRequestParamForwardHelper, '$class'})):forward(MultipartRequestParamForwardHelper),
            throw({'$return', erlang:get(allbinary_java:static_key('Tag', 'SKIP_BODY'))})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            'AbResponseHandler':sendJspTagLicensingRedirect(erlang:get({This, pageContext}), E),
            throw({'$return', erlang:get(allbinary_java:static_key('Tag', 'SKIP_BODY'))})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

