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
% package org.allbinary.business.user.role

-module('BasicUserRoleFactory').
-allbinary_package('org.allbinary.business.user.role').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, instance}, 'BasicUserRoleFactory':new()),
    ok.

init_fields(This) ->
    erlang:put({This, 'INACTIVITYTIMEOUT'}, 360000000),
    erlang:put({This, 'CUSTOMERTIMEOUT'}, 360000000),
    erlang:put({This, 'CUSTOMERMAXSESSIONTIME'}, 360000000),
    erlang:put({This, 'MAXSESSIONTIME'}, 360000000),
    erlang:put({This, 'INSTALLER'}, 'BasicUserRole':new("Installer", 16, erlang:get({This, 'MAXSESSIONTIME'}), erlang:get({This, 'INACTIVITYTIMEOUT'}))),
    erlang:put({This, 'ADMINISTRATOR'}, 'BasicUserRole':new("Administrator", 0, erlang:get({This, 'MAXSESSIONTIME'}), erlang:get({This, 'INACTIVITYTIMEOUT'}))),
    erlang:put({This, 'CUSTOMER'}, 'BasicUserRole':new("CustomerUser", "Customer User", 1, erlang:get({This, 'CUSTOMERTIMEOUT'}), erlang:get({This, 'CUSTOMERMAXSESSIONTIME'}))),
    erlang:put({This, 'SUBSCRIBERCUSTOMER'}, 'BasicUserRole':new("SubscriberUser", "Subscriber User", 2, erlang:get({This, 'CUSTOMERTIMEOUT'}), erlang:get({This, 'CUSTOMERMAXSESSIONTIME'}))),
    erlang:put({This, 'WHOLESALECUSTOMER'}, 'BasicUserRole':new("WholesaleUser", "Wholesale User", 3, erlang:get({This, 'CUSTOMERTIMEOUT'}), erlang:get({This, 'CUSTOMERMAXSESSIONTIME'}))),
    erlang:put({This, 'STOREMANAGER'}, 'BasicUserRole':new("StoreManager", "Store Manager", 4, erlang:get({This, 'MAXSESSIONTIME'}), erlang:get({This, 'INACTIVITYTIMEOUT'}))),
    erlang:put({This, 'PRODUCTMANAGER'}, 'BasicUserRole':new("ProductManager", "Product Manager", 5, erlang:get({This, 'MAXSESSIONTIME'}), erlang:get({This, 'INACTIVITYTIMEOUT'}))),
    erlang:put({This, 'CUSTOMERMANAGER'}, 'BasicUserRole':new("UserManager", "User Manager", 6, erlang:get({This, 'MAXSESSIONTIME'}), erlang:get({This, 'INACTIVITYTIMEOUT'}))),
    erlang:put({This, 'PAYMENTMANAGER'}, 'BasicUserRole':new("PaymentManager", "Payment Manager", 7, erlang:get({This, 'MAXSESSIONTIME'}), erlang:get({This, 'INACTIVITYTIMEOUT'}))),
    erlang:put({This, 'ORDERMANAGER'}, 'BasicUserRole':new("OrderManager", "Order Manager", 8, erlang:get({This, 'MAXSESSIONTIME'}), erlang:get({This, 'INACTIVITYTIMEOUT'}))),
    erlang:put({This, 'WEBMANAGER'}, 'BasicUserRole':new("WebManager", "Web Manager", 9, erlang:get({This, 'MAXSESSIONTIME'}), erlang:get({This, 'INACTIVITYTIMEOUT'}))),
    erlang:put({This, 'REVIEWER'}, 'BasicUserRole':new("Reviewer", 10, erlang:get({This, 'MAXSESSIONTIME'}), erlang:get({This, 'INACTIVITYTIMEOUT'}))),
    erlang:put({This, 'SHIPPING'}, 'BasicUserRole':new("Shipping", 11, erlang:get({This, 'MAXSESSIONTIME'}), erlang:get({This, 'INACTIVITYTIMEOUT'}))),
    erlang:put({This, 'ADJUSTER'}, 'BasicUserRole':new("Adjuster", 12, erlang:get({This, 'MAXSESSIONTIME'}), erlang:get({This, 'INACTIVITYTIMEOUT'}))),
    erlang:put({This, 'WORKFLOWEDITOR'}, 'BasicUserRole':new("WorkFlowEditor", "WorkFlow Editor", 13, erlang:get({This, 'MAXSESSIONTIME'}), erlang:get({This, 'INACTIVITYTIMEOUT'}))),
    erlang:put({This, 'WIZARD'}, 'BasicUserRole':new("WizardUser", "Wizard User", 14, erlang:get({This, 'MAXSESSIONTIME'}), erlang:get({This, 'INACTIVITYTIMEOUT'}))),
    erlang:put({This, 'VIEWEDITOR'}, 'BasicUserRole':new("ViewEditor", "View Editor", 15, erlang:get({This, 'MAXSESSIONTIME'}), erlang:get({This, 'INACTIVITYTIMEOUT'}))),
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
        erlang:get(allbinary_java:static_key('BasicUserRoleFactory', instance)).

