Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873906;
	b=qICOJYatYCPXkTqqKzBVR2G+II4rxUojTum21mabRH8xXkOhsAzlfDI2Tgw2zhFXm61R
	 JXuiL1T/R0zEJYha3s472kCcpsGmqrLd6rmkcY6O9dCu3JXtG5GdsexPP6XkHnJtwZSBs
	 L8n81ZWRRhbe/pYQmlt2f9RmPyhhn9wPEWIAtbs/RAFyULFqZb3HXdTHJVGRr0jf4eOiO
	 g6APqkMQqvN0Uwm3sPn9tErs23AG7iKPjpWvxHiMTEpQ9Hw1dJuMkpf++Fxt3So+O9NT3
	 NGhS7SvOWyY3OZs45Un/r47Vf/lynoT+r1lvAcpFo59BLrE74Wni6CVkHtQFRHro/9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873906;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=IxGlMCBL/AKMwoWAw0TJDj8+ivV3VqeXovPaLzRjkTo=;
	b=gt/iZ+XM1L3lyJNagDZzVEbNc8SUqRnlgQEKvB685rh30Nh2hrPODcBkb6vByTnq/jJu
	 UsT9f4t01osTcVV4tyGMoNNphBBxTKdnfz7F2S8m6rQgA27Y/gZAVBEAzA143cFtiQKW3
	 kThg0m7vhIG8ZU+pBoLD9EsJqauQy7pZ30IFs3u1lD9f4A71OI1TPPxweiwjDWC3lQJCQ
	 2T8W3AxiYvGz5dPIOBwiflPZG7NpMeXe+PaOZ02V+cio5b/bCGXO29kd6KkJ1Fdd1tQ9C
	 1Wy5spbFES579wiQi+EZ9zJMQ8wnENzwfbJHpcYdp/rGYl8pZblUTAUSmqmT3v69DcQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fKPUzUbd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A17AA6073532;
	Mon, 21 Dec 2026 17:25:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fKPUzUbd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E5DE51F000DA;
	Mon, 21 Dec 2026 17:25:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797873906;
	bh=IxGlMCBL/AKMwoWAw0TJDj8+ivV3VqeXovPaLzRjkTo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=fKPUzUbdu0w9S8aegoGeLar72KL2sImGYuq8wWwuPSF5y7em6WXkEQLv/b75JBtjz
	 vL69fqxz+a+W+qHGWWb4vz52RYPlwa2EYE/+1HU0aN9pr0HBmolxO6b4RCvMfIisCz
	 Qr3VBIKgt4zUvy6hfQfHhiS02spZ97mlg97p6AAt2mtytGKBKNL3mQw2wn46ii0Ugd
	 ARHfHeE4CyHpsSDzSPn+cRMK8i0CuFsJEhjYYsRlfSYT3wmgamQXxYk9cCqwuBlsL6
	 m7/BBUGAD/yp18Kqosai+Z5EWe04nsYBkzzsHFlhKVm7Ufo1TU9Osu9KddRkULu9XI
	 UQfCu2AU4gIsg==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Jeff Johnson <jeff.johnson@oss.qualcomm.com>,
	Johannes Berg <johannes.berg@intel.com>,
	Sasha Levin <sashal@kernel.org>,
	johannes@sipsolutions.net,
	davem@davemloft.net,
	edumazet@google.com,
	kuba@kernel.org,
	pabeni@redhat.com,
	linux-wireless@vger.kernel.org,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3] wifi: cfg80211: fix kernel-doc %field -> @field cross-references
Date: Mon, 21 Dec 2026 11:54:58 -0500
Message-ID: <20261221171316.1184659-383-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261221171316.1184659-1-sashal@kernel.org>
References: <20261221171316.1184659-1-sashal@kernel.org>
X-Mailing-List: patches@lists.linux.dev
List-Id: <patches.lists.linux.dev>
List-Post: <mailto:patches@lists.linux.dev>
List-Help: <mailto:patches+help@lists.linux.dev>
List-Subscribe: <mailto:patches+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:patches+unsubscribe@lists.linux.dev>
List-Owner: <mailto:patches+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-stable: review
X-Patchwork-Hint: Ignore
X-stable-base: Linux 7.3.10
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From: Jeff Johnson <jeff.johnson@oss.qualcomm.com>

