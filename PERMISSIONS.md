# Thunderbird Extension Permissions

This table describes the uses of each permission declared in [`manifest.json`](manifest.json).

## Experiment API access

This add-on declares an `experiment_apis` API to detect recipient changes in compose windows. Although the API is used for this specific feature, Thunderbird treats Experiment APIs as privileged: they can access Thunderbird's core functions and bypass the normal WebExtension permission system. As a result, Thunderbird shows the **“Have full, unrestricted access to Thunderbird, and your computer”** prompt instead of requesting the listed permissions individually.

At startup, [`messenger.tabs.query({ type: "messageCompose" })`](scripts/background-script.js#L896) finds open compose windows without requesting the `tabs` permission.

<table border="1">
  <thead>
    <tr>
      <th>Permission</th>
      <th>Uses in the code</th>
    </tr>
  </thead>
  <tbody>
    <tr>
      <td><code>accountsRead</code></td>
      <td>
        <ul>
          <li><a href="scripts/background-script.js#L230"><code>messenger.accounts.list()</code></a> loads mail accounts and their identities during initialization.</li>
          <li><a href="scripts/background-script.js#L757"><code>messenger.identities.get()</code></a> retrieves the email address and settings of the identity selected for a compose window.</li>
        </ul>
      </td>
    </tr>
    <tr>
      <td><code>messagesRead</code></td>
      <td>
        <ul>
          <li><a href="scripts/background-script.js#L623"><code>messenger.messages.getFull()</code></a> reads the full original message, mainly to inspect additional headers.</li>
          <li><a href="scripts/background-script.js#L682"><code>messenger.messages.get()</code></a> reads the original message's author and recipient fields.</li>
          <li><a href="scripts/background-script.js#L694"><code>messenger.messages.getFull()</code></a> reads additional selected header fields from the original message.</li>
        </ul>
      </td>
    </tr>
    <tr>
      <td><code>compose</code></td>
      <td>
        <ul>
          <li><a href="scripts/background-script.js#L667"><code>messenger.compose.getComposeDetails()</code></a> reads identity and recipient information from compose windows.</li>
          <li><a href="scripts/background-script.js#L785"><code>messenger.compose.setComposeDetails()</code></a> changes the sender identity and optionally removes the sender from To.</li>
          <li><a href="scripts/background-script.js#L801"><code>messenger.compose.getComposeDetails()</code></a> reads back recipients after Thunderbird updates automatic Cc and Bcc addresses.</li>
          <li><a href="scripts/background-script.js#L749"><code>messenger.compose.setComposeDetails()</code></a> optionally removes the sender from the updated Cc list.</li>
          <li><a href="scripts/background-script.js#L913"><code>messenger.compose.onIdentityChanged</code></a> tracks whether the user or this extension changed the compose identity.</li>
          <li><a href="scripts/background-script.js#L914"><code>messenger.compose.onBeforeSend</code></a> shows the send confirmation and can cancel sending.</li>
          <li><a href="scripts/background-script.js#L915"><code>messenger.composeScripts.register()</code></a> registers <a href="scripts/compose.js"><code>compose.js</code></a> for compose windows.</li>
        </ul>
      </td>
    </tr>
    <tr>
      <td><code>storage</code></td>
      <td>
        <ul>
          <li><a href="scripts/background-script.js#L287"><code>messenger.storage.sync.get("guiState")</code></a> loads the saved UI state.</li>
          <li><a href="scripts/background-script.js#L308"><code>messenger.storage.sync.get("settings")</code></a> loads saved extension settings.</li>
          <li><a href="scripts/background-script.js#L852"><code>messenger.storage.sync.set()</code></a> saves updated settings and UI state.</li>
        </ul>
      </td>
    </tr>
    <tr>
      <td><code>addressBooks</code></td>
      <td>
        <ul>
          <li><a href="scripts/background-script.js#L429"><code>messenger.addressBooks.list()</code></a> lists address books for an <code>addressbook=</code> detection rule.</li>
          <li><a href="scripts/background-script.js#L432"><code>messenger.contacts.list()</code></a> reads contacts from the selected address book and compares their email addresses with recipients.</li>
          <li><a href="scripts/background-script.js#L449"><code>messenger.addressBooks.list()</code></a> lists address books for a <code>mailinglist=</code> detection rule.</li>
          <li><a href="scripts/background-script.js#L451"><code>messenger.mailingLists.list()</code></a> finds the configured mailing list.</li>
          <li><a href="scripts/background-script.js#L454"><code>messenger.mailingLists.listMembers()</code></a> reads the mailing list members and compares their email addresses with recipients.</li>
        </ul>
      </td>
    </tr>
  </tbody>
</table>
