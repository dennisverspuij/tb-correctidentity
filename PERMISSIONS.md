# Thunderbird Extension Permissions

This table describes the uses of each permission declared in [`manifest.json`](manifest.json).

## Experiment API access

This add-on declares an `experiment_apis` API to detect recipient changes in compose windows. Although the API is used for this specific feature, Thunderbird treats Experiment APIs as privileged: they can access Thunderbird's core functions and bypass the normal WebExtension permission system. As a result, Thunderbird shows the **“Have full, unrestricted access to Thunderbird, and your computer”** prompt instead of requesting the listed permissions individually.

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
          <li><a href="scripts/background-script.js#L231"><code>messenger.accounts.list()</code></a> loads mail accounts and their identities during initialization.</li>
          <li><a href="scripts/background-script.js#L761"><code>messenger.identities.get()</code></a> retrieves the email address and settings of the identity selected for a compose window.</li>
        </ul>
      </td>
    </tr>
    <tr>
      <td><code>messagesRead</code></td>
      <td>
        <ul>
          <li><a href="scripts/background-script.js#L624"><code>messenger.messages.getFull()</code></a> reads the full original message, mainly to inspect additional headers.</li>
          <li><a href="scripts/background-script.js#L690"><code>messenger.messages.get()</code></a> reads the original message's author and recipient fields.</li>
          <li><a href="scripts/background-script.js#L702"><code>messenger.messages.getFull()</code></a> reads additional selected header fields from the original message.</li>
        </ul>
      </td>
    </tr>
    <tr>
      <td><code>compose</code></td>
      <td>
        <ul>
          <li><a href="scripts/background-script.js#L633"><code>messenger.compose.getComposeDetails()</code></a> reads identity and recipient information from compose windows.</li>
          <li><a href="scripts/background-script.js#L786"><code>messenger.compose.setComposeDetails()</code></a> changes the sender identity and removes a sender address from recipients when configured.</li>
          <li><a href="scripts/background-script.js#L899"><code>messenger.compose.onIdentityChanged</code></a> tracks whether the user or this extension changed the compose identity.</li>
          <li><a href="scripts/background-script.js#L900"><code>messenger.compose.onBeforeSend</code></a> shows the send confirmation and can cancel sending.</li>
          <li><a href="scripts/background-script.js#L901"><code>messenger.composeScripts.register()</code></a> registers <a href="scripts/compose.js"><code>compose.js</code></a> for compose windows.</li>
          <li><a href="scripts/background-script.js#L879"><code>messenger.compose.getComposeDetails()</code></a> detects whether an existing tab is a compose tab during startup.</li>
        </ul>
      </td>
    </tr>
    <tr>
      <td><code>storage</code></td>
      <td>
        <ul>
          <li><a href="scripts/background-script.js#L288"><code>messenger.storage.sync.get("guiState")</code></a> loads the saved UI state.</li>
          <li><a href="scripts/background-script.js#L309"><code>messenger.storage.sync.get("settings")</code></a> loads saved extension settings.</li>
          <li><a href="scripts/background-script.js#L826"><code>messenger.storage.sync.set()</code></a> saves updated settings and UI state.</li>
        </ul>
      </td>
    </tr>
    <tr>
      <td><code>addressBooks</code></td>
      <td>
        <ul>
          <li><a href="scripts/background-script.js#L430"><code>messenger.addressBooks.list()</code></a> lists address books for an <code>addressbook=</code> detection rule.</li>
          <li><a href="scripts/background-script.js#L433"><code>messenger.contacts.list()</code></a> reads contacts from the selected address book and compares their email addresses with recipients.</li>
          <li><a href="scripts/background-script.js#L450"><code>messenger.addressBooks.list()</code></a> lists address books for a <code>mailinglist=</code> detection rule.</li>
          <li><a href="scripts/background-script.js#L452"><code>messenger.mailingLists.list()</code></a> finds the configured mailing list.</li>
          <li><a href="scripts/background-script.js#L455"><code>messenger.mailingLists.listMembers()</code></a> reads the mailing list members and compares their email addresses with recipients.</li>
        </ul>
      </td>
    </tr>
  </tbody>
</table>
