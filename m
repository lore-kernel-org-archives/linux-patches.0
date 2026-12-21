Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874441;
	b=UIfmWtJ4U/7ZeBdBKJNsNl16zjFQeYVR9OThT+WAnWyKLZP2GfUH5baMPHi/QfmCHKa+
	 s1KA9IOJfm5gyv/xOhUen3eM0YpqQs3dJBxEFUVwSUCcbKMhcGo/bQhnRnqTAuQkUBd/p
	 KRxZUkfu7A3en4lFCvsJmFYRzja59PxRD36bUJlaE1f5DrA8/alSHnGFumUXKUxQkcIdf
	 D1E1tfBmdTUjfCxiMAgO/L7JCsybAjVg4+T87tmIdDksrmYxUALRhY1OmNzqOgjeXujWa
	 mkn4SCFEqEHMY0pwtc5arEAwoIrh1Bo0kWoY66djo4vJ8db57THGOiob+r9wpI/3q7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874441;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=oz7ftgAWiJqBfVGQHzd3witgEoBOjeEjkyn/Xaf1zA4=;
	b=NAZ8/ToSZN9XBXtULKDo11wOS+sJu3w2Zrn889xxK4vdTdgsNiniImbrqj5+Ol3Wy8B2
	 X/Lc5EDTFjXfV4ucI2gm97SIjAQIbl9+cdo8L/GcmsPR8B2s8ozN4FS4FKuwq2NqzT/Oz
	 1wkhrtA+B25Z+uowcrb6HuQGr6rkDp1yl6IS23mpFKdyxMqefdlv4jW4sb/g9p42uVc4B
	 h1GuyrZo2U5U5VIu/yD290Ap/CDRNBRbUssPX4vjmVLHK1hz9fNDIHT4QaTW3myp8J8Oq
	 6KgIuWNuhaN1m1dsvFh9mgRH9x1uT4PWp7LoKm3gA/Q08upwmRxa5xqjYEi34ZYB6Pg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FqQgoHoQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1793F60A5989;
	Mon, 21 Dec 2026 17:34:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FqQgoHoQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EE65E1F000E8;
	Mon, 21 Dec 2026 17:33:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874440;
	bh=oz7ftgAWiJqBfVGQHzd3witgEoBOjeEjkyn/Xaf1zA4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=FqQgoHoQRqUNgE7OkaEBP/a4fa2OM14fKCAXsU3wAaBsfDLeukuQXBbMTKNlA1tny
	 eiEAp6y5JEBxvgSqkt+6qaBpZWx/9i4GiP6eR/G1QnCPgCunmNJ6EoA/SW/ZeYw2lp
	 Q810939MHiMYBBhV3ukhL18mcRj/UIhFdxG/qP0w9bOg0/+iyj8ik5T3ZEGIcRZgiV
	 8TvRBvOWWYu7phRA0BauBntyr6d9ucUQERPGew6AYhAyA8b/Mt8dtXgbmQIbn8mT3T
	 DNCRpk3Qw0mjyIdiaFTh4k0ygCJYtjBYqR1fMbXcOXjfdim0NOWE3mjQLrHW4cRkA8
	 6poMDAyvkTrxA==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Samuel Moelius <sam.moelius@trailofbits.com>,
	Alexander Aring <aahringo@redhat.com>,
	David Teigland <teigland@redhat.com>,
	Sasha Levin <sashal@kernel.org>,
	ccaulfie@redhat.com,
	cluster-devel@redhat.com,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.1] dlm: validate userspace lock resource name length
Date: Mon, 21 Dec 2026 11:59:39 -0500
Message-ID: <20261221171316.1184659-664-sashal@kernel.org>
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

From: Samuel Moelius <sam.moelius@trailofbits.com>

[ Upstream commit 953753f8ae9b9d159d48acbf7ffec40366e7b0a1 ]

The DLM userspace device accepts a flexible resource name after
`struct dlm_write_request`.  `device_write()` bounded the total write
size, but did not verify that `i.lock.namelen` was covered by the bytes
actually supplied by the write.

A short `DLM_USER_LOCK` request can therefore claim a full
`DLM_RESNAME_MAXLEN` resource name while providing no name bytes.  The
request path later hashes and copies the claimed name length, reading
past the `memdup_user_nul()` allocation.

Reject non-conversion lock requests whose claimed resource name length
exceeds the flexible name payload supplied with the write.  Valid lock
requests with complete names are unchanged.  Track the payload length
before compat conversion so 32-bit requests keep using their own request
header size.

