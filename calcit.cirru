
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
                safe-store $ if (map? store) store $ {}
                router $ .unwrap-or (get safe-store :router) ({})
                safe-router $ if (map? router)
                  decode-map-as router $ Map Tag Dynamic
                  {}
                group-id-option $ .map (get safe-router :group-id)
                  fn (id) (decode-map-as id 'String)
                states $ .unwrap-or (get safe-store :states) ({})
                safe-states $ if (map? states)
                  decode-map-as states $ Map respo.schema/CoordKey Dynamic
                  {}
                groups $ .unwrap-or (get safe-store :groups) ({})
                safe-groups $ if (map? groups)
                  decode-map-as groups $ Map String $ Map Tag Dynamic
                  {}
              div
                {} $ :class-name $ str-spaced css/fullscreen css/global css/row style-root
                comp-margin
                if
                  decode-map-as
                    .unwrap-or (get safe-store :show-sidebar?) false
                    , 'Bool
                  comp-sidebar (>> safe-states :group) safe-groups group-id-option
                  div
                    {} $ :class-name style-collapsed-sidebar
                    comp-icon :sidebar
                      {} (:font-size 16)
                        :color $ hsl 0 0 80
                        :cursor :pointer
                      fn (e d!)
                        hint-fn $ Fn respo.schema/RespoEvent
                          Fn app.schema/Op $ -> Unit
                          -> Unit
                        d! $ app.schema/Op :show-sidebar
                        , &unit
                div $ {} $ :class-name style-divider
                div
                  {} $ :class-name $ str-spaced css/expand style-main-panel
                  match
                    .unwrap-or (get safe-router :name) :table
                    :table $ if-let (group-id group-id-option)
                      comp-todolist (>> safe-states group-id)
                        .unwrap-or (get safe-groups group-id) ({})
                      comp-placeholder
                    _ $ div ({}) (<> |router-not-matching-a-page)
                comp-margin
                if dev?
                  Some $ comp-inspect |Store safe-store $ {} (:bottom 0)
                  , None
          :examples $ []
          :schema $ quote $ Fn (Map Tag Dynamic) (-> respo.schema/Component) (:features :io :state) (:open :decode)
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
                todo-size $ .len $ .filter-kv
                  decode-map-as
                    .unwrap-or (get group :tasks) ({})
                    Map String $ Map Tag Dynamic
                  fn (id task)
                    not $ decode-map-as
                      .unwrap-or (get task :done) false
                      , 'Bool
              div
                {} (:class-name style-group-base)
                  :style $ style-group index selected? $ > todo-size 0
                  :on-click $ fn (e d!)
                    hint-fn $ Fn respo.schema/RespoEvent
                      Fn app.schema/Op $ -> Unit
                      -> Unit
                    d! $ app.schema/Op :set-router $ Some
                      decode-map-as
                        .unwrap $ get group :id
                        , 'String
                    , &unit
                <> (str todo-size)
                  {} $ :class-name style-small-hint
                space-x 8
                span $ {}
                  :inner-text $ decode-map-as
                    .unwrap-or (get group :text) |
                    , 'String
                  :class-name style-input
                  :on-input $ fn (e d!)
                    hint-fn $ Fn respo.schema/RespoEvent
                      Fn app.schema/Op $ -> Unit
                      -> Unit
                    d! $ app.schema/Op :update-group
                      decode-map-as
                        .unwrap $ get group :id
                        , 'String
                      decode-map-as (:value e) 'String
                    , &unit
          :examples $ []
          :schema $ quote $ Fn (Map Tag Dynamic) Number Bool (-> respo.schema/Component)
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
          :code $ quote $ defn by-newest-group (group-a group-b)
            let[] (_key group-a-value) group-a $ let[] (_key group-b-value) group-b $ &compare
              match (get group-b-value :touched-time)
                (:some value) (decode-map-as value 'Number)
                (:none) 0
              match (get group-a-value :touched-time)
                (:some value) (decode-map-as value 'Number)
                (:none) 0
          :examples $ []
          :schema $ quote $ Fn
            Tuple String $ Map Tag V
            Tuple String $ Map Tag V
            -> Number
            :generics V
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
                        :color $ hsl 0 00 80
                        :cursor :pointer
                      fn (e d!)
                        hint-fn $ Fn respo.schema/RespoEvent
                          Fn app.schema/Op $ -> Unit
                          -> Unit
                        .show add-plugin d! $ fn (result)
                          hint-fn $ Fn String $ -> Unit
                          if
                            not $ .blank? $ decode-map-as result 'String
                            d! $ app.schema/Op :add-group result
                          , &unit
                        , &unit
                    space-x 16
                    comp-icon :sidebar
                      {} (:font-size 16)
                        :color $ hsl 0 0 80
                        :cursor :pointer
                      fn (e d!)
                        hint-fn $ Fn respo.schema/RespoEvent
                          Fn app.schema/Op $ -> Unit
                          -> Unit
                        d! $ app.schema/Op :hide-sidebar
                        , &unit
                div
                  {} (:class-name style-body)
                    :on-click $ fn (e d!)
                      hint-fn $ Fn respo.schema/RespoEvent
                        Fn app.schema/Op $ -> Unit
                        -> Unit
                      d! $ app.schema/Op :set-router None
                      , &unit
                  if (empty? groups)
                    div
                      {} $ :class-name css/center
                      <> "|Add a group to start" $ {} $ :class-name style-empty-hint
                    data-list->
                      {} (:class-name style-box-base)
                        :style $ style-box $ .len groups
                      -> groups (.to-list) (sort by-newest-group)
                        map-indexed $ fn (index entry)
                          hint-fn $ Fn Number
                            Tuple String $ Map Tag Dynamic
                            -> $ Tuple String respo.schema/Component
                          let[] (entry-id group) entry $ assert-type
                            [] entry-id $ let
                                selected? $ = selected-group $ get group :id
                              comp-group-line group index selected?
                            Tuple String respo.schema/Component
                        .sort-by $ fn (pair)
                          hint-fn $ Fn (Tuple String respo.schema/Component) (-> String)
                          let[] (id _node) pair id
                .render add-plugin
          :examples $ []
          :schema $ quote $ Fn (Map Dynamic State)
            Map String $ Map Tag Dynamic
            Option String
            -> respo.schema/Component
            :generics State
            :features :io :state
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
                done? $ decode-map-as
                  .unwrap-or (get task :done) false
                  , 'Bool
                remove-plugin $ respo-alerts.core/use-confirm-with (>> states :remove) ({}) app.schema/alert-state-op
              create-element :section
                {}
                  :class-name $ str-spaced css/row-middle style-task-base
                  :style $ style-task-offset index
                comp-icon :check
                  .merge (style-done done?)
                    {} (:font-size |20px) (:cursor |pointer)
                  fn (e d!)
                    hint-fn $ Fn respo.schema/RespoEvent
                      Fn app.schema/Op $ -> Unit
                      -> Unit
                    d! $ app.schema/Op :toggle-task
                      decode-map-as
                        .unwrap $ get task :group-id
                        , 'String
                      decode-map-as
                        .unwrap $ get task :id
                        , 'String
                    , &unit
                input $ {}
                  :value $ decode-map-as
                    .unwrap-or (get task :text) |
                    , 'String
                  :class-name $ str-spaced |task-input style-input
                  :on-input $ fn (e d!)
                    hint-fn $ Fn respo.schema/RespoEvent
                      Fn app.schema/Op $ -> Unit
                      -> Unit
                    d! $ app.schema/Op :update-task
                      decode-map-as
                        .unwrap $ get task :group-id
                        , 'String
                      decode-map-as
                        .unwrap $ get task :id
                        , 'String
                      decode-map-as (:value e) 'String
                    , &unit
                comp-icon :arrow-up
                  {} (:font-size 14)
                    :color $ hsl 150 50 80
                    :cursor :pointer
                  fn (e d!)
                    hint-fn $ Fn respo.schema/RespoEvent
                      Fn app.schema/Op $ -> Unit
                      -> Unit
                    d! $ app.schema/Op :touch-task
                      decode-map-as
                        .unwrap $ get task :group-id
                        , 'String
                      decode-map-as
                        .unwrap $ get task :id
                        , 'String
                    , &unit
                space-x 8
                comp-icon :x
                  {} (:font-size 14)
                    :color $ hsl 0 100 70
                    :cursor :pointer
                  fn (e d!)
                    hint-fn $ Fn respo.schema/RespoEvent
                      Fn app.schema/Op $ -> Unit
                      -> Unit
                    .show remove-plugin d! $ fn () $ d!
                      app.schema/Op :rm-task
                        decode-map-as
                          .unwrap $ get task :group-id
                          , 'String
                        decode-map-as
                          .unwrap $ get task :id
                          , 'String
                    , &unit
                .render remove-plugin
          :examples $ []
          :schema $ quote $ Fn (Map Dynamic State) (Map Tag Dynamic) Number (-> respo.schema/Component) (:generics State) (:features :io :state)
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
        'as-map $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn as-map (x)
            if (map? x)
              decode-map-as x $ Map String $ Map Tag Dynamic
              {}
          :examples $ []
          :schema $ quote $ Fn Input
            -> $ Map String $ Map Tag Dynamic
            :generics Input
            :open :decode
        'by-touch-time $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn by-touch-time (entry-a entry-b)
            let[] (_key entry-a-value) entry-a $ let[] (_key entry-b-value) entry-b $ &compare
              match (get entry-b-value :touched-time)
                (:some value) (decode-map-as value 'Number)
                (:none) 0
              match (get entry-a-value :touched-time)
                (:some value) (decode-map-as value 'Number)
                (:none) 0
          :examples $ []
          :schema $ quote $ Fn
            Tuple String $ Map Tag V
            Tuple String $ Map Tag V
            -> Number
            :generics V
        'comp-group-banner $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defcomp comp-group-banner (states group)
            let
                edit-plugin $ respo-alerts.core/use-prompt-with (>> states :edit)
                  {} $ :initial $ decode-map-as
                    .unwrap-or (get group :text) |
                    , 'String
                  , app.schema/alert-state-op
                add-plugin $ respo-alerts.core/use-prompt-with (>> states :add) ({}) app.schema/alert-state-op
                remove-plugin $ respo-alerts.core/use-confirm-with (>> states :remove) ({}) app.schema/alert-state-op
              div
                {} $ :class-name css/row-parted
                div
                  {} $ :class-name css/row-middle
                  <>
                    decode-map-as
                      .unwrap-or (get group :text) |
                      , 'String
                    {} (:font-size 20) (:font-family ui/font-fancy)
                  space-x 8
                  span
                    {} $ :on-click $ fn (e d!)
                      hint-fn $ Fn respo.schema/RespoEvent
                        Fn app.schema/Op $ -> Unit
                        -> Unit
                      .show edit-plugin d! $ fn (result)
                        hint-fn $ Fn String $ -> Unit
                        d! $ app.schema/Op :update-group
                          decode-map-as
                            .unwrap $ get group :id
                            , 'String
                          , result
                        , &unit
                      , &unit
                    comp-i :edit 14 $ hsl 200 80 80
                  space-x 16
                  span
                    {} $ :on-click $ fn (e d!)
                      hint-fn $ Fn respo.schema/RespoEvent
                        Fn app.schema/Op $ -> Unit
                        -> Unit
                      .show add-plugin d! $ fn (result)
                        hint-fn $ Fn String $ -> Unit
                        when-not
                          .blank? $ decode-map-as result 'String
                          d! $ app.schema/Op :add-task
                            decode-map-as
                              .unwrap $ get group :id
                              , 'String
                            , result
                        , &unit
                      , &unit
                    button $ {} (:class-name css/button) (:inner-text "|Add task")
                div ({})
                  comp-icon :arrow-up
                    {} (:font-size 14)
                      :color $ hsl 200 80 80
                      :cursor |pointer
                    fn (e d!)
                      hint-fn $ Fn respo.schema/RespoEvent
                        Fn app.schema/Op $ -> Unit
                        -> Unit
                      d! $ app.schema/Op :touch-group $ decode-map-as
                        .unwrap $ get group :id
                        , 'String
                      , &unit
                  space-x 8
                  span
                    {} $ :on-click $ fn (e d!)
                      hint-fn $ Fn respo.schema/RespoEvent
                        Fn app.schema/Op $ -> Unit
                        -> Unit
                      .show remove-plugin d! $ fn ()
                        d! $ app.schema/Op :rm-group $ decode-map-as
                          .unwrap $ get group :id
                          , 'String
                        d! $ app.schema/Op :set-router None
                      , &unit
                    comp-i :x 14 $ hsl 0 100 70
                .render edit-plugin
                .render add-plugin
                .render remove-plugin
          :examples $ []
          :schema $ quote $ Fn (Map Dynamic State) (Map Tag Dynamic) (-> respo.schema/Component) (:generics State) (:features :io :state)
        'comp-todolist $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defcomp comp-todolist (states group)
            let
                cursor $ match (get states :cursor)
                  (:some value)
                    decode-map-as value $ List respo.schema/CoordKey
                  (:none) ([])
                tasks $ as-map $ .unwrap-or (get group :tasks) ({})
                state $ match (get states :data)
                  (:some value)
                    decode-map-as value $ Map Tag app.comp.todolist/TodoViewField
                  (:none)
                    {} (:draft |) (:fold-done? true)
                todo-tasks $ .filter-kv tasks $ fn (id task)
                  not $ decode-map-as
                    .unwrap-or (get task :done) false
                    , 'Bool
                done-tasks $ .filter-kv tasks $ fn (id task)
                  decode-map-as
                    .unwrap-or (get task :done) false
                    , 'Bool
                render-task-list $ fn (tasks)
                  hint-fn $ Fn
                    Map String $ Map Tag Dynamic
                    -> respo.schema/Element
                  data-list->
                    {} (:class-name style-list-base)
                      :style $ style-list-height $ .len tasks
                    -> tasks (.to-list) (sort by-touch-time)
                      map-indexed $ fn (idx entry)
                        hint-fn $ Fn Number
                          Tuple String $ Map Tag Dynamic
                          -> $ Tuple String respo.schema/Component
                        let[] (id task) entry $ assert-type
                          [] id $ comp-task (>> states id) task idx
                          Tuple String respo.schema/Component
                      .sort-by $ fn (pair)
                        hint-fn $ Fn (Tuple String respo.schema/Component) (-> String)
                        let[] (id _node) pair id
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
                      comp-icon
                        if
                          decode-map-as
                            .unwrap-or (get state :fold-done?) true
                            , 'Bool
                          , :eye-off :eye
                        {} (:font-size 16)
                          :color $ hsl 200 80 80
                          :cursor :pointer
                        fn (e d!)
                          hint-fn $ Fn respo.schema/RespoEvent
                            Fn app.schema/Op $ -> Unit
                            -> Unit
                          d! $ app.schema/Op :states cursor $ assoc state :fold-done?
                            not $ decode-map-as
                              .unwrap $ get state :fold-done?
                              , Bool
                          , &unit
                    , None
                  if
                    not $ decode-map-as
                      .unwrap-or (get state :fold-done?) true
                      , 'Bool
                    Some $ render-task-list done-tasks
                    , None
          :examples $ []
          :schema $ quote $ Fn (Map Dynamic StateValue) (Map Tag Dynamic) (-> respo.schema/Component) (:generics StateValue) (:features :io :state)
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
          :schema $ quote $ Ref (Map Tag Dynamic)
        'dispatch! $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn dispatch! (op)
            when config/dev? $ js/console.log op
            reset! *store $ updater @*store op (generate-id!)
              decode-map-as (js/Date.now) Number
            , &unit
          :examples $ []
          :schema $ quote $ Fn schema/Op (-> Unit) (:features :io :js-ffi :state)
        'dispatch-from-view! $ %{} 'CodeEntry
          :doc "|Normalize the anonymous :states still emitted by legacy Alerts callbacks."
          :code $ quote $ defn dispatch-from-view! (raw)
            if (enum? raw)
              if
                = (enum-definition raw) (Some app.schema/Op)
                dispatch! $ decode-map-as raw 'app.schema/Op
                match raw
                  (:states cursor state)
                    dispatch! $ app.schema/Op :states
                      decode-map-as cursor $ List respo.schema/CoordKey
                      decode-map-as state $ Map respo.schema/CoordKey Dynamic
                  _ $ println |Unknown-op: raw
              println |Unknown-op: raw
            , &unit
          :examples $ []
          :schema $ quote $ Fn Input (-> Unit) (:generics Input) (:features :io :state) (:open :decode)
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
                let
                    old-store $ parse-cirru-edn $ decode-map-as raw 'String
                  reset! *store $ decode-map-as old-store $ Map Tag Dynamic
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
                hud! |ok~ |Ok
              hud! |error build-errors
            , &unit
          :examples $ []
          :schema $ quote $ Fn (-> Unit) (:features :io :js-ffi :state)
        'render-app! $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn render-app! ()
            render-with! mount-target
              fn () $ comp-container @*store
              , dispatch-from-view!
          :examples $ []
          :schema $ quote $ Fn (-> Unit) (:features :io :state)
        'save-local-storage! $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn save-local-storage! (_event)
            js/window.localStorage.setItem |wanderlist $ format-cirru-edn $ assoc @*store :states ({})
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
        'Op $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defenum Op
            :states (List respo.schema/CoordKey) (Map respo.schema/CoordKey Dynamic)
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
        'alert-state-op $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn alert-state-op (cursor payload)
            app.schema/Op :states cursor $ decode-map-as payload $ Map respo.schema/CoordKey Dynamic
          :examples $ []
          :schema $ quote $ Fn (List respo.schema/CoordKey) (Map Dynamic Dynamic) (-> Op) (:open :decode)
        'group $ %{} 'CodeEntry (:doc |)
          :code $ quote $ def group
            {} (:text nil) (:id nil)
              :tasks $ noted task $ {}
              :created-time nil
              :touched-time nil
          :examples $ []
          :schema $ quote $ Map Tag Dynamic
        'store $ %{} 'CodeEntry (:doc |)
          :code $ quote $ def store
            {} (:version 2)
              :groups $ noted group $ {}
              :router $ {} $ :name :table
              :show-sidebar? true
              :states $ {}
          :examples $ []
          :schema $ quote $ Map Tag Dynamic
        'task $ %{} 'CodeEntry (:doc |)
          :code $ quote $ def task
            {} (:id nil) (:text nil) (:done false) (:created-time nil) (:touched-time nil) (:done-time nil)
          :examples $ []
          :schema $ quote $ Map Tag Dynamic
      :ns $ %{} 'NsEntry (:doc |)
        :code $ quote $ ns app.schema
          :require $ hsl.core :refer $ hsl
    'app.updater $ %{} 'FileEntry
      :defs $ {} $ 'updater
        %{} 'CodeEntry (:doc |)
          :code $ quote $ defn updater (store op op-id op-time)
            match op
              (:states cursor s)
                assoc store :states $ update-state-map
                  decode-map-as
                    .unwrap-or (get store :states) ({})
                    Map respo.schema/CoordKey Dynamic
                  , cursor s
              (:add-group op-data)
                -> store $ update :groups $ fn (task-groups)
                  assoc task-groups op-id $ .merge schema/group $ {} (:id op-id)
                    :text $ decode-map-as op-data 'String
                    :created-time op-time
                    :touched-time op-time
              (:rm-group id)
                decode-map-as
                  dissoc-in store $ [] :groups $ decode-map-as id 'String
                  Map Tag Dynamic
              (:update-group id text)
                assoc-in store ([] :groups id :text) text
              (:touch-group gid)
                assoc-in store
                  [] :groups (decode-map-as gid 'String) :touched-time
                  , op-time
              (:add-task group-id text)
                assoc-in store ([] :groups group-id :tasks op-id)
                  .merge schema/task $ {} (:id op-id) (:group-id group-id) (:text text) (:created-time op-time) (:touched-time op-time)
              (:rm-task group-id id)
                update-in store ([] :groups group-id :tasks)
                  fn (tasks)
                    dissoc
                      .unwrap-or tasks $ {}
                      , id
              (:update-task group-id id text)
                assoc-in store ([] :groups group-id :tasks id :text) text
              (:toggle-task group-id id)
                update-in store ([] :groups group-id :tasks id)
                  fn (task)
                    -> (.unwrap-or task schema/task)
                      assoc :done $ not $ decode-map-as
                        .unwrap $ get (.unwrap-or task schema/task) :done
                        , Bool
                      assoc :touched-time op-time
                      assoc :done-time op-time
              (:touch-task group-id id)
                assoc-in store ([] :groups group-id :tasks id :touched-time) op-time
              (:set-router selection)
                assoc store :router $ match selection
                  (:none)
                    {} $ :name :table
                  (:some group-id)
                    {} (:name :table) (:group-id group-id)
              (:hide-sidebar) (assoc store :show-sidebar? false)
              (:show-sidebar) (assoc store :show-sidebar? true)
              _ $ do (println |Unknown-op: op) store
          :examples $ []
          :schema $ quote $ Fn (Map Tag Dynamic) schema/Op String Number
            -> $ Map Tag Dynamic
            :features :io
          :tests $ [] $ %{} 'TestEntry (:name |typed-state-path)
            :code $ quote $ let
                original $ assoc schema/store :states $ {}
                  :other $ {} $ :data |keep
                root $ updater original
                  schema/Op :states ([])
                    {} $ :open true
                  , |id 0
                nested $ updater original
                  schema/Op :states ([] :panel |item 2)
                    {} $ :open true
                  , |id 0
              assert= (Result :ok true)
                get-in root $ [] :states :data :open
              assert= (Result :ok true)
                get-in nested $ [] :states :panel |item 2 :data :open
              assert= (Result :ok |keep)
                get-in nested $ [] :states :other :data
              assert= (get original :groups) (get nested :groups)
            :tags $ #{} :unit
      :ns $ %{} 'NsEntry (:doc |)
        :code $ quote $ ns app.updater
          :require
            hsl.core :refer $ hsl
            app.schema :as schema
            respo.cursor :refer $ update-state-map
