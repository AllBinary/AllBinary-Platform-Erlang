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
% import admin.taghelpers.DownloadItemsHelperFactory
% import admin.taghelpers.DownloadItemsRequestHelperFactory
% import org.allbinary.logic.communication.http.request.AbResponseHandler
% import org.allbinary.globals.GLOBALS2

-module('DownloadItemsTag').
-allbinary_package('admin.tags').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['TableTag']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('TableTag', Function, Arguments).

init_fields(This) ->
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
        (erlang:get({This, '$class'})):setTagHelperFactory(This, 'DownloadItemsHelperFactory':new()),
        (erlang:get({This, '$class'})):setTagRequestHelperFactory(This, 'DownloadItemsRequestHelperFactory':new()).

% throws JspTagException
doStartTag(This) ->
        try
        try
            case (erlang:get({This, '$class'})):isEnabled(This) of
                true ->
                case ((erlang:get({This, '$class'})):getCommand(This) =/= undefined) of
                    true ->
                    case (((((fun(Target_N65907) -> (erlang:get({Target_N65907, '$class'})):compareTo(Target_N65907, erlang:get(allbinary_java:static_key('GLOBALS2', 'BACKUP'))) end)((erlang:get({This, '$class'})):getCommand(This)) =/= 0) andalso ((fun(Target_N65954) -> (erlang:get({Target_N65954, '$class'})):compareTo(Target_N65954, erlang:get(allbinary_java:static_key('GLOBALS2', 'RESTORE'))) end)((erlang:get({This, '$class'})):getCommand(This)) =/= 0)) andalso ((fun(Target_N66002) -> (erlang:get({Target_N66002, '$class'})):compareTo(Target_N66002, erlang:get({erlang:get({This, commonStrings}), 'CREATE'})) end)((erlang:get({This, '$class'})):getCommand(This)) =/= 0)) andalso ((fun(Target_N66053) -> (erlang:get({Target_N66053, '$class'})):compareTo(Target_N66053, erlang:get({erlang:get({This, commonStrings}), 'DROP'})) end)((erlang:get({This, '$class'})):getCommand(This)) =/= 0)) of
                        true ->
                        ParentTag = (erlang:get({This, '$class'})):getParent(This),
                        (fun(Target_N66146) -> (erlang:get({Target_N66146, '$class'})):isValid(Target_N66146, This, ParentTag) end)('ParentInventoryTagHelper':getInstance()),
                        (fun(Target_N66188) -> (erlang:get({Target_N66188, '$class'})):put(Target_N66188, erlang:get(allbinary_java:static_key('AbTagData', 'PARENT')), ParentTag) end)((erlang:get({This, '$class'})):getPropertiesHashMap(This));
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

