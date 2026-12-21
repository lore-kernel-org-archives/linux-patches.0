Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874525;
	b=X0TbO3+hu6azWCxmeqEBMeN/8zwdxMXMa+eI16EgX6Eq6+zKP99ykNwgzbIJSPdiUT36
	 8vvsNstM2rnDhYyVKSno4DPlZ05ZBI620YfeuTgN4sK4RdCNzz93K+r/6KjHkhIT1VLwf
	 ikCMMoDxZhyTn59r0xE3G5t4ETCB2pTmLmR0s6dX8ofCLOqyjANY407QQtsLOKIdRIYUK
	 wcZpXDBk5QsHlOezUOIgZsBkc6r9qvCqDRjLel7Bf8a9OWQLim0UNQZEeDzLmlOJF3vt2
	 P4DqPJFUXMGVb2hX86UNqQyN7ZYUl0Yckxe8e4Z4z098zVVKZYkUIIOyM3JUO+HZiRw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874525;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=ZmBn8gBFLsfBCh9wIo/MJLw1rFEmDugCmgbKMQE7hvQ=;
	b=AsffNMKovlS9XK7egsXVOCbw7rbcXrH+ueig+lM5BijRWqoP6QXUcfIkUhn+DS9ua16F
	 0SXKpX0uEYPZ2aFaVylHT9CKenwjuzEVPtr7IE7WUkL/qEOvOE7gaQgtJoeGFp9NFGMox
	 Kg99/zNeRLdiYwchlxb8z/5XmF9gOJ/r0neoBcd08tjkisx7cJckjuTfnJXI7w4+sznOX
	 kIkh5CQQhhFiGSpsi5yL4WXsVe3ZtSNBBmRArzHmxp4bVjZZNgdkM8aMa2Y21u5qGA0EE
	 AxNkwm59ExNYDlOadkoKOc2FjwKtYRc3K1K7FNiDlHoDDsxcLfS9uA6Nt3oNnQUOlfQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FBUJUFNv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A96F61244AD;
	Mon, 21 Dec 2026 17:35:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FBUJUFNv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1767C1F000DE;
	Mon, 21 Dec 2026 17:35:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874524;
	bh=ZmBn8gBFLsfBCh9wIo/MJLw1rFEmDugCmgbKMQE7hvQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=FBUJUFNvooeZrNzoIfCuouU4el5r36A3Gim6hMvaixG96zmR2fbg4MKWagXxwiVjo
	 YJb8tQkh8Flc9lxKW8LsrlNX5g5Xopw7B5mnAnoCWwO/iRMtmoKEfpZ3leYAItByCD
	 1+GYoupudX25OueBrYS1wASqHlxcjjLwW1evtEM8oMf7xS9/Um/P4BfAAo7jiXxIGJ
	 oN8wTobFuGow3O5DxDnCI2jUyz3TWynXnGZXi7lI0sDAjSSoIq/aULYGmIrNKeBo1x
	 ymciWI6VMz5BwvHsUUX1q/zkivDDYCdejOnKhVXAAPV8eun9SnluvE+ndUsfDl2KaC
	 sk8on4fN1wzLg==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Jakub Kicinski <kuba@kernel.org>,
	Sasha Levin <sashal@kernel.org>,
	corbet@lwn.net,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.18] netlink: specs: netdev: update doc for xsk tx-checksum and zc-max-segs
Date: Mon, 21 Dec 2026 12:00:32 -0500
Message-ID: <20261221171316.1184659-717-sashal@kernel.org>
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

From: Jakub Kicinski <kuba@kernel.org>

[ Upstream commit 8050e0efd4cf6276605bc3cfa60ebd543896fecf ]

Minor touch ups to the XSK-related doc strings in the netdev spec.

Tx checksum is (obviously?) Layer 4 (TCP/UDP), not Layer 3 (IP).

The xdp_zc_max_segs change is more subtle, I guess, but to kernel devs
saying "frags" may sound like the number of skb frags. The value includes
the head in this case. The default of 1 means single buffer, XDP_USE_SG
sockets are refused when it is 1. Let's use the word "buffer" instead
of "frag".