[ Upstream commit 0fdd10cac4425bf5ee818aac1c1c0c8ced3ebf75 ]

Struct field cross-references in kernel-doc use @field, not %field (which
is for constants and #defines). Fix eight instances, while also correcting
%elems -> @elem naming in cfg80211_mbssid_elems and cfg80211_rnr_elems.

Assisted-by: LLM
Signed-off-by: Jeff Johnson <jeff.johnson@oss.qualcomm.com>
Link: https://patch.msgid.link/20261007-cfg80211-kdoc-v1-1-157b358b291f@oss.qualcomm.com
Signed-off-by: Johannes Berg <johannes.berg@intel.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

I recommend backporting `0fdd10cac442` to the checked-out **v7.3.6**
tree under the documentation-fix exception. Both array descriptions tell
readers to look for `elems`, while the structures declare `elem[]`. I
verified that the original patch applies cleanly and corrects the
generated documentation at all eight sites. The other six edits change
formatting only. [Local cfg80211 header](/home/sasha/linux-
cve/include/net/cfg80211.h:1413)

### Phase 1 — Commit message

| Step | Record: |
|---|---|
| 1.1 Subject | Subsystem `wifi: cfg80211`. Action `fix`. The stated
intent is to correct kernel-doc references to structure members. |
| 1.2 Tags | `Assisted-by: LLM` · `Signed-off-by: Jeff Johnson
<jeff.johnson@oss.qualcomm.com>` · `Link:` [original submission](https:/
/patch.msgid.link/20261007-cfg80211-kdoc-v1-1-
157b358b291f@oss.qualcomm.com) · `Signed-off-by: Johannes Berg
<johannes.berg@intel.com>`. These are all the trailers. |
| 1.3 Body | The author identifies eight instances of constant-style
markup on member names. Two also use the wrong identifier. The message
gives no affected version, diagnostic, or runtime symptom. |
| 1.4 Hidden fix | The member-name correction is explicit and
independently verifiable. The diff contains no hidden change to
executable code. |

### Phase 2 — Diff

**2.1 Record:** One file, `include/net/cfg80211.h`, with eight additions
and eight deletions. All changed lines are inside six structure
documentation blocks. No function or declaration changes.

**2.2 Record:** The edits cover the following member descriptions.

| Structure | Before → after |
|---|---|
| `cfg80211_mbssid_elems` | `cnt` refers to `%elems` → `@elem`, matching
the declared array. |
| `cfg80211_rnr_elems` | The same correction to its `cnt` description. |
| `cfg80211_scan_info` | `tsf_bssid` refers to `%scan_start_tsf` →
`@scan_start_tsf`. |
| `cfg80211_inform_bss` | The `parent_tsf` and `parent_bssid`
descriptions switch their reciprocal references from `%` to `@`. |
| `cfg80211_nan_local_sched` | Both `schedule` and `n_channels` refer to
`%nan_channels` → `@nan_channels`. |
| `cfg80211_nan_non_evac_channels` | `n_channels` refers to `%chandefs`
→ `@chandefs`. |

**2.3 Record:** This is a documentation correctness bug. The local
generator emits inline literals for the old `%` forms and bold member
names for the new `@` forms. Neither form generates a hyperlink here.
The two `elem` corrections change what the reader sees as well as how it
is formatted. [Kernel-doc markup guide](/home/sasha/linux-
cve/Documentation/doc-guide/kernel-doc.rst:424)

**2.4 Record:** Every replacement matches its local declaration. A
before-and-after kernel-doc run changed exactly the eight expected
output lines. The patch has no runtime regression path.

### Phase 3 — Git history

**3.1 Record:** Line-specific blame identified five introducing commits.
Release-tag ancestry established when each entered the history relevant
to this checkout.

| Affected text | Introducing commit | First release |
|---|---|---|
| Scan and parent timestamp references | `1d76250bd34a` | v4.8 |
| MBSSID `elems` | `dc1e3cb8da8b` | v5.16 |
| RNR `elems` | `dbbb27e183b1` | v6.4 |
| Local NAN schedule references | `6e78b70c9a3d` | v7.1 |
| Non-evacuable NAN channel reference | `ffc44913f1a7` | v7.3.6 in this
tree. The structure is absent from v7.3.5. |

| Step | Record: |
|---|---|
| 3.2 Fixes target | No `Fixes:` trailer. Blame and ancestry provided
the provenance above. |
| 3.3 Related changes | The recent header history includes
`ffc44913f1a7`, which supplies the structure used by the last hunk. It
is present at `HEAD`. |
| 3.4 Author | Jeff Johnson maintains wireless drivers including ath11k
and ath12k and previously corrected cfg80211 kernel-doc in
`62cc206cb18b`. Johannes Berg is the listed cfg80211 maintainer and
signed off this commit. [MAINTAINERS](/home/sasha/linux-
cve/MAINTAINERS:112) |
| 3.5 Prerequisites | All referenced members exist. The candidate names
no prerequisite, and applying the exact diff required no preparatory
change. |

### Phase 4 — Mailing list

| Step | Record: |
|---|---|
| 4.1 Discussion and revisions | `b4 dig` matched the exact patch ID. It
found one revision, v1, dated October 7, 2026. The retrieved thread
contained only the submission, with no reviewer objection, requested
change, or stable nomination. [Original
thread](https://lore.kernel.org/linux-
wireless/20261007-cfg80211-kdoc-v1-1-157b358b291f@oss.qualcomm.com/) |
| 4.2 Recipients | `b4 dig -w` listed Jeff Johnson, Johannes Berg,
`linux-wireless`, and `linux-kernel`. Berg’s sign-off is recorded in
Git. There is no `Reviewed-by:` trailer. |
| 4.3 Bug report | The author says the issue surfaced during review of
another feature. The link leads to the patch submission. It supplies no
separate user report or affected-user count. |
| 4.4 Series | `b4 dig -a`, the thread, and the author/subject archive
search identified a standalone patch. |
| 4.5 Stable discussion | The archive-wide subject search returned only
the wireless submission. Stable-list-specific requests returned HTTP
errors, so a separate stable discussion remains unverified. |

### Phase 5 — Code semantics

| Step | Record: |
|---|---|
| 5.1 Functions | None modified or added. The six affected structures
are listed in Phase 2. |
| 5.2 Callers | No changed function has callers to trace. The relevant
consumer is kernel-doc. |
| 5.3 Callees | No changed line invokes a function or performs I/O,
allocation, or locking. |
| 5.4 Reachability | The verified path is header comment → kernel-doc →
generated reStructuredText. There is no affected syscall, driver
operation, or interrupt path. |
| 5.5 Similar patterns | Neighboring descriptions already use
`@short_ssid`, `@chain_signal`, and `@nan_channels` for member
references. [Local examples](/home/sasha/linux-
cve/include/net/cfg80211.h:3170) |

### Phase 6 — Local applicability

| Step | Record: |
|---|---|
| 6.1 Presence | `git describe HEAD` returned `v7.3.6` at
`1a0388846138`. All eight original references and all six declarations
are present. |
| 6.2 Application | `git apply --check --verbose` passed. Four hunks
moved by line offsets only. The patch also applied to a copy of the
`HEAD` header with fuzz disabled. |
| 6.3 Equivalent fix | All eight old references remain in the checked-
out header. The path-limited history search found no equivalent
correction. |

### Phase 7 — Subsystem

| Step | Record: |
|---|---|
| 7.1 Criticality | **IMPORTANT** subsystem, 802.11 wireless
configuration. This particular change affects its driver API
documentation. [cfg80211 documentation](/home/sasha/linux-
cve/Documentation/driver-api/80211/cfg80211.rst:102) |
| 7.2 Activity | The last 20 local `net/wireless` commits include
cfg80211 and nl80211 changes to regulatory handling, scanning, and NAN.
Direct inspection established which structures this checkout contains. |

### Phase 8 — Impact and risk

| Step | Record: |
|---|---|
| 8.1 Population | Developers reading the cfg80211 header or its
generated API documentation. |
| 8.2 Trigger | Reading or generating the affected descriptions exposes
the error. Privilege, hardware, and timing are irrelevant. |
| 8.3 Severity | **LOW.** Two descriptions give a nonexistent member
name. Six others use inconsistent formatting. Kernel-doc completed
without diagnostics both before and after. |
| 8.4 Risk versus benefit | Modest, demonstrated benefit for
documentation readers. Regression risk is very low because the patch
changes only comments, and the generated output was checked. |

### Phase 9 — Stable decision

**9.1 Record:** The evidence for backporting is the two incorrect member
names, exact local applicability, and verified documentation output. The
limiting factor is severity: six edits are formatting-only, and no build
or runtime failure was demonstrated. Separate stable-list discussion
remains unverified and carries no weight in the decision.

**9.2 Record:** The requested stable criteria give the following
results. The local rules exclude trivial edits without user benefit. The
corrected array name supplies a concrete benefit to readers. [Local
stable-kernel rules](/home/sasha/linux-cve/Documentation/process/stable-
kernel-rules.rst:10)

| Criterion | Result | Evidence |
|---|---|---|
| Obviously correct and tested | PASS | Matched each member to its
declaration and compared kernel-doc output. |
| Fixes a real bug affecting users | PASS | Two generated descriptions
identify the array as `elems` instead of `elem`. |
| Fixes an important operational issue | FAIL | The demonstrated impact
is documentation accuracy, severity LOW. |
| Small and contained | PASS | Eight comment lines replaced in one
header. |
| No new feature or API | PASS | Every C declaration is unchanged. |
| Applies to the local tree | PASS | Clean application to v7.3.6 with
zero fuzz. |

**9.3 Record:** The requested **documentation-fix exception** applies.

**9.4 Record:** Backport the commit to this checkout. The deciding
evidence is the correction of a real identifier in both array
descriptions.

### Verification

| Phase | Actions and results |
|---|---|
| 1 | Located the exact subject in path-limited `origin/master` history.
Read the commit body and all four trailers. Verified upstream ancestry
with `git merge-base --is-ancestor`. |
| 2 | Inspected `git show --numstat`, every hunk, the six local
declarations, and the kernel-doc guide. Ran `scripts/kernel-doc -rst
-Werror` for all six structures before and after applying the patch to a
temporary copy. Both runs exited zero with empty stderr. Their outputs
differed on exactly eight lines. |
| 3 | Blamed the affected lines, read the introducing commit subjects,
checked each commit against adjacent release tags and `HEAD`, and
inspected path-limited header and author histories. Checked maintainer
entries and confirmed the last NAN structure is absent from v7.3.5. |
| 4 | Ran `b4 dig` by commit, then with `-a`, `-w`, and `-m`. Read the
saved thread. Direct web fetches failed, but b4 recovered the
submission. An initial b4 archive query needed configuration
initialization. The retried author and global subject queries found the
submission. Stable-specific queries returned HTTP 403/404. |
| 5 | Inspected the diff, searched the local header for sibling member
references, checked the cfg80211 documentation directives, and exercised
the documentation consumer directly. |
| 6 | Cross-checked `git describe HEAD` against the Makefile version.
Searched `HEAD` for the eight old references, checked recent file
history, and ran `git apply --check --verbose`. A final `git diff
--exit-code HEAD -- include/net/cfg80211.h` confirmed the checkout’s
header was unchanged. |
| 7 | Read the 802.11 `MAINTAINERS` entry and the most recent 20 path-
limited `net/wireless` commits. |
| 8 | Used the comment-only diff and the generated-output comparison to
establish the affected audience, reader-visible error, and low severity.
|
| 9 | Read the checkout’s stable rules and applied the documentation
exception specified in the request. The initial sandbox and temporary-
file checks encountered exhausted `/tmp` inodes. The local checks
completed using approved read access and workspace scratch space. |

**YES**

 include/net/cfg80211.h | 16 ++++++++--------
 1 file changed, 8 insertions(+), 8 deletions(-)

diff --git a/include/net/cfg80211.h b/include/net/cfg80211.h
index 9aa818492c557..f72595af35ad2 100644
--- a/include/net/cfg80211.h
+++ b/include/net/cfg80211.h
@@ -1410,7 +1410,7 @@ struct cfg80211_mbssid_config {
 /**
  * struct cfg80211_mbssid_elems - Multiple BSSID elements
  *
- * @cnt: Number of elements in array %elems.
+ * @cnt: Number of elements in array @elem.
  *
  * @elem: Array of multiple BSSID element(s) to be added into Beacon frames.
  * @elem.data: Data for multiple BSSID elements.
@@ -1427,7 +1427,7 @@ struct cfg80211_mbssid_elems {
 /**
  * struct cfg80211_rnr_elems - Reduced neighbor report (RNR) elements
  *
- * @cnt: Number of elements in array %elems.
+ * @cnt: Number of elements in array @elem.
  *
  * @elem: Array of RNR element(s) to be added into Beacon frames.
  * @elem.data: Data for RNR elements.
@@ -2904,7 +2904,7 @@ struct cfg80211_ssid {
  * @scan_start_tsf: scan start time in terms of the TSF of the BSS that the
  *	wireless device that requested the scan is connected to. If this
  *	information is not available, this field is left zero.
- * @tsf_bssid: the BSSID according to which %scan_start_tsf is set.
+ * @tsf_bssid: the BSSID according to which @scan_start_tsf is set.
  * @aborted: set to true if the scan was aborted for any reason,
  *	userspace will be notified of that
  */
@@ -3164,8 +3164,8 @@ enum cfg80211_signal_type {
  *	ktime_get_boottime_ns() is likely appropriate.
  * @parent_tsf: the time at the start of reception of the first octet of the
  *	timestamp field of the frame. The time is the TSF of the BSS specified
- *	by %parent_bssid.
- * @parent_bssid: the BSS according to which %parent_tsf is set. This is set to
+ *	by @parent_bssid.
+ * @parent_bssid: the BSS according to which @parent_tsf is set. This is set to
  *	the BSS that requested the scan in which the beacon/probe was received.
  * @chains: bitmask for filled values in @chain_signal.
  * @chain_signal: per-chain signal strength of last received BSS in dBm.
@@ -4232,9 +4232,9 @@ struct cfg80211_nan_channel {
  *
  * This struct defines NAN local schedule parameters
  *
- * @schedule: a mapping of time slots to chandef indexes in %nan_channels.
+ * @schedule: a mapping of time slots to chandef indexes in @nan_channels.
  *	An unscheduled slot will be set to %NL80211_NAN_SCHED_NOT_AVAIL_SLOT.
- * @n_channels: number of channel definitions in %nan_channels.
+ * @n_channels: number of channel definitions in @nan_channels.
  * @nan_avail_blob: pointer to NAN Availability attribute blob.
  *	See %NL80211_ATTR_NAN_AVAIL_BLOB for more details.
  * @nan_avail_blob_len: length of the @nan_avail_blob in bytes.
@@ -4262,7 +4262,7 @@ struct cfg80211_nan_local_sched {
  * This struct defines the set of NAN local schedule channels that must not
  * be evacuated for concurrent operations.
  *
- * @n_channels: number of channel definitions in %chandefs.
+ * @n_channels: number of channel definitions in @chandefs.
  * @chandefs: array of channel definitions that must not be evacuated. Each
  *	must match a channel of the current local schedule.
  */
-- 
2.53.0

