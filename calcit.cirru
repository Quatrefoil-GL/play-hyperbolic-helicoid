
{}
  :about "|Machine-generated snapshot. Do not edit directly — changes will be overwritten. Use `calcit query` to inspect and `calcit edit`/`calcit tree` to modify. Run `calcit docs agents --contract` before mutations; use `--full` for first orientation or changed contract digest. Manual edits must follow format and schema conventions, then run `calcit edit format`."
  :package |app
  :entries $ {} $ :default
    {} (:description |) (:init-fn 'app.main/main!) (:mode :native) (:reload-fn 'app.main/reload!) (:target :browser)
      :feature-policy $ {}
      :modules $ [] |touch-control/ |pointed-prompt/ |quatrefoil/ |quaternion/ |js-ffi/
      :type-slots $ {}
  :files $ {}
    'app.comp.container $ %{} 'FileEntry
      :defs $ {} $ 'comp-container
        %{} 'CodeEntry (:doc |)
          :code $ quote $ defcomp comp-container (store)
            let
                scaled 0.02
              scene ({})
                group
                  {}
                    :scale $ [] scaled scaled scaled
                    :position $ [] -0.2 1.2 -0.2
                  comp-helicoid store
                  ambient-light $ {} (:color 0x666666) (:intensity 6)
                  point-light $ {} (:color 0xffffff) (:intensity 1.4) (:distance 200)
                    :position $ [] 20 40 50
                  point-light $ {} (:color 0xffffff) (:intensity 2) (:distance 200)
                    :position $ [] 0 60 0
          :examples $ []
          :schema $ quote $ Fn app.updater/HelicoidState (-> quatrefoil.schema/Component) (:features :io :js-ffi :state)
      :ns $ %{} 'NsEntry (:doc |)
        :code $ quote $ ns app.comp.container
          :require
            quatrefoil.alias :refer $ group box sphere point-light ambient-light scene text
            quatrefoil.core :refer $ defcomp
            app.comp.helicoid :refer $ comp-helicoid
    'app.comp.helicoid $ %{} 'FileEntry
      :defs $ {}
        'as-number $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn as-number (value) (decode-map-as value 'Number)
          :examples $ []
          :schema $ quote $ Fn Raw (-> Number) (:generics Raw)
        'comp-helicoid $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defcomp comp-helicoid (state)
            let
                cursor app.updater/helicoid-cursor
                state-props $ {}
                  :speed $ :speed state
                  :bend $ :bend state
                  :radius $ :radius state
              group ({})
                tube $ {}
                  :points-fn $ CurveFn :tube $ fn (t factor)
                    hint-fn $ Fn Number quatrefoil.schema/PropValue $ -> (List Number)
                    helicoid-fn t $ prop-to-state factor
                  :factor state-props
                  :radius 0.2
                  :tubular-segments 800
                  :radial-segments 12
                  :position $ [] 0 0 0
                  :material $ {} (:kind :mesh-standard) (:color 0xcccc77) (:opacity 1) (:transparent true)
                tube $ {}
                  :points-fn $ CurveFn :tube $ fn (t factor)
                    hint-fn $ Fn Number quatrefoil.schema/PropValue $ -> (List Number)
                    helicoid-fn-2 t $ prop-to-state factor
                  :factor state-props
                  :radius 0.2
                  :tubular-segments 400
                  :radial-segments 12
                  :position $ [] 0 0 0
                  :material $ {} (:kind :mesh-standard) (:color 0xcccc77) (:opacity 1) (:transparent true)
                parametric $ {}
                  :func $ CurveFn :parametric $ fn (u v data)
                    hint-fn $ Fn Number Number (Option quatrefoil.schema/PropValue)
                      -> $ List Number
                    surface-fn u v $ match data
                      (:some factor) (prop-to-state factor)
                      (:none) app.updater/default-state
                  :data state-props
                  :slices 100
                  :stacks 100
                  :position $ [] 0 0 0
                  :material $ {} (:kind :mesh-lambert) (:opacity 0.8) (:transparent true) (:color 0x5e5ed5)
                point-light $ {} (:color 0xffffff) (:intensity 2) (:distance 200)
                  :position $ [] 20 40 50
                comp-value
                  {} (:speed 0.3) (:show-text? true) (:label |speed)
                    :value $ :speed state
                    :position $ [] 40 10 0
                    :bound $ [] 0 100
                    :color 0xffffdd
                  fn (v1 d!)
                    hint-fn $ Fn Number quatrefoil.schema/DispatchFn (-> Unit) (:features :io :js-ffi :state)
                    d! cursor $ {} (:speed v1)
                      :bend $ :bend state
                      :radius $ :radius state
                comp-value
                  {} (:speed 0.01) (:show-text? true) (:label |bend)
                    :value $ :bend state
                    :position $ [] 48 10 0
                    :bound $ [] 0 10
                    :color 0xaaaaff
                  fn (v1 d!)
                    hint-fn $ Fn Number quatrefoil.schema/DispatchFn (-> Unit) (:features :io :js-ffi :state)
                    d! cursor $ {}
                      :speed $ :speed state
                      :bend v1
                      :radius $ :radius state
                comp-value
                  {} (:speed 0.4) (:show-text? true) (:label |radius)
                    :value $ :radius state
                    :position $ [] 56 10 0
                    :bound $ [] 1 60
                    :color 0xaa7777
                  fn (v1 d!)
                    hint-fn $ Fn Number quatrefoil.schema/DispatchFn (-> Unit) (:features :io :js-ffi :state)
                    d! cursor $ {}
                      :speed $ :speed state
                      :bend $ :bend state
                      :radius v1
          :examples $ []
          :schema $ quote $ Fn app.updater/HelicoidState (-> quatrefoil.schema/Component) (:features :io :js-ffi :state)
        'helicoid-fn $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn helicoid-fn (t state)
            let
                r $ :radius state
                v $ :speed state
                bend $ :bend state
                angle $ * t &PI
                rot-angle $ * v $ squeezing-01 t
              rotate-wave (- t 0.5) bend $ []
                * r (sin angle) (cos rot-angle)
                * r $ cos angle
                * r (sin angle) (sin rot-angle)
          :examples $ []
          :schema $ quote $ Fn Number app.updater/HelicoidState
            -> $ List Number
        'helicoid-fn-2 $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn helicoid-fn-2 (t state)
            let
                r $ :radius state
                v $ :speed state
                bend $ :bend state
                angle $ * t &PI
                rot-angle $ + &PI $ * v (squeezing-01 t)
              rotate-wave (- t 0.5) bend $ []
                * r (sin angle) (cos rot-angle)
                * r $ cos angle
                * r (sin angle) (sin rot-angle)
          :examples $ []
          :schema $ quote $ Fn Number app.updater/HelicoidState
            -> $ List Number
        'math-asin $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn math-asin (x)
            as-number $ js/Math.asin x
          :examples $ []
          :schema $ quote $ Fn Number (-> Number) (:features :js-ffi)
        'math-tan $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn math-tan (x)
            as-number $ js/Math.tan x
          :examples $ []
          :schema $ quote $ Fn Number (-> Number) (:features :js-ffi)
        'prop-to-state $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn prop-to-state (prop)
            match prop
              (Map fields)
                let
                    speed $ match (get fields :speed)
                      (:some v)
                        match v
                          (Number n) n
                          _ $ :speed app.updater/default-state
                      (:none) (:speed app.updater/default-state)
                    bend $ match (get fields :bend)
                      (:some v)
                        match v
                          (Number n) n
                          _ $ :bend app.updater/default-state
                      (:none) (:bend app.updater/default-state)
                    radius $ match (get fields :radius)
                      (:some v)
                        match v
                          (Number n) n
                          _ $ :radius app.updater/default-state
                      (:none) (:radius app.updater/default-state)
                  app.updater/HelicoidState :speed speed :bend bend :radius radius
              _ app.updater/default-state
          :examples $ []
          :schema $ quote $ Fn quatrefoil.schema/PropValue (-> app.updater/HelicoidState)
        'quaternion-position $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn quaternion-position (value)
            match value $
              :quaternion s x y z
              [] x y z s
          :examples $ []
          :schema $ quote $ Fn quaternion.core/Quaternion
            -> $ List Number
        'rotate-wave $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn rotate-wave (dx bend v)
            let[] (x y z) v $ let
                q1 $ quaternion 0 x y z
                angle $ * bend &PI dx
                half-angle $ * 0.5 angle
                q2 $ quaternion (cos half-angle) (sin half-angle) 0 0
                ret $ &q*
                  &q*
                    quaternion (cos half-angle)
                      - 0 $ sin half-angle
                      , 0 0
                    , q1
                  , q2
              quaternion-position ret
          :examples $ []
          :schema $ quote $ Fn Number Number (Tuple Number Number Number)
            -> $ List Number
          :tests $ [] $ %{} 'TestEntry (:name |identity-rotation)
            :code $ quote $ do
              assert= ([] 1 2 3 0)
                rotate-wave 0.2 0 $ [] 1 2 3
              assert= ([] 1 2 3 0)
                rotate-wave 0 2 $ [] 1 2 3
            :tags $ #{} :geometry
        'squeezing-01 $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn squeezing-01 (t0)
            + 0.5 $ /
              math-asin $ - (* 2 t0) 1
              , &PI
          :examples $ []
          :schema $ quote $ Fn Number (-> Number)
        'surface-fn $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn surface-fn (t d state)
            let
                r $ :radius state
                v $ :speed state
                bend $ :bend state
                angle $ * t &PI
                rot-angle $ * v $ squeezing-01 t
                out-r $ * r $ math-tan angle
                distance $ / r $ cos angle
                y0 $ - r distance
                angle2 $ - (* 0.5 &PI) angle
                theta $ * 2 angle2 $ - d 0.5
                narrow? $ < (abs angle2) 0.001
                dx $ if narrow?
                  * 2 r $ - d 0.5
                  * r (math-tan angle) (sin theta)
                dy $ if narrow? r $ + y0
                  * r (math-tan angle) (cos theta)
              rotate-wave (- t 0.5) bend $ []
                * dx $ cos rot-angle
                - r dy
                * dx $ sin rot-angle
          :examples $ []
          :schema $ quote $ Fn Number Number app.updater/HelicoidState
            -> $ List Number
      :ns $ %{} 'NsEntry (:doc |)
        :code $ quote $ ns app.comp.helicoid
          :require
            quatrefoil.alias :refer $ group box sphere text line tube point-light parametric
            quatrefoil.core :refer $ defcomp
            quatrefoil.comp.control :refer $ comp-value
            quaternion.core :refer $ &q* q-inverse quaternion
            quatrefoil.schema :refer $ CurveFn
    'app.main $ %{} 'FileEntry
      :defs $ {}
        '*store $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defref *store app.updater/default-state
          :examples $ []
          :schema $ quote $ Ref app.updater/HelicoidState
        'MobileDetectHost $ %{} 'CodeEntry (:doc |)
          :code $ quote $ deftrait MobileDetectHost
            .mobile? $ Fn app.main/MobileDetectHost $ -> (JsNullish String)
          :examples $ []
          :ffi $ {} (:backend :js) (:kind :external-object) (:target :browser)
            :names $ {} $ :mobile? |mobile
          :schema $ quote Trait
        'dispatch! $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn dispatch! (op op-data)
            if (list? op)
              dispatch-state!
                decode-map-as op $ List Tag
                , op-data
              when
                and (tag? op) (= op :states)
                if (list? op-data)
                  let
                      cursor $ decode-map-as
                        .unwrap $ nth op-data 0
                        List Tag
                      raw $ .unwrap $ nth op-data 1
                    dispatch-state! cursor raw
                  raise "|Expected a state event list"
            , &unit
          :examples $ []
          :schema $ quote $ Fn Action Payload (-> Unit) (:generics Action Payload) (:features :js-ffi :state) (:open :decode)
          :tests $ [] $ %{} 'TestEntry (:name |legacy-state-event)
            :code $ quote $ do
              app.main/dispatch! ([] :helicoid)
                {} (:speed 12) (:bend 2) (:radius 8)
              assert= 12 $ :speed @app.main/*store
              app.main/dispatch! :states $ [] ([] :unrelated) |ignored-value :extra
              assert= 12 $ :speed @app.main/*store
              app.main/dispatch! :states $ [] ([] :helicoid) false :extra
              assert= app.updater/default-state @app.main/*store
              app.main/dispatch! :states $ [] ([] :helicoid) (app.updater/HelicoidState :speed 9 :bend 2 :radius 8)
              assert= 9 $ :speed @app.main/*store
              app.main/dispatch! :states $ [] ([] :helicoid) nil
              assert= app.updater/default-state @app.main/*store
              app.main/dispatch! ([] :helicoid)
                {} (:speed 12) (:bend 2) (:radius 8)
              app.main/dispatch! :states $ [] ([] :helicoid) &unit
              assert= app.updater/default-state @app.main/*store
            :tags $ #{} :state
        'dispatch-state! $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn dispatch-state! (cursor raw)
            reset! *store $ if (= cursor app.updater/helicoid-cursor)
              match (try-decode-map-as raw app.updater/HelicoidPayload)
                (:ok decoded) (app.updater/read-state decoded)
                (:err _err) app.updater/default-state
              , @*store
            , &unit
          :examples $ []
          :schema $ quote $ Fn (List Tag) Raw (-> Unit) (:generics Raw) (:features :state) (:open :decode)
        'main! $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn main! () (calcit.js/load-console-formatter!)
            (js-cast inject_tree_methods (Fn (-> Unit)))
            set-perspective-camera! $ {} (:fov 40) (:near 0.1) (:far 100)
              :position $ [] 0 0 8
              :aspect $ / (viewport-width) (viewport-height)
            let
                canvas-el $ js/document.querySelector |canvas
              if (js-present? canvas-el)
                init-renderer! canvas-el $ {} $ :background 0x110022
                , &unit
            render-app!
            add-watch! *store :changes $ fn (store prev) (render-app!)
            calcit.js/set! js/window.onkeydown handle-key-event
            render-control!
            handle-control-events
            init-controls!
            println |App-started!
          :examples $ []
          :schema $ quote $ Fn (-> Unit) (:features :io :js-ffi :state)
        'mobile? $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn mobile? ()
            let
                detector $ js-cast (calcit.js/new mobile-detect js/window.navigator.userAgent) 'app.main/MobileDetectHost
              js-present? $ detector .mobile?
          :examples $ []
          :schema $ quote $ Fn (-> Bool) (:features :js-ffi)
        'reload! $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn reload! ()
            let
                hud-fn $ js-cast hud! $ Fn String (JsNullish JsObject) (-> Unit)
              if (js-present? build-errors) (hud-fn |error build-errors)
                do (hud-fn |ok~ nil) (clear-cache!)
                  when (mobile?) (clear-control-loop!) (handle-control-events)
                  remove-watch! *store :changes
                  add-watch! *store :changes $ fn (store prev) (render-app!)
                  render-app!
                  calcit.js/set! js/window.onkeydown handle-key-event
                  println |Code-updated.
            , &unit
          :examples $ []
          :schema $ quote $ Fn (-> Unit) (:features :io :js-ffi :state)
        'render-app! $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn render-app! () (; println "|Render app:")
            render-canvas! (comp-container @*store) dispatch!
          :examples $ []
          :schema $ quote $ Fn (-> Unit) (:features :io :state)
      :ns $ %{} 'NsEntry (:doc |)
        :code $ quote $ ns app.main
          :require
            quatrefoil.core :refer $ render-canvas! *global-tree init-controls! clear-cache! init-renderer! handle-key-event handle-control-events
            app.comp.container :refer $ comp-container
            |three :as THREE
            touch-control.core :refer $ render-control! control-states start-control-loop! clear-control-loop!
            |mobile-detect :default mobile-detect
            |bottom-tip :default hud!
            |./calcit.build-errors :default build-errors
            quatrefoil.dsl.object3d-dom :refer $ set-perspective-camera!
            js-ffi.browser :refer $ viewport-width viewport-height query-selector
            |@quatrefoil/utils :refer $ inject_tree_methods
    'app.updater $ %{} 'FileEntry
      :defs $ {}
        'HelicoidPayload $ %{} 'CodeEntry
          :doc "|State from current controls or the previous numeric Map representation."
          :code $ quote $ defunion HelicoidPayload HelicoidState (Map Tag Number)
          :examples $ []
          :schema $ quote UnionDef
        'HelicoidState $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defstruct HelicoidState (:speed Number) (:bend Number) (:radius Number)
          :examples $ []
          :schema $ quote StructDef
        'default-state $ %{} 'CodeEntry (:doc |)
          :code $ quote $ def default-state (HelicoidState :speed 48 :bend 0 :radius 20)
          :examples $ []
          :schema $ quote HelicoidState
        'helicoid-cursor $ %{} 'CodeEntry (:doc |)
          :code $ quote $ def helicoid-cursor ([] :helicoid)
          :examples $ []
          :schema $ quote $ List Tag
        'read-state $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn read-state (state)
            match state
              (Map fields)
                HelicoidState :speed
                  .unwrap $ get fields :speed
                  , :bend
                    .unwrap $ get fields :bend
                    , :radius $ .unwrap $ get fields :radius
              (HelicoidState checked) checked
          :examples $ []
          :schema $ quote $ Fn HelicoidPayload (-> HelicoidState)
      :ns $ %{} 'NsEntry (:doc |)
        :code $ quote $ ns app.updater