Assisted-by: Codex:gpt-5.5-cyber-preview
Acked-by: Alexander Aring <aahringo@redhat.com>
Signed-off-by: Samuel Moelius <sam.moelius@trailofbits.com>
Signed-off-by: Alexander Aring <aahringo@redhat.com>
Signed-off-by: David Teigland <teigland@redhat.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

This commit should be backported to the checked-out tree. It is v7.3.6,
the vulnerable `device_write()` path is present, and the fix is not.

The DLM userspace lock device lets a `DLM_USER_LOCK` write claim a
resource-name length that the write never supplied. The kernel then
hashes and copies that many bytes past the `memdup_user_nul()`
allocation. The patch rejects those short writes. Valid requests that
include the full name are unchanged.

## PHASE 1: COMMIT MESSAGE FORENSICS

**Step 1.1:** [dlm] [validate] userspace lock resource name length
against the bytes actually written.

**Step 1.2:** Tags present:
- Assisted-by: Codex:gpt-5.5-cyber-preview
- Acked-by: Alexander Aring <aahringo@redhat.com> (DLM maintainer)
- Signed-off-by: Samuel Moelius <sam.moelius@trailofbits.com>
- Signed-off-by: Alexander Aring <aahringo@redhat.com>
- Signed-off-by: David Teigland <teigland@redhat.com> (DLM maintainer)

No Fixes:, Reported-by:, Tested-by:, Cc: stable, or Link: tag. That
absence is expected for this review and is not a reason to reject the
patch.

**Step 1.3:** `device_write()` caps the total write at `sizeof(struct
dlm_write_request) + DLM_RESNAME_MAXLEN`, but it never checks that
`i.lock.namelen` is covered by the bytes after the header. A short
`DLM_USER_LOCK` can claim a full `DLM_RESNAME_MAXLEN` (64) name and
supply none. Later hashing and copying read past the `memdup_user_nul()`
buffer. Non-convert lock requests with `namelen` larger than the
supplied name, or larger than `DLM_RESNAME_MAXLEN`, are rejected with
`-EINVAL`. Payload length is recorded before the 32-bit compat
conversion so that path keeps its own header size.

**Step 1.4:** Not a hidden bug fix. The message describes an out-of-
bounds read and the check that closes it.

## PHASE 2: DIFF ANALYSIS

**Step 2.1:** One file, `fs/dlm/user.c`, function `device_write()`.
About 17 lines added. Single-file validation fix.

**Step 2.2:**
- Before: `name_payload` is not tracked. Compat computes a local
  `namelen` only to size the converted buffer. The claimed
  `i.lock.namelen` is passed through unchanged.
- After: `name_payload` is the extra bytes after the 32-bit header
  (compat) or the native header (64-bit and non-compat builds). For
  `DLM_USER_LOCK` without `DLM_LKF_CONVERT`, `namelen > name_payload` or
  `namelen > DLM_RESNAME_MAXLEN` returns `-EINVAL` before
  `device_user_lock()`.

**Step 2.3:** Memory safety. `namelen` is a `__u8` in `struct
dlm_lock_params` and is independent of the write length.
`memdup_user_nul()` allocates `count + 1` and copies only `count` bytes
(`mm/util.c`). `dlm_user_request()` calls `trace_dlm_lock_start()` and
then `set_lock_args()`, which rejects `namelen > 64` only after that
trace call. `request_lock()` then calls `find_rsb()`, which does
`jhash(name, len)`. `dlm_search_rsb_tree()` and `get_rsb_struct()`
`memcpy` that same length into the lookup key and `res_name[]`. A claim
of 1..64 with fewer name bytes is an unconditional heap out-of-bounds
read. A claim above 64 is rejected later by `set_lock_args()`, but
`trace_dlm_lock_start()` copies `namelen` bytes when that event is
enabled, and the maintainer called that out in review. Convert requests
skip the new check; `dlm_user_convert()` does not use the name. Orphan
adoption does not use `set_lock_args()` and compares `namelen` bytes, so
the same check covers it.

**Step 2.4:** The check matches how the name is appended: it starts at
`sizeof` the request header. Well-formed writers send `namelen` name
bytes, so they still pass. `error = -EINVAL` is set before `goto
out_free`. No new API, no lock, no change to the success path.
Regression risk is low.

## PHASE 3: GIT HISTORY

