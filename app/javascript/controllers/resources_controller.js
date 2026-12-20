import { Controller } from "@hotwired/stimulus"

// Connects to data-controller="resources"
export default class extends Controller {
  connect() {
  }
  search(event) {
    if ( event !== null ) {
      let value = event.currentTarget.dataset.value;
      let filters = window.active_filters;
      if ( event.currentTarget.dataset.category == "rtypes" ) {
        filters = window.active_filters_rtype;
      }
      //Handle filters
      if ( filters.includes(value) ) {
        filters.splice(window.active_filters.indexOf(value), 1);
        event.currentTarget.childNodes[0].classList.remove('active');
      }
      else {
        filters.push(value);
        event.currentTarget.childNodes[0].classList.add('active');
      }
    }
    // Create URL
    let url = new URL(window.location.protocol+"//"+window.location.hostname+(window.location.port.length !== 0 ? ":"+window.location.port : '')+"/recursos");
    Object.keys(window.active_filters).forEach( cat => {
        url.searchParams.append('subjects', window.active_filters.join(','));
    });
    Object.keys(window.active_filters_rtype).forEach( cat => {
        url.searchParams.append('types', window.active_filters_rtype.join(','));
    });
    fetch(url.href, {
      method: "GET",
      headers: {
        Accept: "text/vnd.turbo-stream.html"
      }
    })
    .then(r => r.text())
    .then(html => {
      Turbo.renderStreamMessage(html)
    })
  }
}
