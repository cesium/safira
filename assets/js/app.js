// If you want to use Phoenix channels, run `mix help phx.gen.channel`
// to get started and then uncomment the line below.
// import "./user_socket.js"

// You can include dependencies in two ways.
//
// The simplest option is to put them in assets/vendor and
// import them using relative paths:
//
//     import "../vendor/some-package.js"
//
// Alternatively, you can `npm install some-package --prefix assets` and import
// them using a path starting with the package name:
//
//     import "some-package"
//

// Include phoenix_html to handle method=PUT/DELETE in forms and buttons.
import "phoenix_html"
// Establish Phoenix Socket and LiveView configuration.
import {Socket} from "phoenix"
import {LiveSocket} from "phoenix_live_view"
import topbar from "../vendor/topbar"
import live_select from "live_select"
import {
  QrScanner,
  Wheel,
  Confetti,
  Countdown,
  Sorting,
  CoinFlip,
  Redirect,
  CredentialScene,
  Banner,
  ReelAnimation,
  PaytableModal,
  ZipUpload,
  Dock,
  ScratchCard,
  Metaballs,
  HeroScrollLink,
  HighlightedSpeakers,
  ActivityCarousel,
  ScrollSpy,
  SpeakersCarousel
} from "./hooks";

let Hooks = {
  QrScanner: QrScanner,
  Wheel: Wheel,
  Confetti: Confetti,
  Sorting: Sorting,
  Countdown: Countdown,
  EventCountdown: EventCountdown,
  Banner: Banner,
  CoinFlip: CoinFlip,
  Redirect: Redirect,
  CredentialScene: CredentialScene,
  ReelAnimation: ReelAnimation,
  PaytableModal: PaytableModal,
  ZipUpload: ZipUpload,
  Dock: Dock,
  ScratchCard: ScratchCard,
  Metaballs: Metaballs,
  HeroScrollLink: HeroScrollLink,
  HighlightedSpeakers: HighlightedSpeakers,
  ActivityCarousel: ActivityCarousel,
  ScrollSpy: ScrollSpy,
  SpeakersCarousel: SpeakersCarousel,
  ...live_select
};

let csrfToken = document.querySelector("meta[name='csrf-token']").getAttribute("content")
let liveSocket = new LiveSocket("/live", Socket, {
  longPollFallbackMs: 2500,
  params: {_csrf_token: csrfToken},
  hooks: Hooks
})

// Show progress bar on live navigation and form submits
topbar.config({barColors: {0: "#dc01df"}, shadowColor: "rgba(0, 0, 0, .3)"})
window.addEventListener("phx:page-loading-start", _info => topbar.show(300))
window.addEventListener("phx:page-loading-stop", _info => topbar.hide())

// connect if there are any LiveViews on the page
liveSocket.connect()

// expose liveSocket on window for web console debug logs and latency simulation:
// >> liveSocket.enableDebug()
// >> liveSocket.enableLatencySim(1000)  // enabled for duration of browser session
// >> liveSocket.disableLatencySim()
window.liveSocket = liveSocket

