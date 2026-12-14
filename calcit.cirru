
{}
  :about "|Machine-generated snapshot. Do not edit directly — changes will be overwritten. Use `calcit query` to inspect and `calcit edit`/`calcit tree` to modify. Run `calcit docs agents --contract` before mutations; use `--full` for first orientation or changed contract digest. Manual edits must follow format and schema conventions, then run `calcit edit format`."
  :package |app
  :entries $ {} $ :default
    {} (:description |) (:init-fn 'app.main/main!) (:mode :js) (:reload-fn 'app.main/reload!) (:target :browser)
      :feature-policy $ {}
      :modules $ [] |respo.calcit/ |respo-ui.calcit/ |alerts.calcit/ |respo-feather.calcit/
      :type-slots $ {} $ :dispatch-op 'app.schema/Op
  :files $ {}
    'app.comp.container $ %{} 'FileEntry
      :defs $ {}
        'comp-container $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defcomp comp-container (store)
            let
                router $ :router store
                group-id-option $ :group-id router
                states $ :states store
                groups $ :groups store
              div
                {} $ :class-name $ str-spaced css/fullscreen css/global css/row style-root
                comp-margin
                if (:show-sidebar? store)
                  respo.schema/RenderNode :component $ comp-sidebar (>> states :group) groups group-id-option
                  respo.schema/RenderNode :element $ div
                    {} $ :class-name style-collapsed-sidebar
                    comp-icon :sidebar
                      {} (:font-size 16)
                        :color $ hsl 0 0 80
                        :cursor :pointer
                      fn (_e d!)
                        hint-fn $ Fn respo.schema/RespoEvent
                          Fn app.schema/Op (-> Unit) (:features :io :state)
                          -> Unit
                          :features :io :state
                        d! $ app.schema/Op :show-sidebar
                        , &unit
                div $ {} $ :class-name style-divider
                div
                  {} $ :class-name $ str-spaced css/expand style-main-panel
                  match (:name router)
                    :table $ match group-id-option
                      (:some group-id)
                        match (get groups group-id)
                          (:some group)
                            respo.schema/RenderNode :component $ comp-todolist (>> states group-id) group
                          (:none)
                            respo.schema/RenderNode :component $ comp-placeholder
                      (:none)
                        respo.schema/RenderNode :component $ comp-placeholder
                    _ $ respo.schema/RenderNode :element $ div ({}) (<> |router-not-matching-a-page)
                comp-margin
                if dev?
                  Some $ comp-inspect |Store store $ {} (:bottom 0)
                  , None
          :examples $ []
          :schema $ quote $ Fn app.schema/Store (-> respo.schema/Component) (:features :io :js-ffi :state)
        'comp-margin $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defcomp comp-margin ()
            div $ {} $ :class-name style-margin
          :examples $ []
          :schema $ quote $ Fn (-> respo.schema/Component)
        'comp-placeholder $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defcomp comp-placeholder ()
            div
              {} $ :class-name style-placeholder
              <> |Select-a-group?
          :examples $ []
          :schema $ quote $ Fn (-> respo.schema/Component)
        'style-collapsed-sidebar $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defstyle style-collapsed-sidebar
            {} $ |& $ {} (:padding "|24px 8px") (:width |56px) (:display |flex) (:justify-content |center) (:transition-duration |200ms)
          :examples $ []
          :schema $ quote String
        'style-divider $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defstyle style-divider
            {} $ |& $ {} (:width 1)
              :background-color $ hsl 220 16 90
          :examples $ []
          :schema $ quote String
        'style-main-panel $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defstyle style-main-panel
            {} $ |& $ {} (:max-width |860px) (:flex-basis |640px) (:background-color |#ffffff) (:border-radius |12px) (:box-shadow "|0 2px 12px rgba(5, 5, 5, 0.06)") (:margin "|16px 0") (:overflow |hidden)
          :examples $ []
          :schema $ quote String
        'style-margin $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defstyle style-margin
            {} $ |& $ {} (:flex 1) (:flex-basis |12px)
          :examples $ []
          :schema $ quote String
        'style-placeholder $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defstyle style-placeholder
            {} $ |& $ {} (:width |100%) (:height |100%)
              :background-color $ hsl 220 30 98
              :display |flex
              :justify-content |center
              :align-items |center
              :color $ hsl 215 15 65
              :font-size 40
              :font-weight 400
              :font-family ui/font-fancy
          :examples $ []
          :schema $ quote String
        'style-root $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defstyle style-root
            {} $ |& $ {} (:background-color |#f5f7fa) (:min-height |100vh)
          :examples $ []
          :schema $ quote String
      :ns $ %{} 'NsEntry (:doc |)
        :code $ quote $ ns app.comp.container
          :require
            respo-ui.core :refer $ hsl
            respo.core :refer $ defcomp >> <> div textarea span
            respo.comp.inspect :refer $ comp-inspect
            app.comp.sidebar :refer $ comp-sidebar
            app.comp.todolist :refer $ comp-todolist
            respo-ui.core :as ui
            feather.core :refer $ comp-icon
            app.config :refer $ dev?
            respo-ui.css :as css
            respo.css :refer $ defstyle
    'app.comp.group-line $ %{} 'FileEntry
      :defs $ {}
        'comp-group-line $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defcomp comp-group-line (group index selected?)
            let
                todo-size $ .len $ .filter-kv (:tasks group)
                  fn (_id task)
                    hint-fn $ Fn String app.schema/Task $ -> Bool
                    not $ :done task
              div
                {} (:class-name style-group-base)
                  :style $ style-group index selected? $ > todo-size 0
                  :on-click $ fn (_e d!)
                    hint-fn $ Fn respo.schema/RespoEvent
                      Fn app.schema/Op (-> Unit) (:features :io :state)
                      -> Unit
                      :features :io :state
                    d! $ app.schema/Op :set-router $ Some (:id group)
                    , &unit
                <> (str todo-size)
                  {} $ :class-name style-small-hint
                space-x 8
                span $ {}
                  :inner-text $ :text group
                  :class-name style-input
                  :on-input $ fn (e d!)
                    hint-fn $ Fn respo.schema/RespoEvent
                      Fn app.schema/Op (-> Unit) (:features :io :state)
                      -> Unit
                      :features :io :state
                    d! $ app.schema/Op :update-group (:id group)
                      match
                        try-decode-map-as (:value e) String
                        (:ok s) s
                        (:err _) |
                    , &unit
          :examples $ []
          :schema $ quote $ Fn app.schema/Group Number Bool (-> respo.schema/Component) (:features :js-ffi)
        'style-group $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn style-group (index selected? todo?)
            {}
              :top $ str
                + 8 $ * 40 index
                , |px
              :background-color $ if selected? (hsl 200 20 94) |transparent
              :color $ if todo? (hsl 0 0 20) (hsl 0 0 70)
          :examples $ []
          :schema $ quote $ Fn Number Bool Bool
            -> $ Map Tag String
        'style-group-base $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defstyle style-group-base
            {} $ |& $ {} (:padding "|0px 12px") (:line-height |40px) (:cursor |pointer) (:position |absolute) (:width |100%) (:transition-duration |220ms) (:display |flex) (:align-items |center) (:border-radius |8px)
          :examples $ []
          :schema $ quote String
        'style-input $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defstyle style-input
            {} $ |& $ {} (:border |none) (:flex 1) (:outline |none) (:font-size 15) (:line-height 2) (:background-color |transparent)
          :examples $ []
          :schema $ quote String
        'style-small-hint $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defstyle style-small-hint
            {} $ |& $ {} (:font-size |12px) (:color |#8c8c8c) (:pointer-events |none) (:min-width |20px)
          :examples $ []
          :schema $ quote String
      :ns $ %{} 'NsEntry (:doc |)
        :code $ quote $ ns app.comp.group-line
          :require
            respo.core :refer $ defcomp >> <> div span input
            respo-ui.core :refer $ hsl
            respo.comp.space :refer $ space-x
            respo-ui.core :as ui
            feather.core :refer $ comp-i comp-icon
            respo-alerts.core :refer $ comp-prompt comp-confirm
            respo.css :refer $ defstyle
            respo-ui.css :as css
    'app.comp.sidebar $ %{} 'FileEntry
      :defs $ {}
        'by-newest-group $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn by-newest-group (a b)
            let[] (_aid ag) a $ let[] (_bid bg) b $ &compare (:touched-time bg) (:touched-time ag)
          :examples $ []
          :schema $ quote $ Fn (Tuple String app.schema/Group) (Tuple String app.schema/Group) (-> Number)
        'comp-sidebar $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defcomp comp-sidebar (states groups selected-group)
            let
                add-plugin $ respo-alerts.core/use-prompt-with (>> states :add) ({}) app.schema/alert-state-op
              div
                {} $ :class-name style-sidebar
                div
                  {} $ :class-name css/row-parted
                  div
                    {} $ :class-name css/row-middle
                    comp-icon :plus
                      {} (:font-size 20)
                        :color $ hsl 0 0 80
                        :cursor :pointer
                      fn (_e d!)
                        hint-fn $ Fn respo.schema/RespoEvent
                          Fn app.schema/Op (-> Unit) (:features :io :state)
                          -> Unit
                          :features :io :state
                        .show add-plugin d! $ fn (result)
                          hint-fn $ Fn String $ -> Unit
                          if
                            not $ .blank? result
                            d! $ app.schema/Op :add-group result
                          , &unit
                        , &unit
                    space-x 16
                    comp-icon :sidebar
                      {} (:font-size 16)
                        :color $ hsl 0 0 80
                        :cursor :pointer
                      fn (_e d!)
                        hint-fn $ Fn respo.schema/RespoEvent
                          Fn app.schema/Op (-> Unit) (:features :io :state)
                          -> Unit
                          :features :io :state
                        d! $ app.schema/Op :hide-sidebar
                        , &unit
                div
                  {} (:class-name style-body)
                    :on-click $ fn (_e d!)
                      hint-fn $ Fn respo.schema/RespoEvent
                        Fn app.schema/Op (-> Unit) (:features :io :state)
                        -> Unit
                        :features :io :state
                      d! $ app.schema/Op :set-router None
                      , &unit
                  if (empty? groups)
                    div
                      {} $ :class-name css/center
                      <> "|Add a group to start" $ {} $ :class-name style-empty-hint
                    respo.core/keyed->
                      {} (:class-name style-box-base)
                        :style $ style-box $ .len groups
                      -> groups (.to-list) (sort by-newest-group)
                        map-indexed $ fn (index entry)
                          hint-fn $ Fn Number (Tuple String app.schema/Group) (-> respo.schema/ChildPair)
                          let[] (entry-id group) entry $ let
                              selected? $ = selected-group $ Some (:id group)
                            respo.core/keyed-component entry-id $ comp-group-line group index selected?
                .render add-plugin
          :examples $ []
          :schema $ quote $ Fn respo.schema/States (Map String app.schema/Group) (Option String) (-> respo.schema/Component) (:features :io :js-ffi :state)
        'style-body $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defstyle style-body
            {} $ |& $ {} (:flex |1)
              :background-color $ hsl 0 0 0
              :position |relative
              :overflow |auto
              :padding-top |8px
          :examples $ []
          :schema $ quote String
        'style-box $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn style-box (n)
            {} $ :height $ str
              + 80 $ * n 40
              , |px
          :examples $ []
          :schema $ quote $ Fn Number
            -> $ Map Tag String
        'style-box-base $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defstyle style-box-base
            {} $ |& $ {} (:width |100%) (:position |relative)
          :examples $ []
          :schema $ quote String
        'style-empty-hint $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defstyle style-empty-hint
            {} $ |& $ {} (:font-family ui/font-fancy) (:font-style :italic) (:color |#8c8c8c)
          :examples $ []
          :schema $ quote String
        'style-sidebar $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defstyle style-sidebar
            {} $ |& $ {}
              :background-color $ hsl 0 0 100
              :display |flex
              :flex-direction |column
              :height |100%
              :box-shadow "|1px 0 6px rgba(5, 5, 5, 0.06)"
              :padding "|20px 16px"
              :width |280px
              :transition-duration |200ms
          :examples $ []
          :schema $ quote String
      :ns $ %{} 'NsEntry (:doc |)
        :code $ quote $ ns app.comp.sidebar
          :require (respo-ui.core :as ui)
            respo-ui.core :refer $ hsl
            respo.comp.space :refer $ space-x
            respo.core :refer $ defcomp >> <> div span input data-list-> button
            app.comp.group-line :refer $ comp-group-line
            respo-alerts.core :refer $ use-prompt
            feather.core :refer $ comp-i comp-icon
            respo-ui.css :as css
            respo.css :refer $ defstyle
    'app.comp.task $ %{} 'FileEntry
      :defs $ {}
        'comp-task $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defcomp comp-task (states task index)
            let
                done? $ :done task
                remove-plugin $ respo-alerts.core/use-confirm-with (>> states :remove) ({}) app.schema/alert-state-op
              create-element :section
                {}
                  :class-name $ str-spaced css/row-middle style-task-base
                  :style $ style-task-offset index
                comp-icon :check
                  merge (style-done done?)
                    {} (:font-size |20px) (:cursor |pointer)
                  fn (_e d!)
                    hint-fn $ Fn respo.schema/RespoEvent
                      Fn app.schema/Op (-> Unit) (:features :io :state)
                      -> Unit
                      :features :io :state
                    d! $ app.schema/Op :toggle-task (:group-id task) (:id task)
                    , &unit
                input $ {}
                  :value $ :text task
                  :class-name $ str-spaced |task-input style-input
                  :on-input $ fn (e d!)
                    hint-fn $ Fn respo.schema/RespoEvent
                      Fn app.schema/Op (-> Unit) (:features :io :state)
                      -> Unit
                      :features :io :state
                    d! $ app.schema/Op :update-task (:group-id task) (:id task)
                      match
                        try-decode-map-as (:value e) String
                        (:ok s) s
                        (:err _) |
                    , &unit
                comp-icon :arrow-up
                  {} (:font-size 14)
                    :color $ hsl 150 50 80
                    :cursor :pointer
                  fn (_e d!)
                    hint-fn $ Fn respo.schema/RespoEvent
                      Fn app.schema/Op (-> Unit) (:features :io :state)
                      -> Unit
                      :features :io :state
                    d! $ app.schema/Op :touch-task (:group-id task) (:id task)
                    , &unit
                space-x 8
                comp-icon :x
                  {} (:font-size 14)
                    :color $ hsl 0 100 70
                    :cursor :pointer
                  fn (_e d!)
                    hint-fn $ Fn respo.schema/RespoEvent
                      Fn app.schema/Op (-> Unit) (:features :io :state)
                      -> Unit
                      :features :io :state
                    .show remove-plugin d! $ fn ()
                      hint-fn $ Fn $ -> Unit
                      d! $ app.schema/Op :rm-task (:group-id task) (:id task)
                    , &unit
                .render remove-plugin
          :examples $ []
          :schema $ quote $ Fn respo.schema/States app.schema/Task Number (-> respo.schema/Component) (:features :io :js-ffi :state)
        'style-done $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn style-done (done?)
            {} $ :color $ if done? (hsl 100 20 60) (hsl 20 90 80)
          :examples $ []
          :schema $ quote $ Fn Bool
            -> $ Map Tag String
        'style-input $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defstyle style-input
            {} $ |& $ {} (:outline |none) (:border "|1px solid #d9d9d9") (:padding "|0px 10px") (:line-height |32px) (:font-size |15px) (:flex |1) (:margin "|0 8px") (:border-radius |8px) (:background-color |#ffffff)
          :examples $ []
          :schema $ quote String
        'style-task-base $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defstyle style-task-base
            {} $ |& $ {} (:display |flex) (:position |absolute) (:width |100%) (:transition-duration |200ms) (:padding "|2px 4px")
          :examples $ []
          :schema $ quote String
        'style-task-offset $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn style-task-offset (index)
            {} $ :top $ str
              + 8 $ * index 40
              , |px
          :examples $ []
          :schema $ quote $ Fn Number
            -> $ Map Tag String
      :ns $ %{} 'NsEntry (:doc |)
        :code $ quote $ ns app.comp.task
          :require
            respo-ui.core :refer $ hsl
            respo-ui.core :as ui
            respo.core :refer $ defcomp >> <> input div create-element
            feather.core :refer $ comp-i comp-icon
            respo-alerts.core :refer $ use-confirm
            respo.comp.space :refer $ space-x
            respo.css :refer $ defstyle
            respo-ui.css :as css
    'app.comp.todolist $ %{} 'FileEntry
      :defs $ {}
        'TodoViewField $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defunion TodoViewField String Bool
          :examples $ []
          :schema $ quote UnionDef
        'by-touch-time $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn by-touch-time (a b)
            let[] (_aid at) a $ let[] (_bid bt) b $ &compare (:touched-time bt) (:touched-time at)
          :examples $ []
          :schema $ quote $ Fn (Tuple String app.schema/Task) (Tuple String app.schema/Task) (-> Number)
        'comp-group-banner $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defcomp comp-group-banner (states group)
            let
                edit-plugin $ respo-alerts.core/use-prompt-with (>> states :edit)
                  {} $ :initial $ :text group
                  , app.schema/alert-state-op
                add-plugin $ respo-alerts.core/use-prompt-with (>> states :add) ({}) app.schema/alert-state-op
                remove-plugin $ respo-alerts.core/use-confirm-with (>> states :remove) ({}) app.schema/alert-state-op
              div
                {} $ :class-name css/row-parted
                div
                  {} $ :class-name css/row-middle
                  <> (:text group)
                    {} (:font-size 20) (:font-family ui/font-fancy)
                  space-x 8
                  span
                    {} $ :on-click $ fn (_e d!)
                      hint-fn $ Fn respo.schema/RespoEvent
                        Fn app.schema/Op (-> Unit) (:features :io :state)
                        -> Unit
                        :features :io :state
                      .show edit-plugin d! $ fn (result)
                        hint-fn $ Fn String $ -> Unit
                        d! $ app.schema/Op :update-group (:id group) result
                        , &unit
                      , &unit
                    comp-i :edit 14 $ hsl 200 80 80
                  space-x 16
                  span
                    {} $ :on-click $ fn (_e d!)
                      hint-fn $ Fn respo.schema/RespoEvent
                        Fn app.schema/Op (-> Unit) (:features :io :state)
                        -> Unit
                        :features :io :state
                      .show add-plugin d! $ fn (result)
                        hint-fn $ Fn String $ -> Unit
                        when-not (.blank? result)
                          d! $ app.schema/Op :add-task (:id group) result
                        , &unit
                      , &unit
                    button $ {} (:class-name css/button) (:inner-text "|Add task")
                div ({})
                  comp-icon :arrow-up
                    {} (:font-size 14)
                      :color $ hsl 200 80 80
                      :cursor |pointer
                    fn (_e d!)
                      hint-fn $ Fn respo.schema/RespoEvent
                        Fn app.schema/Op (-> Unit) (:features :io :state)
                        -> Unit
                        :features :io :state
                      d! $ app.schema/Op :touch-group $ :id group
                      , &unit
                  space-x 8
                  span
                    {} $ :on-click $ fn (_e d!)
                      hint-fn $ Fn respo.schema/RespoEvent
                        Fn app.schema/Op (-> Unit) (:features :io :state)
                        -> Unit
                        :features :io :state
                      .show remove-plugin d! $ fn ()
                        hint-fn $ Fn $ -> Unit
                        d! $ app.schema/Op :rm-group $ :id group
                        d! $ app.schema/Op :set-router None
                      , &unit
                    comp-i :x 14 $ hsl 0 100 70
                .render edit-plugin
                .render add-plugin
                .render remove-plugin
          :examples $ []
          :schema $ quote $ Fn respo.schema/States app.schema/Group (-> respo.schema/Component) (:features :io :js-ffi :state)
        'comp-todolist $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defcomp comp-todolist (states group)
            let
                cursor $ match (get states :cursor)
                  (:some value)
                    match
                      try-decode-map-as value $ List respo.schema/CoordKey
                      (:ok c) c
                      (:err _) ([])
                  (:none) ([])
                tasks $ :tasks group
                fold-done? $ match (get states :data)
                  (:some value)
                    match
                      try-decode-map-as value $ Map Tag app.comp.todolist/TodoViewField
                      (:ok m)
                        match (get m :fold-done?)
                          (:some f)
                            match f
                              (Bool b) b
                              _ true
                          (:none) true
                      (:err _) true
                  (:none) true
                todo-tasks $ .filter-kv tasks $ fn (_id task)
                  hint-fn $ Fn String app.schema/Task $ -> Bool
                  not $ :done task
                done-tasks $ .filter-kv tasks $ fn (_id task)
                  hint-fn $ Fn String app.schema/Task $ -> Bool
                  :done task
                render-task-list $ fn (items)
                  hint-fn $ Fn (Map String app.schema/Task) (-> respo.schema/Element) (:features :io :js-ffi :state)
                  respo.core/keyed->
                    {} (:class-name style-list-base)
                      :style $ style-list-height $ .len items
                    -> items (.to-list) (sort by-touch-time)
                      map-indexed $ fn (idx entry)
                        hint-fn $ Fn Number (Tuple String app.schema/Task) (-> respo.schema/ChildPair)
                        let[] (id task) entry $ respo.core/keyed-component id $ comp-task (>> states id) task idx
              div
                {} $ :class-name style-todolist
                comp-group-banner (>> states :group) group
                space-y 16
                create-element :section
                  {} $ :class-name style-body
                  if (empty? todo-tasks)
                    div ({})
                      <> "|No tasks" $ {} (:font-family ui/font-fancy) (:font-style :italic)
                        :color $ hsl 0 0 80
                    render-task-list todo-tasks
                  if
                    > (.len done-tasks) 0
                    Some $ div
                      {} $ :class-name $ str-spaced css/row-middle style-section
                      <> "|Done tasks" $ {}
                        :color $ hsl 0 0 80
                        :font-size 14
                      space-x 8
                      comp-icon (if fold-done? :eye-off :eye)
                        {} (:font-size 16)
                          :color $ hsl 200 80 80
                          :cursor :pointer
                        fn (_e d!)
                          hint-fn $ Fn respo.schema/RespoEvent
                            Fn app.schema/Op (-> Unit) (:features :io :state)
                            -> Unit
                            :features :io :state
                          d! $ app.schema/Op :states cursor $ {}
                            :draft $ respo.schema/state-value |
                            :fold-done? $ respo.schema/state-value $ not fold-done?
                          , &unit
                    , None
                  if (not fold-done?)
                    Some $ render-task-list done-tasks
                    , None
          :examples $ []
          :schema $ quote $ Fn respo.schema/States app.schema/Group (-> respo.schema/Component) (:features :io :js-ffi :state)
        'style-body $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defstyle style-body
            {} $ |& $ {} (:padding-bottom |120px)
          :examples $ []
          :schema $ quote String
        'style-list-base $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defstyle style-list-base
            {} $ |& $ {} (:display |flex) (:flex-direction |column) (:position |relative)
          :examples $ []
          :schema $ quote String
        'style-list-height $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn style-list-height (size)
            {}
              :height $ str (* 40 size) |px
              :transition-duration |0ms
          :examples $ []
          :schema $ quote $ Fn Number
            -> $ Map Tag String
        'style-section $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defstyle style-section
            {} $ |& $ {} (:margin-top |16px)
          :examples $ []
          :schema $ quote String
        'style-todolist $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defstyle style-todolist
            {} $ |& $ {}
              :background-color $ hsl 0 0 100
              :height |100%
              :box-shadow "|0 2px 8px rgba(5, 5, 5, 0.06)"
              :padding "|20px 24px"
              :overflow :auto
          :examples $ []
          :schema $ quote String
      :ns $ %{} 'NsEntry (:doc |)
        :code $ quote $ ns app.comp.todolist
          :require
            respo-ui.core :refer $ hsl
            respo-ui.core :as ui
            clojure.string :as string
            app.comp.task :refer $ comp-task
            respo.core :refer $ defcomp >> <> div section span header input data-list-> button create-element
            respo.comp.space :refer $ space-x space-y
            respo.comp.inspect :refer $ comp-inspect
            feather.core :refer $ comp-icon comp-i
            respo-alerts.core :refer $ use-prompt use-confirm
            respo.css :refer $ defstyle
            respo-ui.css :as css
    'app.config $ %{} 'FileEntry
      :defs $ {}
        'dev? $ %{} 'CodeEntry (:doc |)
          :code $ quote $ def dev?
            = |dev $ .unwrap-or (get-env |mode) |release
          :examples $ []
          :schema $ quote Bool
        'site $ %{} 'CodeEntry (:doc |)
          :code $ quote $ def site
            {} (:title |Wanderlist) (:icon |http://cdn.tiye.me/logo/respo.png) (:storage-key |wanderlist)
          :examples $ []
          :schema $ quote $ Map Tag String
      :ns $ %{} 'NsEntry (:doc |)
        :code $ quote $ ns app.config
    'app.main $ %{} 'FileEntry
      :defs $ {}
        '*store $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defref *store schema/store
          :examples $ []
          :schema $ quote $ Ref schema/Store (:open :cache)
        'dispatch! $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn dispatch! (op)
            when config/dev? $ js/console.log op
            reset! *store $ updater @*store op (generate-id!)
              decode-map-as (js/Date.now) Number
            , &unit
          :examples $ []
          :schema $ quote $ Fn schema/Op (-> Unit) (:features :io :js-ffi :state)
        'get-mount-target $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn get-mount-target ()
            .unwrap $ respo-browser/query-selector |.app
          :examples $ []
          :schema $ quote $ Fn (-> respo.dom/DomElement) (:features :js-ffi)
        'main! $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn main! ()
            if config/dev? $ calcit.js/load-console-formatter!
            println "|Running mode:" $ if config/dev? |dev |release
            let
                raw $ js/window.localStorage.getItem |wanderlist
              if (js-present? raw)
                match
                  schema/decode-store-text $ decode-map-as raw 'String
                  (:some old-store) (reset! *store old-store)
                  (:none) &unit
                , &unit
            render-app!
            add-watch! *store :rerender $ fn (s p) (render-app!)
            calcit.js/set! js/window.onbeforeunload save-local-storage!
            println "|App started."
          :examples $ []
          :schema $ quote $ Fn (-> Unit) (:features :io :js-ffi :state)
        'mount-target $ %{} 'CodeEntry (:doc |)
          :code $ quote $ def mount-target (get-mount-target)
          :examples $ []
          :ffi $ {} $ :backend :js
          :schema $ quote respo.dom/DomElement
        'reload! $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn reload! ()
            if (js-nullish? build-errors)
              do (clear-cache!) (remove-watch! *store :rerender)
                add-watch! *store :rerender $ fn (s prev) (render-app!)
                render-app!
                let
                    show-hud! $ js-cast hud! $ Fn String String (-> Unit) (:features :io :js-ffi)
                  show-hud! |ok~ |Ok
              let
                  show-hud-err! $ js-cast hud! $ Fn String JsObject (-> Unit) (:features :io :js-ffi)
                show-hud-err! |error build-errors
            , &unit
          :examples $ []
          :schema $ quote $ Fn (-> Unit) (:features :io :js-ffi :state)
        'render-app! $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn render-app! ()
            render-with! mount-target
              fn () $ comp-container @*store
              , dispatch!
          :examples $ []
          :schema $ quote $ Fn (-> Unit) (:features :io :js-ffi :state)
        'save-local-storage! $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn save-local-storage! (_event)
            js/window.localStorage.setItem |wanderlist $ format-cirru-edn $ schema/encode-store @*store
            , &unit
          :examples $ []
          :schema $ quote $ Fn js-ffi.browser/EventHost (-> Unit) (:features :js-ffi :state)
      :ns $ %{} 'NsEntry (:doc |)
        :code $ quote $ ns app.main
          :require
            respo.core :refer $ render-with! clear-cache! realize-ssr! render-element
            app.comp.container :refer $ comp-container
            app.updater :refer $ updater
            app.schema :as schema
            app.config :as config
            |./calcit.build-errors.mjs :default build-errors
            |bottom-tip :default hud!
            respo.ffi.browser :as respo-browser
    'app.schema $ %{} 'FileEntry
      :defs $ {}
        'Group $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defstruct Group (:id String) (:text String)
            :tasks $ Map String app.schema/Task
            :created-time Number
            :touched-time Number
          :examples $ []
          :schema $ quote StructDef
        'Op $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defenum Op
            :states (List respo.schema/CoordKey) (Map respo.schema/CoordKey respo.schema/StateValue)
            :add-group String
            :rm-group String
            :update-group String String
            :touch-group String
            :add-task String String
            :rm-task String String
            :update-task String String String
            :toggle-task String String
            :touch-task String String
            :set-router $ Option String
            :hide-sidebar
            :show-sidebar
          :examples $ []
          :schema $ quote EnumDef
        'PersistedStore $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defstruct PersistedStore (:version Number)
            :groups $ Map String app.schema/Group
            :router app.schema/Router
            :show-sidebar? Bool
          :examples $ []
          :schema $ quote StructDef
        'Router $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defstruct Router (:name Tag)
            :group-id $ Option String
          :examples $ []
          :schema $ quote StructDef
        'Store $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defstruct Store (:version Number)
            :groups $ Map String app.schema/Group
            :router app.schema/Router
            :show-sidebar? Bool
            :states $ Map respo.schema/CoordKey respo.schema/StateValue
          :examples $ []
          :schema $ quote StructDef
        'Task $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defstruct Task (:id String) (:group-id String) (:text String) (:done Bool) (:created-time Number) (:touched-time Number)
            :done-time $ Option Number
          :examples $ []
          :schema $ quote StructDef
        'alert-state-op $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn alert-state-op (cursor payload) (app.schema/Op :states cursor payload)
          :examples $ []
          :schema $ quote $ Fn (List respo.schema/CoordKey) (Map respo.schema/CoordKey respo.schema/StateValue) (-> Op)
        'decode-store-text $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn decode-store-text (raw)
            match (try-parse-cirru-edn-as raw app.schema/PersistedStore)
              (:ok persisted)
                Some $ Store :version (:version persisted) :groups (:groups persisted) :router (:router persisted) :show-sidebar? (:show-sidebar? persisted) :states $ {}
              (:err _) None
          :examples $ []
          :schema $ quote $ Fn String
            -> $ Option Store
            :open :decode
        'encode-store $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn encode-store (store)
            PersistedStore :version (:version store) :groups (:groups store) :router (:router store) :show-sidebar? $ :show-sidebar? store
          :examples $ []
          :schema $ quote $ Fn Store (-> PersistedStore)
        'group $ %{} 'CodeEntry (:doc |)
          :code $ quote $ def group
            Group :id | :text | :tasks ({}) :created-time 0 :touched-time 0
          :examples $ []
          :schema $ quote Group
        'store $ %{} 'CodeEntry (:doc |)
          :code $ quote $ def store
            Store :version 2 :groups ({}) :router (Router :name :table :group-id None) :show-sidebar? true :states $ {}
          :examples $ []
          :schema $ quote Store
        'task $ %{} 'CodeEntry (:doc |)
          :code $ quote $ def task
            Task :id | :group-id | :text | :done false :created-time 0 :touched-time 0 :done-time None
          :examples $ []
          :schema $ quote Task
      :ns $ %{} 'NsEntry (:doc |)
        :code $ quote $ ns app.schema
          :require $ hsl.core :refer $ hsl
    'app.updater $ %{} 'FileEntry
      :defs $ {} $ 'updater
        %{} 'CodeEntry (:doc |)
          :code $ quote $ defn updater (store op op-id op-time)
            match op
              (:states cursor s)
                assoc store :states $ update-state-map (:states store) cursor s
              (:add-group op-data)
                assoc store :groups $ assoc (:groups store) op-id $ schema/Group :id op-id :text op-data :tasks ({}) :created-time op-time :touched-time op-time
              (:rm-group id)
                assoc store :groups $ dissoc (:groups store) id
              (:update-group id text)
                match
                  get (:groups store) id
                  (:some group)
                    assoc store :groups $ assoc (:groups store) id $ assoc group :text text
                  (:none) store
              (:touch-group gid)
                match
                  get (:groups store) gid
                  (:some group)
                    assoc store :groups $ assoc (:groups store) gid $ assoc group :touched-time op-time
                  (:none) store
              (:add-task group-id text)
                match
                  get (:groups store) group-id
                  (:some group)
                    let
                        next-task $ schema/Task :id op-id :group-id group-id :text text :done false :created-time op-time :touched-time op-time :done-time None
                        next-group $ assoc group :tasks $ assoc (:tasks group) op-id next-task
                      assoc store :groups $ assoc (:groups store) group-id next-group
                  (:none) store
              (:rm-task group-id id)
                match
                  get (:groups store) group-id
                  (:some group)
                    let
                        next-group $ assoc group :tasks $ dissoc (:tasks group) id
                      assoc store :groups $ assoc (:groups store) group-id next-group
                  (:none) store
              (:update-task group-id id text)
                match
                  get (:groups store) group-id
                  (:some group)
                    match
                      get (:tasks group) id
                      (:some task)
                        let
                            next-group $ assoc group :tasks $ assoc (:tasks group) id (assoc task :text text)
                          assoc store :groups $ assoc (:groups store) group-id next-group
                      (:none) store
                  (:none) store
              (:toggle-task group-id id)
                match
                  get (:groups store) group-id
                  (:some group)
                    match
                      get (:tasks group) id
                      (:some task)
                        let
                            next-task $ -> task
                              assoc :done $ not $ :done task
                              assoc :touched-time op-time
                              assoc :done-time $ Some op-time
                            next-group $ assoc group :tasks $ assoc (:tasks group) id next-task
                          assoc store :groups $ assoc (:groups store) group-id next-group
                      (:none) store
                  (:none) store
              (:touch-task group-id id)
                match
                  get (:groups store) group-id
                  (:some group)
                    match
                      get (:tasks group) id
                      (:some task)
                        let
                            next-group $ assoc group :tasks $ assoc (:tasks group) id (assoc task :touched-time op-time)
                          assoc store :groups $ assoc (:groups store) group-id next-group
                      (:none) store
                  (:none) store
              (:set-router selection)
                assoc store :router $ schema/Router :name :table :group-id selection
              (:hide-sidebar) (assoc store :show-sidebar? false)
              (:show-sidebar) (assoc store :show-sidebar? true)
          :examples $ []
          :schema $ quote $ Fn schema/Store schema/Op String Number (-> schema/Store) (:features :io)
          :tests $ [] $ %{} 'TestEntry (:name |typed-state-path)
            :code $ quote $ let
                original $ assoc schema/store :states $ {}
                  :other $ respo.schema/state-value $ {}
                    :data $ respo.schema/state-value |keep
                patch $ {} $ :open (respo.schema/state-value true)
                root $ updater original
                  schema/Op :states ([]) patch
                  , |id 0
                nested $ updater original
                  schema/Op :states ([] :panel |item 2) patch
                  , |id 0
              assert=
                Some $ respo.schema/state-value true
                respo.cursor/get-state-at (:states root) ([] :data :open)
              assert=
                Some $ respo.schema/state-value true
                respo.cursor/get-state-at (:states nested) ([] :panel |item 2 :data :open)
              assert=
                Some $ respo.schema/state-value |keep
                respo.cursor/get-state-at (:states nested) ([] :other :data)
              assert= (:groups original) (:groups nested)
            :tags $ #{} :unit
      :ns $ %{} 'NsEntry (:doc |)
        :code $ quote $ ns app.updater
          :require
            hsl.core :refer $ hsl
            app.schema :as schema
            respo.cursor :refer $ update-state-map