**Step 3.1:** `device_write()` comes from `597d0cae0f99f` (David
Teigland, 2006-07-13, "[DLM] dlm: user locks"). The total-size cap is
`2b75bc9121e54e` (2012-09-10, "dlm: check the maximum size of a request
from user"), which is an ancestor of HEAD. `memdup_user_nul()` arrived
in 2015/2016. The missing `namelen`-versus-payload check has been in
this tree the whole time. `git blame` on the current function shows no
later bounds check.

**Step 3.2:** No Fixes: tag. The gap is the original userspace write
path plus the 2012 total-size cap, which never compared `namelen` with
the flexible payload.

**Step 3.3:** `git log --oneline -20 -- fs/dlm/user.c` shows unrelated
lock, callback, and refcount work. Nothing adds `name_payload`. `git log
--grep='resource name' -- fs/dlm/user.c` only hits the older orphan-lock
commit. Standalone, not "patch X/Y".

**Step 3.4:** Author is Samuel Moelius (Trail of Bits). The patch was
acked and signed off by the DLM maintainers Alexander Aring and David
Teigland. It was merged in the dlm-7.4 pull, which is after this 7.3.6
tree.

**Step 3.5:** No prerequisite commit. It uses `DLM_USER_LOCK`,
`DLM_LKF_CONVERT` (`include/uapi/linux/dlmconstants.h`), and
`DLM_RESNAME_MAXLEN` (64), all already in this tree. The compat `#ifdef`
layout matches the patch.

## PHASE 4: MAILING LIST AND EXTERNAL RESEARCH

**Step 4.1:** The commit is not in this tree, so `b4 dig -c <sha>` could
not be used. lore.kernel.org returned an anti-bot challenge. The
original post is on LKML and openwall:

- https://lists.openwall.net/linux-kernel/2026/06/09/19
- Message-ID `<20260609001538.1235326.296e93c4065a.dlm-user-short-lock-
  name-oob@trailofbits.com>`
- https://lkml.iu.edu/2606.1/02553.html

One revision. No v2. No NAK.

**Step 4.2:** Sent to Alexander Aring, David Teigland,
gfs2@lists.linux.dev, and linux-kernel. Aring replied on 16 Jul 2026
(https://lists.openwall.net/linux-kernel/2026/07/16/2022) with Acked-by.
He noted that `set_lock_args()` already rejects `namelen >
DLM_RESNAME_MAXLEN`, but `trace_dlm_lock_start()` runs first and can
read past the buffer when that length is too large. He acked the patch
and left a broader parameter check as later cleanup. That cleanup is not
required for this fix.

**Step 4.3:** No separate bugzilla or syzbot report. The 7.4 pull
(https://lists.openwall.net/linux-kernel/2026/10/19/3254) describes the
series as fixes for invalid input found by static analysis, fuzzing, and
code review, "unlikely to be seen in normal usage." That means correct
libdlm clients do not hit it. A short write still hits it
deterministically.

**Step 4.4:** Standalone patch. The dlm-7.4 tag bundles other
independent DLM fixes. This hunk does not depend on them.
`fs/dlm/user.c` in that pull is +23 lines because other patches touch
the same file.

**Step 4.5:** No stable-list discussion or explicit `Cc: stable` found.
No follow-up reverting or correcting this hunk turned up.

## PHASE 5: CODE SEMANTIC ANALYSIS

**Step 5.1:** Modified function: `device_write()`.

**Step 5.2:** Callers are the misc file operations in the same file:
- lockspace device `.write = device_write` (`device_fops`)
- control device `.write = device_write` (`ctl_device_fops`, `/dev/dlm-
  control`)

Both are `write()` on a character device. `DLM_USER_LOCK` on the control
device has `proc == NULL` and is rejected inside the switch. The out-of-
bounds path is a write on a per-lockspace device opened by
`device_open()`.

**Step 5.3:** After the new check, `device_user_lock()` calls
`dlm_user_request()` or, with `DLM_LKF_ORPHAN`,
`dlm_user_adopt_orphan()`. `dlm_user_request()` traces, checks
arguments, then `request_lock()` → `find_rsb()` → `jhash` /
`dlm_search_rsb_tree()` / `get_rsb_struct()`.

**Step 5.4:** Reachable from userspace `write()` when `CONFIG_DLM` is
enabled and the caller can open a lockspace misc device. Creating that
device takes `CAP_SYS_ADMIN` (`device_create_lockspace()`). The node is
mode 0600: `miscdevice.mode` is left 0, and `devtmpfs` defaults to 0600
(`drivers/base/devtmpfs.c`). So the trigger is root, or anyone the admin
grants access to the node. It is not an unprivileged syscall on a
default install.

**Step 5.5:** The same "trust the embedded length" pattern exists for
network recovery names (`receive_rcom_lookup`), which other 7.4 patches
address separately. This patch only covers the userspace lock write. No
sibling change is required for it to be correct.

## PHASE 6: CROSS-REFERENCING AGAINST THE LOCAL TREE

**Step 6.1:** `git describe HEAD` is `v7.3.6` (`VERSION = 7`,
`PATCHLEVEL = 3`, `SUBLEVEL = 6`). `fs/dlm/user.c` `device_write()`
matches the pre-patch code. `git grep name_payload -- fs/dlm/user.c`
finds nothing. The bug is in this tree.

**Step 6.2:** The submitted diff context matches this file, including
the compat block. The hunk line numbers are off by one (upstream starts
the function at 511, this tree at 510). That is an offset-only apply,
not a rework.

**Step 6.3:** No other fix for this `namelen` gap is in the file
history.

## PHASE 7: SUBSYSTEM AND MAINTAINER CONTEXT

**Step 7.1:** `fs/dlm/`, the Distributed Lock Manager used by GFS2 and
clustered userspace. Config-specific (`CONFIG_DLM`, depends on INET,
SYSFS, CONFIGFS). Criticality: IMPORTANT for clusters that enable it,
peripheral for everyone else.

**Step 7.2:** The file is still actively maintained (recent refcount,
callback, and softirq changes in this tree's history). The bug itself is
old, not a regression from a commit that exists only after 7.3 branched.

## PHASE 8: IMPACT AND RISK

**Step 8.1:** Config-specific and device-specific. Affected systems are
those running DLM with a userspace lockspace device. Default node mode
is 0600, so the writer is privileged unless permissions were widened.

**Step 8.2:** Trigger is a `write()` of `DLM_USER_LOCK` without
`DLM_LKF_CONVERT` whose `namelen` exceeds the name bytes in that write.
Normal libdlm requests include the name and are unaffected. A malformed
or hostile write hits it every time. Not unprivileged on a default 0600
node.

**Step 8.3:** Failure mode is a kernel heap out-of-bounds read of up to
64 bytes on the normal request path (`jhash` and `memcpy` into
`res_name`). Those bytes are stored as the lock name and can be sent to
other cluster nodes. If the allocation sits at the end of a slab page,
the read can oops. When `dlm_lock_start` tracing is enabled, `namelen`
up to 255 is copied before `set_lock_args()` rejects it. Severity: HIGH
(memory safety, possible oops, heap contents copied into cluster lock
state). Not a silent filesystem data corruption bug, and not an
unprivileged privilege escalation on the default permissions.

**Step 8.4:** Benefit is high for any host where that device can be
written: it closes a deterministic out-of-bounds read. Risk is low: 17
lines, error path only, maintainer-acked, no behavior change for
complete names.

## PHASE 9: FINAL SYNTHESIS

**Step 9.1:** For: real out-of-bounds read on a syscall path; small and
obviously correct; DLM maintainers acked and merged it; the buggy code
is in v7.3.6 and the fix applies with a one-line offset; no
dependencies. Against: default access is root-only, correct clients
never send a short name, and the 7.4 pull described this class of bug as
unlikely in normal use. That limits who hits it. It does not remove the
bug. Unresolved: no CVE id and no stable@ nomination were found; lore
itself could not be fetched through the bot check.

**Step 9.2:** Stable rules:
1. Obviously correct and tested? PASS. Straight length compare;
   maintainer ack; merged for 7.4. No separate Tested-by.
2. Fixes a real bug that affects users? PASS. Confirmed in this tree's
   `device_write()` → `find_rsb()` path.
3. Important issue? PASS. Heap out-of-bounds read, possible oops, copied
   into the resource name. Privileged trigger, still a memory-safety
   bug.
4. Small and contained? PASS. One function, about 17 lines.
5. No new features or APIs? PASS. Invalid writes gain `-EINVAL`.
6. Can apply to the local tree? PASS. Same control flow; line offset
   only.

**Step 9.3:** Not a device-id, quirk, DT, build, or documentation
exception. It qualifies as a normal bug fix.

**Step 9.4:** Backport it to this 7.3.6 tree. The missing check is
local, the fix does not depend on the rest of the 7.4 DLM series, and it
stops a userspace write from reading past the request allocation.

Verification:
- [Phase 1] Parsed subject and body from the given commit message; tags
  are Assisted-by, Acked-by Aring, SOB Moelius/Aring/Teigland; no Fixes,
  Reported-by, syzbot, or Cc: stable
- [Phase 2] Read `fs/dlm/user.c` `device_write()`, `device_user_lock()`,
  compat structs; `include/uapi/linux/dlm_device.h` (`namelen` is
  `__u8`); `DLM_RESNAME_MAXLEN` is 64; `mm/util.c` `memdup_user_nul()`
  allocates `len+1` and copies `len`
- [Phase 2] Read `dlm_user_request()`, `set_lock_args()` (rejects
  `namelen > 64` only after the trace), `find_rsb()` `jhash`,
  `dlm_search_rsb_tree()` and `get_rsb_struct()` `memcpy`, and
  `trace_dlm_lock_start` which `memcpy`s `namelen` bytes when enabled
- [Phase 3] `git blame -L 510,575 fs/dlm/user.c`: size cap is
  `2b75bc9121e54e` (2012-09-10); `git merge-base --is-ancestor
  2b75bc9121e54e HEAD` succeeded; `name_payload` is absent
- [Phase 4] Web search and openwall/LKML fetches: original patch 9 Jun
  2026, Aring ack 16 Jul 2026 noting the late `set_lock_args()` check
  and the tracepoint window, Teigland dlm-7.4 pull 19 Oct 2026. `b4 dig`
  not run: commit is not in this tree and no SHA was available.
  lore.kernel.org fetch blocked by anti-bot
- [Phase 5] `device_write` is `.write` on the lockspace and `dlm-
  control` misc devices; lockspace create requires `CAP_SYS_ADMIN`;
  `devtmpfs` uses 0600 when `miscdevice.mode` is 0
- [Phase 6] `git describe HEAD` → `v7.3.6`; Makefile
  `VERSION/PATCHLEVEL/SUBLEVEL` = 7.3.6; pre-patch `device_write()`
  matches this file
- [Phase 8] Out-of-bounds read on the non-convert lock path when
  `namelen` exceeds the supplied name; severity HIGH
- UNVERIFIED: No CVE identifier. No confirmation from lore HTML itself
  (mirror copies of the same thread were used). No runtime reproducer
  was executed

**YES**

 fs/dlm/user.c | 17 +++++++++++++++++
 1 file changed, 17 insertions(+)

diff --git a/fs/dlm/user.c b/fs/dlm/user.c
index a8ed4c8fdc5bd..205364329ce3f 100644
--- a/fs/dlm/user.c
+++ b/fs/dlm/user.c
@@ -511,6 +511,7 @@ static ssize_t device_write(struct file *file, const char __user *buf,
 			    size_t count, loff_t *ppos)
 {
 	struct dlm_user_proc *proc = file->private_data;
+	size_t name_payload = 0;
 	struct dlm_write_request *kbuf;
 	int error;
 
@@ -544,6 +545,7 @@ static ssize_t device_write(struct file *file, const char __user *buf,
 
 		if (count > sizeof(struct dlm_write_request32))
 			namelen = count - sizeof(struct dlm_write_request32);
+		name_payload = namelen;
 
 		k32buf = (struct dlm_write_request32 *)kbuf;
 
@@ -560,7 +562,13 @@ static ssize_t device_write(struct file *file, const char __user *buf,
 
 		compat_input(kbuf, k32buf, namelen);
 		kfree(k32buf);
+	} else {
+		if (count > sizeof(*kbuf))
+			name_payload = count - sizeof(*kbuf);
 	}
+#else
+	if (count > sizeof(*kbuf))
+		name_payload = count - sizeof(*kbuf);
 #endif
 
 	/* do we really need this? can a write happen after a close? */
@@ -570,6 +578,15 @@ static ssize_t device_write(struct file *file, const char __user *buf,
 		goto out_free;
 	}
 
+	if (kbuf->cmd == DLM_USER_LOCK &&
+	    !(kbuf->i.lock.flags & DLM_LKF_CONVERT)) {
+		if (kbuf->i.lock.namelen > name_payload ||
+		    kbuf->i.lock.namelen > DLM_RESNAME_MAXLEN) {
+			error = -EINVAL;
+			goto out_free;
+		}
+	}
+
 	error = -EINVAL;
 
 	switch (kbuf->cmd)
-- 
2.53.0

