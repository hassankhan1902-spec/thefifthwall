// Visitor statistics for thefifthwall.pk (Google Analytics 4 and Microsoft Clarity).
//
// To switch on: paste the two IDs below. While both are empty, this file does
// nothing: no banner, no cookies and no requests to Google or Microsoft.
// Neither ID is a secret. Both are visible on every site that uses them.
(function () {
  'use strict';

  var GA4_ID = '';      // looks like G-XXXXXXXXXX
  var CLARITY_ID = '';  // looks like abcdefghij

  var HOSTS = ['thefifthwall.pk', 'www.thefifthwall.pk'];  // previews are never counted
  var KEY = 'tfw_analytics_choice';                        // 'yes' or 'no'

  if (!GA4_ID && !CLARITY_ID) return;
  if (HOSTS.indexOf(location.hostname) === -1) return;

  function choice() { try { return localStorage.getItem(KEY); } catch (e) { return null; } }
  function remember(value) { try { localStorage.setItem(KEY, value); } catch (e) {} }

  function addScript(src) {
    var s = document.createElement('script');
    s.async = true;
    s.src = src;
    document.head.appendChild(s);
  }

  var started = false;
  function start() {
    if (started) return;
    started = true;
    if (GA4_ID) {
      window.dataLayer = window.dataLayer || [];
      window.gtag = function () { window.dataLayer.push(arguments); };
      window.gtag('js', new Date());
      window.gtag('config', GA4_ID, { allow_google_signals: false, allow_ad_personalization_signals: false });
      addScript('https://www.googletagmanager.com/gtag/js?id=' + encodeURIComponent(GA4_ID));
    }
    if (CLARITY_ID) {
      window.clarity = window.clarity || function () { (window.clarity.q = window.clarity.q || []).push(arguments); };
      window.clarity('consentv2', { ad_Storage: 'denied', analytics_Storage: 'granted' });
      addScript('https://www.clarity.ms/tag/' + encodeURIComponent(CLARITY_ID));
    }
    document.addEventListener('click', onClick, true);
    document.addEventListener('submit', onSubmit, true);
  }

  // Counts that an enquiry was started and on which page, never what was typed.
  function record(name) {
    if (window.gtag) window.gtag('event', name, { page_path: location.pathname });
    if (window.clarity) window.clarity('event', name);
  }
  function onClick(e) {
    var a = e.target.closest && e.target.closest('a[href]');
    if (!a) return;
    if (/^https:\/\/(wa\.me|api\.whatsapp\.com)\//.test(a.href)) record('whatsapp_click');
    else if (/^https:\/\/calendly\.com\//.test(a.href)) record('booking_click');
    else if (/^tel:/.test(a.href)) record('phone_click');
    else if (/^mailto:/.test(a.href)) record('email_click');
  }
  function onSubmit(e) {
    if (e.target.id === 'consultForm') record('consultation_form');
  }

  function ask() {
    if (document.getElementById('tfwConsent')) return;
    var box = document.createElement('div');
    box.id = 'tfwConsent';
    box.setAttribute('role', 'region');
    box.setAttribute('aria-label', 'Visitor statistics');
    box.style.cssText = 'position:fixed;left:16px;bottom:16px;z-index:9999;max-width:360px;width:calc(100% - 32px);padding:18px 20px;background:#fff;color:#1F1F1F;border:1px solid #E8E6E1;font:400 0.9rem/1.55 Jost,sans-serif;box-shadow:0 8px 30px rgba(0,0,0,.12)';
    box.innerHTML = '<p style="margin:0 0 12px">May we record how you use this site, to help us improve it? <a href="/privacy" style="text-decoration:underline">Privacy</a></p>';
    [['yes', 'Allow'], ['no', 'No thanks']].forEach(function (option) {
      var b = document.createElement('button');
      b.type = 'button';
      b.textContent = option[1];
      b.style.cssText = 'margin-right:10px;padding:9px 18px;border:1px solid #1F1F1F;background:#fff;color:#1F1F1F;font:inherit;cursor:pointer';
      b.addEventListener('click', function () {
        var wasOn = started;
        remember(option[0]);
        box.remove();
        if (option[0] === 'yes') start();
        else if (wasOn) location.reload();
      });
      box.appendChild(b);
    });
    document.body.appendChild(box);
  }

  var change = document.getElementById('changeAnalyticsChoice');
  if (change) {
    change.hidden = false;
    change.addEventListener('click', ask);
  }

  if (choice() === 'yes') start();
  else if (choice() !== 'no') ask();
})();