Link: https://patch.msgid.link/20260916021608.1702731-1-kuba@kernel.org
Signed-off-by: Jakub Kicinski <kuba@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

Backport `8050e0efd4cf6` to the checked-out **v7.3.6** tree. Its netdev
specification misidentifies AF_XDP transmit checksum offload as an L3
operation and leaves the zero-copy buffer limit ambiguous. Both
corrections match the local implementation. The patch applies cleanly,
regenerates the expected headers, and leaves the generated kernel code
byte-for-byte identical.

### Phase 1 — Commit message

- **1.1 Record:** The subsystem is `netlink: specs: netdev`. The action
  is `update`, specifically to correct two AF_XDP capability
  descriptions.
- **1.2 Record:** The complete trailers are `Signed-off-by: Jakub
  Kicinski <kuba@kernel.org>` and the `Link` to the [original submission
  ](https://patch.msgid.link/20260916021608.1702731-1-kuba@kernel.org).
- **1.3 Record:** The author identifies the checksum as transport-layer
  TCP/UDP and explains that the segment limit includes the head buffer.
  The message gives one concrete example: a limit of `1` means single-
  buffer operation. It names no affected release and reports no crash or
  failed application.
- **1.4 Record:** “Minor touch ups” understates a factual documentation
  fix. The checksum layer determines which packet field an application
  expects the device to fill. Whether the head counts determines how to
  interpret the advertised limit.

### Phase 2 — Diff

- **2.1 Record:** `Documentation/netlink/specs/netdev.yaml` changes by
  +3/−2. `include/uapi/linux/netdev.h` and
  `tools/include/uapi/linux/netdev.h` each change by +1/−1. Total
  **+5/−4**, across four hunks. No function changes.
- **2.2 Record:** The first YAML hunk changes `L3` to `L4`. The second
  defines `xdp-zc-max-segs` as the maximum buffers **per packet,
  including the head**. Each header hunk makes the matching checksum
  comment correction. The attribute remains `u32` with minimum `1`, and
  the checksum flag retains value `2`.
- **2.3 Record:** The defect is in the description of an existing
  userspace interface. The patch corrects how readers interpret two
  values the kernel already reports.
- **2.4 Record:** The changes are surgical. Comparing parsed YAML found
  exactly two changed `doc` values. Both headers produced identical
  preprocessor output before and after the patch.

### Phase 3 — Git history

- **3.1 Record:** Blame traces the checksum wording in all three files
  to `48eb03dd26304`, first released in v6.8. The fragment wording comes
  from `13ce2daa259a3`, first released in v6.6. Both introducing commits
  are ancestors of local `HEAD`.
- **3.2 Record:** There is no `Fixes` trailer. Inspection of the two
  blame commits independently confirmed that they introduced TX checksum
  metadata and the zero-copy segment attribute, respectively.
- **3.3 Record:** The related commit `e5c157f081abf` exposed `xdp-zc-
  max-segs` in the YNL device reply and retained the fragment wording.
  Recent changes to these files include page-pool and device-memory
  work. None supplies a missing prerequisite.
- **3.4 Record:** `MAINTAINERS` lists Jakub Kicinski under `NETWORKING
  [GENERAL]`, covering `Documentation/netlink/`. His path-limited
  history includes other netlink specification corrections, including
  `496a3e469fe0f` and `d9a8d1dc40a65`.
- **3.5 Record:** The candidate introduces no symbol or dependency. The
  fields it describes and the header generator are present locally. The
  patch works standalone.

### Phase 4 — Mailing-list evidence

- **4.1 Record:** `b4 dig` matched the exact patch ID. `-a` found one
  revision, v1. The recovered thread contains the submission and a
  Patchwork bot reply. It contains no human review comments, objection,
  change request, or stable nomination. [Original thread](https://lore.k
  ernel.org/netdev/20260916021608.1702731-1-kuba@kernel.org/T/)
- **4.2 Record:** `b4 dig -w` confirmed that recipients included the
  netdev and BPF lists, David Miller, Eric Dumazet, Paolo Abeni, Simon
  Horman, and AF_XDP contributor Stanislav Fomichev. The thread records
  no independent review or test endorsement.
- **4.3 Record:** The commit link resolves through `b4` to the patch
  submission. It supplies no separate bug report, reproducer, or
  affected-user count.
- **4.4 Record:** The archive shows a single unnumbered `[PATCH net-
  next]` submission. There are no companion patches in the thread.
- **4.5 Record:** Stable-list searches by subject and by the two
  documentation issues found no matching discussion. Direct archive web
  access failed, so a differently worded stable discussion remains
  unverified.

### Phase 5 — Code semantics

- **5.1 Record:** No function is added or modified. I traced the
  existing reporting, checksum, and bind paths to verify the prose.
- **5.2 Record:** The netdev `dev-get` single-device and dump handlers
  both call `netdev_nl_dev_fill()`. Device notifications use the same
  helper. It sets the checksum capability when the driver provides
  `tmo_request_checksum` and reports `xdp_zc_max_segs` for zero-copy-
  capable devices. [Netdev reporting code](/home/sasha/linux-
  cve/net/core/netdev-genl.c:35)
- **5.3 Record:** `xsk_tx_metadata_request()` passes `csum_start` and
  `csum_offset` to the driver. The in-tree hardware metadata selftest
  sets the start after the IP header and the destination to `struct
  udphdr.check`, a concrete L4 example. The TX descriptor loop counts
  the first descriptor toward the segment limit. [Checksum
  dispatch](/home/sasha/linux-cve/include/net/xdp_sock_drv.h:311) · [UDP
  example](/home/sasha/linux-
  cve/tools/testing/selftests/bpf/xdp_hw_metadata.c:415) · [Descriptor
  counting](/home/sasha/linux-cve/net/xdp/xsk_queue.h:285)
- **5.4 Record:** Userspace can query both capabilities through `dev-
  get`. On bind, `xsk_bind()` reaches `xp_assign_dev()`. With
  `XDP_USE_SG` and a limit of `1`, forced zero-copy fails with
  `-EOPNOTSUPP`. A bind that permits copy mode can fall back
  successfully. This qualifies the commit message’s shorthand about
  sockets being refused. [Bind check](/home/sasha/linux-
  cve/net/xdp/xsk_buff_pool.c:223) · [Copy fallback](/home/sasha/linux-
  cve/net/xdp/xsk_buff_pool.c:268)
- **5.5 Record:** The local TX metadata guide already specifies L4. The
  AF_XDP guide already explains that `1` means single-buffer zero-copy
  and `>=2` permits multi-buffer operation. The patch brings the netlink
  reference into agreement with both. [TX metadata
  guide](/home/sasha/linux-cve/Documentation/networking/xsk-tx-
  metadata.rst:50) · [AF_XDP capability guide](/home/sasha/linux-
  cve/Documentation/networking/af_xdp.rst:739)

### Phase 6 — Applicability to the checkout

- **6.1 Record:** `git describe HEAD` returned `v7.3.6` at
  `1a0388846138e`. Both original descriptions are present in the local
  specification, and both header copies contain the L3 comment.
  [Checksum entry](/home/sasha/linux-
  cve/Documentation/netlink/specs/netdev.yaml:83) · [Buffer-limit
  entry](/home/sasha/linux-
  cve/Documentation/netlink/specs/netdev.yaml:120)
- **6.2 Record:** `git apply --check --verbose` passed for all three
  files. Applying the patch to temporary copies and running the local
  YNL generator reproduced both patched UAPI headers exactly. The
  generated kernel source and header matched the checkout byte-for-byte.
  No backport adjustment is needed.
- **6.3 Record:** The older YNL change and the separate networking
  guides provide related information. The two incorrect or ambiguous
  descriptions remain in the local netdev reference.

### Phase 7 — Subsystem

- **7.1 Record:** **IMPORTANT** — the affected interface is networking
  capability discovery for AF_XDP applications and tools.
- **7.2 Record:** The latest 20 commits under
  `Documentation/netlink/specs` show active development, including
  attribute validation and documentation changes. Blame establishes that
  these particular descriptions date to 2023.

### Phase 8 — Impact and risk

- **8.1 Record:** The affected readers are AF_XDP developers and users
  of netdev capability information. The in-tree YNL test displays both
  `xsk-features` and `xdp-zc-max-segs`. [Userspace
  consumer](/home/sasha/linux-cve/tools/net/ynl/tests/netdev.c:49)
- **8.2 Record:** The issue arises when interpreting a capability query
  or consulting the headers. The `dev-get` operations require no
  `CAP_NET_ADMIN` flag. Creating an AF_XDP socket separately checks
  `CAP_NET_RAW` in the relevant user namespace. Frequency of actual
  misinterpretation is unknown. [Query registration](/home/sasha/linux-
  cve/net/core/netdev-genl-gen.c:147) · [Socket
  creation](/home/sasha/linux-cve/net/xdp/xsk.c:2201)
- **8.3 Record:** **LOW severity.** The verified failure is incorrect
  interface guidance. The submission and thread document no runtime
  incident attributable to it.
- **8.4 Record:** The benefit is concrete and limited to readers of this
  interface. Regression risk is very low: the corrected spec validates,
  the UAPI declarations preprocess identically, and kernel code
  generation is identical.

### Phase 9 — Synthesis

- **9.1 Record:** In favor are two verifiable corrections to an existing
  interface, a clean application, and successful generation checks. The
  limiting evidence is low severity and the absence of a documented
  application failure. Incident frequency and any differently worded
  stable discussion remain unknown.
- **9.2 Record:** The six requested criteria evaluate as follows.

  | Criterion | Result | Evidence |
  |---|---|---|
  | Obviously correct and tested | PASS | Local implementation, UDP
  selftest source, schema validation, and header regeneration support
  the wording. |
  | Fixes a real user-facing bug | PASS | The specification names the
  wrong checksum layer and leaves the unit of a published limit
  ambiguous. |
  | Important runtime issue | FAIL | The demonstrated defect has low
  severity. |
  | Small and contained | PASS | +5/−4 across one specification and its
  two header copies. |
  | No new feature or API | PASS | Only two documentation values and
  their generated comments differ. |
  | Applies to this tree | PASS | Clean application and exact
  regeneration on v7.3.6. |

- **9.3 Record:** The requested **documentation-fix exception** applies.
  The local stable rules exclude trivial edits *without user benefit*.
  Correctly identifying a checksum field and defining a capability’s
  unit provide that benefit. [Local stable rules](/home/sasha/linux-
  cve/Documentation/process/stable-kernel-rules.rst:15)
- **9.4 Record:** The technical case supports inclusion in v7.3.6 on
  documentation merit. It requires neither a runtime failure claim nor a
  prerequisite patch.

### Verification

| Phase | Actions and results |
|---|---|
| 1 | Path-limited subject searches located the upstream object through
`v7.4-rc1`. `git show` and trailer extraction confirmed the subject,
body, author, link, and sign-off. |
| 2 | `git show --numstat --patch` verified every hunk and count.
Parsed-YAML comparison isolated the two `doc` fields. `cc -E -P`
comparisons verified identical declarations in both headers. |
| 3 | Ran line-limited `git blame` on all three files, inspected the
introducing commits and `e5c157f081abf`, and checked ancestry against
`HEAD` and adjacent release tags. Path-limited file, subject, and author
histories plus `MAINTAINERS` established the history and author role. |
| 4 | Ran `b4 dig -c`, `-a`, `-w`, and `-m` and read the two-message
mbox. Direct web fetch failed and archive GETs returned HTTP 403,
including a retry. A corrected `b4` archive query recovered the two
subject matches. Stable-filtered queries returned the archive’s no-match
HTTP 404. |
| 5 | Semcode was unavailable. Source searches and direct reads traced
netlink reporting, checksum dispatch, the UDP selftest, descriptor
counting, and bind fallback. Stale sample and driver paths in initial
searches were resolved against the checkout. |
| 6 | Checked the Makefile, `git describe HEAD`, target lines, and path-
limited history. Ran `git apply --check`, applied to temporary copies,
regenerated the UAPI and kernel files, and compared outputs. The three
checkout files remained clean. |
| 7 | Checked subsystem ownership and the latest 20 path-limited
specification commits. |
| 8 | Inspected the YNL userspace consumer, Generic Netlink permission
checks, AF_XDP socket creation, and the default segment limit of `1`.
User incidence is **unverified**. |
| 9 | Read the checkout’s stable rules and confirmed upstream ancestry.
Validation covered documentation, code generation, and header
preprocessing. No hardware test was run. |

**YES**

 Documentation/netlink/specs/netdev.yaml | 5 +++--
 include/uapi/linux/netdev.h             | 2 +-
 tools/include/uapi/linux/netdev.h       | 2 +-
 3 files changed, 5 insertions(+), 4 deletions(-)

diff --git a/Documentation/netlink/specs/netdev.yaml b/Documentation/netlink/specs/netdev.yaml
index 0562ba1f567aa..4303593e5003c 100644
--- a/Documentation/netlink/specs/netdev.yaml
+++ b/Documentation/netlink/specs/netdev.yaml
@@ -80,7 +80,7 @@ definitions:
       -
         name: tx-checksum
         doc: >-
-          L3 checksum HW offload is supported by the driver.
+          L4 checksum HW offload is supported by the driver.
       -
         name: tx-launch-time-fifo
         doc: >-
@@ -118,7 +118,8 @@ attribute-sets:
         enum: xdp-act
       -
         name: xdp-zc-max-segs
-        doc: max fragment count supported by ZC driver
+        doc: max buffer count per packet supported by ZC driver,
+             including the head buffer
         type: u32
         checks:
           min: 1
diff --git a/include/uapi/linux/netdev.h b/include/uapi/linux/netdev.h
index 35ff083221c71..9026e0414fbe0 100644
--- a/include/uapi/linux/netdev.h
+++ b/include/uapi/linux/netdev.h
@@ -58,7 +58,7 @@ enum netdev_xdp_rx_metadata {
  * enum netdev_xsk_flags
  * @NETDEV_XSK_FLAGS_TX_TIMESTAMP: HW timestamping egress packets is supported
  *   by the driver.
- * @NETDEV_XSK_FLAGS_TX_CHECKSUM: L3 checksum HW offload is supported by the
+ * @NETDEV_XSK_FLAGS_TX_CHECKSUM: L4 checksum HW offload is supported by the
  *   driver.
  * @NETDEV_XSK_FLAGS_TX_LAUNCH_TIME_FIFO: Launch time HW offload is supported
  *   by the driver.
diff --git a/tools/include/uapi/linux/netdev.h b/tools/include/uapi/linux/netdev.h
index 35ff083221c71..9026e0414fbe0 100644
--- a/tools/include/uapi/linux/netdev.h
+++ b/tools/include/uapi/linux/netdev.h
@@ -58,7 +58,7 @@ enum netdev_xdp_rx_metadata {
  * enum netdev_xsk_flags
  * @NETDEV_XSK_FLAGS_TX_TIMESTAMP: HW timestamping egress packets is supported
  *   by the driver.
- * @NETDEV_XSK_FLAGS_TX_CHECKSUM: L3 checksum HW offload is supported by the
+ * @NETDEV_XSK_FLAGS_TX_CHECKSUM: L4 checksum HW offload is supported by the
  *   driver.
  * @NETDEV_XSK_FLAGS_TX_LAUNCH_TIME_FIFO: Launch time HW offload is supported
  *   by the driver.
-- 
2.53.0

