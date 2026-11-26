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
% import javax.servlet.jsp.JspTagException
% import javax.servlet.jsp.tagext.Tag
% import admin.taghelpers.InventoryHelperFactory
% import admin.taghelpers.InventoryRequestHelperFactory
% import org.allbinary.business.context.modules.storefront.StoreFrontData
% import org.allbinary.logic.communication.http.request.AbResponseHandler
% import org.allbinary.globals.GLOBALS2

-module('InventoryTag').
-allbinary_package('admin.tags').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['TableTag']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('TableTag', Function, Arguments).

init_fields(This) ->
    allbinary_java:init_field(This, storeName, undefined),
    ok.


new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
        'TableTag':'$init'(This),
        init_fields(This),
        (erlang:get({This, '$class'})):setTagHelperFactory(This, 'InventoryHelperFactory':new()),
        (erlang:get({This, '$class'})):setTagRequestHelperFactory(This, 'InventoryRequestHelperFactory':new()).

setStoreName(This, Value) when (is_list(Value) orelse Value =:= undefined) ->
        erlang:put({This, storeName}, Value);
setStoreName(This, Argument1) ->
    'TableTag':setStoreName(This, Argument1).

% throws JspTagException
doStartTag(This) ->
        try
        try
            case (erlang:get({This, '$class'})):isEnabled(This) of
                true ->
                case ((erlang:get({This, '$class'})):getCommand(This) =/= undefined) of
                    true ->
                    case (((((fun(Target_N66054) -> (erlang:get({Target_N66054, '$class'})):compareTo(Target_N66054, erlang:get(allbinary_java:static_key('GLOBALS2', 'BACKUP'))) end)((erlang:get({This, '$class'})):getCommand(This)) =/= 0) andalso ((fun(Target_N66101) -> (erlang:get({Target_N66101, '$class'})):compareTo(Target_N66101, erlang:get(allbinary_java:static_key('GLOBALS2', 'RESTORE'))) end)((erlang:get({This, '$class'})):getCommand(This)) =/= 0)) andalso ((fun(Target_N66149) -> (erlang:get({Target_N66149, '$class'})):compareTo(Target_N66149, erlang:get({erlang:get({This, commonStrings}), 'CREATE'})) end)((erlang:get({This, '$class'})):getCommand(This)) =/= 0)) andalso ((fun(Target_N66200) -> (erlang:get({Target_N66200, '$class'})):compareTo(Target_N66200, erlang:get({erlang:get({This, commonStrings}), 'DROP'})) end)((erlang:get({This, '$class'})):getCommand(This)) =/= 0)) of
                        true ->
                        ParentTag = (erlang:get({This, '$class'})):getParent(This),
                        (fun(Target_N66293) -> (erlang:get({Target_N66293, '$class'})):isValid(Target_N66293, This, ParentTag) end)('ParentInventoryTagHelper':getInstance()),
                        (fun(Target_N66335) -> (erlang:get({Target_N66335, '$class'})):put(Target_N66335, erlang:get(allbinary_java:static_key('AbTagData', 'PARENT')), ParentTag) end)((erlang:get({This, '$class'})):getPropertiesHashMap(This)),
                        (fun(Target_N66385) -> (erlang:get({Target_N66385, '$class'})):put(Target_N66385, erlang:get({'StoreFrontData':getInstance(), 'NAME'}), erlang:get({This, storeName})) end)((erlang:get({This, '$class'})):getPropertiesHashMap(This));
                        false -> ok
                    end,
                    throw({'$return', 'TableTag':doStartTag(This)});
                    false -> ok
                end;
                false -> ok
            end,
            throw({'$return', erlang:get(allbinary_java:static_key('TableTag', 'SKIP_BODY'))})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            'AbResponseHandler':sendJspTagRedirect(erlang:get({This, pageContext}), E),
            throw({'$return', erlang:get(allbinary_java:static_key('TableTag', 'SKIP_BODY'))})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

