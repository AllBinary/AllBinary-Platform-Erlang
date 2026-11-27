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
% package admin.taghelpers
% import org.allbinary.logic.communication.http.request.RequestMapInterface
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.logic.visual.transform.TransformInterface
% import taghelpers.ValidationViewHelper
% import tags.HelperTag
% import views.admin.inventory.InventoryItemView
% import views.admin.inventory.download.DownloadableInventoryItemView

-module('InventoryItemViewParentTagHelper').
-allbinary_package('admin.taghelpers').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, instance}, 'InventoryItemViewParentTagHelper':new()),
    ok.

init_fields(This) ->
    ok.

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This).


getInstance() ->
        erlang:get(allbinary_java:static_key('InventoryItemViewParentTagHelper', instance)).

% throws Exception
getInventoryItemView(This, InventoryTag) ->
        try
        case (InventoryTag =/= undefined) of
            true ->
            (erlang:get({This, '$class'})):checkForValidationViewHelper(This, (erlang:get({InventoryTag, '$class'})):getHelper(InventoryTag)),
            ValidationViewHelper = (erlang:get({InventoryTag, '$class'})):getHelper(InventoryTag),
            ViewObject = (erlang:get({ValidationViewHelper, '$class'})):getViewObject(ValidationViewHelper),
            case ((erlang:get({ViewObject, '$class'})):getTypeId(ViewObject) =/= erlang:get(allbinary_java:static_key('InventoryItemView', 'TYPE_ID'))) of
                true ->
                StringBuffer = 'StringMaker':new(),
                (erlang:get({StringBuffer, '$class'})):append(StringBuffer, "Must have "),
                (erlang:get({StringBuffer, '$class'})):append(StringBuffer, "InventoryItemView and not: "),
                (erlang:get({StringBuffer, '$class'})):append(StringBuffer, 'Class':getName(erlang:get({(erlang:get({InventoryTag, '$class'})):getHelper(InventoryTag), '$class'}))),
                erlang:error({'Exception', (erlang:get({StringBuffer, '$class'})):toString(StringBuffer)});
                false -> ok
            end,
            throw({'$return', ViewObject});
            false ->
            erlang:error({'Exception', "Must have parent tag."})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

% throws Exception
getDownloadableInventoryItemView(This, InventoryTag) ->
        try
        case (InventoryTag =/= undefined) of
            true ->
            (erlang:get({This, '$class'})):checkForValidationViewHelper(This, (erlang:get({InventoryTag, '$class'})):getHelper(InventoryTag)),
            ValidationViewHelper = (erlang:get({InventoryTag, '$class'})):getHelper(InventoryTag),
            ViewObject = (erlang:get({ValidationViewHelper, '$class'})):getViewObject(ValidationViewHelper),
            case ((erlang:get({ViewObject, '$class'})):getTypeId(ViewObject) =/= erlang:get(allbinary_java:static_key('DownloadableInventoryItemView', 'TYPE_ID'))) of
                true ->
                StringBuffer = 'StringMaker':new(),
                (erlang:get({StringBuffer, '$class'})):append(StringBuffer, "Must have "),
                (erlang:get({StringBuffer, '$class'})):append(StringBuffer, "DownloadableInventoryItemView and not: "),
                (erlang:get({StringBuffer, '$class'})):append(StringBuffer, 'Class':getName(erlang:get({(erlang:get({InventoryTag, '$class'})):getHelper(InventoryTag), '$class'}))),
                erlang:error({'Exception', (erlang:get({StringBuffer, '$class'})):toString(StringBuffer)});
                false -> ok
            end,
            throw({'$return', ViewObject});
            false ->
            erlang:error({'Exception', "Must have parent tag."})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

% throws Exception
getRequestMapInterface(This, InventoryTag) ->
        try
        case (InventoryTag =/= undefined) of
            true ->
            (erlang:get({This, '$class'})):checkForValidationViewHelper(This, (erlang:get({InventoryTag, '$class'})):getHelper(InventoryTag)),
            ValidationViewHelper = (erlang:get({InventoryTag, '$class'})):getHelper(InventoryTag),
            ViewObject = (erlang:get({ValidationViewHelper, '$class'})):getViewObject(ValidationViewHelper),
            case (((erlang:get({ViewObject, '$class'})):getTypeId(ViewObject) =/= erlang:get(allbinary_java:static_key('InventoryItemView', 'TYPE_ID'))) andalso ((erlang:get({ViewObject, '$class'})):getTypeId(ViewObject) =/= erlang:get(allbinary_java:static_key('DownloadableInventoryItemView', 'TYPE_ID')))) of
                true ->
                StringBuffer = 'StringMaker':new(),
                (erlang:get({StringBuffer, '$class'})):append(StringBuffer, "Must have "),
                (erlang:get({StringBuffer, '$class'})):append(StringBuffer, "specific TYPE_ID and not: "),
                (erlang:get({StringBuffer, '$class'})):append(StringBuffer, 'Class':getName(erlang:get({(erlang:get({InventoryTag, '$class'})):getHelper(InventoryTag), '$class'}))),
                erlang:error({'Exception', (erlang:get({StringBuffer, '$class'})):toString(StringBuffer)});
                false -> ok
            end,
            throw({'$return', ViewObject});
            false ->
            erlang:error({'Exception', "Must have parent tag."})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

% throws Exception
checkForValidationViewHelper(This, HelperObject) ->
        case (not allbinary_java:instance_of(HelperObject, 'ValidationViewHelper')) of
            true ->
            StringBuffer = 'StringMaker':new(),
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, "Must have "),
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, "ValidationViewHelper"),
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, "and not: "),
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, 'Class':getName(erlang:get({HelperObject, '$class'}))),
            erlang:error({'Exception', (erlang:get({StringBuffer, '$class'})):toString(StringBuffer)});
            false -> ok
        end.

