Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797875328;
	b=4BesqIIukkvdmx26j6q93cez0FleOtn+CmRV6V4Gtmyfz5W5fzsLFnEev75DFD/4PNhs
	 s6sffkckMnYQsdfvf5Ws71jHAhVvNYyPO0te8ce+DSb7/EKzJI8MsQZy2gSN/Rf8lD45w
	 4uE2O9Q7+aXBsrxIxXvOmk/lpozZ+PLNmXaZVxry4n9r/ROeFKNKECoNIag33AdCA2Hqw
	 gDti68mh2c29IX7RBrnUBJtgQgGsvpTocuHixJDL9Ppfkkoc9YImocIR5p9TePRUVepOA
	 Ytq9DHzNz9U+hy558MW2x8Lyf332t0cSasWNtckwmdFG9ADbQpPXuHNf7anygPWMh7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797875328;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=lsH/FZZrKj6yP3k9yQlYMTl8Fs+iHbvlbEL2w1WbdHU=;
	b=ctVEf+1HlshjzVA4TxWSDdJk8lC3xQ0LBIkINu8/hURckjZG74O21NBWNfbWC5CtcNGX
	 n6xXmHHmsTVROmvtlGo9r7fQUpry9k68f4EHqLPlvcgZ6vPE4tDKMEQbh/3CiurfhyrBR
	 v5f/bkz2/fsHbjOJHeFfwORRjT1g9HPt7tmoKOoZxx/NTLUcvqC3TcCQrmSriaFFC7buI
	 52EzTT5m2ChbvwlwsuaKLxZ5rnjaVXorTt9yjvZKTboSsGjuP6LoP4ttxYsaFABlOrMSd
	 ip401uRAajpZ/8nO5NTP3JFDPQhKltagzg4Lstvg1Z9WNT/CWtEF6bYkhsfBkIWh8FA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SGKHdXKV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5472460D6C4E;
	Mon, 21 Dec 2026 17:48:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SGKHdXKV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AF8F31F000D9;
	Mon, 21 Dec 2026 17:48:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797875328;
	bh=lsH/FZZrKj6yP3k9yQlYMTl8Fs+iHbvlbEL2w1WbdHU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=SGKHdXKVhhGBLnOFQCFzA/abx9OwRQ1KYhGU1nNvzgbQMwTNTqL5hGsmm78+1K7/t
	 i+NXbQr3mco4gAZHxArvMEPAPttMo5glVJxIO+/XX0wijEOifypGgXEbZDzo2IBOxc
	 +KRI1rNhAUOlXyIh+ByCEtqZ+u03CK3HUcCGnFDGd7phgBaTtH8bCISEOaN+RV9PzK
	 FRpyq18NQRkm4CefybhJ3o+n7G2lVh/J8Y9jiHob/oLMWJoySpL5d2fbOZNsyLHmVP
	 3twUrxbqPEweM99Veg96me/cEeij5YY8JzFQPx4FFKQ5F9zrfztcSSGVFDgHGkXIrn
	 r1Re2P2IG2/mg==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Bui Viet Dung <dungvn2345@gmail.com>,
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
Subject: [PATCH AUTOSEL 7.3-6.12] wifi: mac80211: Pin module for hwflags debugfs file operations
Date: Mon, 21 Dec 2026 12:07:54 -0500
Message-ID: <20261221171316.1184659-1159-sashal@kernel.org>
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

From: Bui Viet Dung <dungvn2345@gmail.com>

[ Upstream commit 507b014f7f744b2a1317e87babe7c20b7d950f72 ]

An open debugfs file retains its file_operations pointer in the
debugfs proxy state. However, hwflags_ops in net/mac80211/debugfs.c
has no .owner set to THIS_MODULE.

As a result, full_proxy_open_regular() calls fops_get() which succeeds
without taking a reference to the mac80211 module. When CONFIG_MAC80211=m
and wireless debugfs is enabled, a userspace process can open the
hwflags debugfs file and keep the file descriptor open while the module
is unloaded (rmmod mac80211).

When the userspace process subsequently closes the descriptor,
full_proxy_release() accesses the already unmapped file_operations
structure, triggering a kernel oops in full_proxy_release():

  BUG: unable to handle page fault for address: fffffbfff8056f03
  #PF: supervisor read access in kernel mode
  Oops: 0000 [#1] SMP KASAN NOPTI
  RIP: 0010:full_proxy_release+0x8e/0x140
  Call Trace:
   <TASK>
   __fput+0x39f/0xa60
   fput_close_sync+0xff/0x200
   __x64_sys_close+0x8c/0xf0
   do_syscall_64+0x115/0x6a0
   entry_SYSCALL_64_after_hwframe+0x77/0x7f
   </TASK>

The issue was discovered via manual code audit of
net/mac80211/debugfs.c.

Set .owner = THIS_MODULE on hwflags_ops so that debugfs pins the
module until all open file descriptors have been closed.

Signed-off-by: Bui Viet Dung <dungvn2345@gmail.com>
Link: https://patch.msgid.link/20261008052412.541780-1-dungvn2345@gmail.com
Signed-off-by: Johannes Berg <johannes.berg@intel.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

Backport `507b014f7f744` to the checked-out **Linux v7.3.6** tree. Its
`hwflags_ops` table has the missing owner, and its debugfs release path
dereferences that table on final close. The patch applies cleanly. A
before-and-after modular build confirmed that the single added line
gives the table a reference to `__this_module`.

## Phase 1 — Commit message

- **1.1 Record:** Subsystem `wifi: mac80211`. Action verb `Pin`. The
  intent is to keep mac80211 loaded for the lifetime of an open
  `hwflags` file.
- **1.2 Record:** The Git commit has three trailers: `Signed-off-by: Bui
  Viet Dung <dungvn2345@gmail.com>`, `Link: https://patch.msgid.link/202
  61008052412.541780-1-dungvn2345@gmail.com`, and `Signed-off-by:
  Johannes Berg <johannes.berg@intel.com>`. It has no `Fixes`, `Cc`,
  `Reported-by`, `Tested-by`, `Reviewed-by`, or `Acked-by` trailer. The
  original email has two additional trailers, verified in Phase 4.
- **1.3 Record:** The author reports a kernel-mode page fault in
  `full_proxy_release()` during final close. The stated cause is that
  debugfs retains a pointer into mac80211 while the ownerless table
  allows module removal. The report includes a call trace from `close()`
  through `__fput()` and identifies a KASAN-enabled kernel. It gives no
  kernel release or affected-user count. [Original
  report](https://lists.openwall.net/linux-kernel/2026/10/08/346)
- **1.4 Record:** This is an explicit lifetime fix. The subject names
  the missing protection, and the body identifies the dereference that
  can fault.

## Phase 2 — Diff

- **2.1 Record:** One file, `net/mac80211/debugfs.c`, **+1/−0**. The
  sole edit is to the static `hwflags_ops` initializer.
  `hwflags_write()` appears in the hunk header because it precedes the
  table. No function body changes. [Local operations
  table](/home/sasha/linux-cve/net/mac80211/debugfs.c:531)
- **2.2 Record:** Before the patch, `fops_get()` passes a null owner to
  `try_module_get()`, which succeeds without incrementing a module
  reference. With `.owner = THIS_MODULE`, a successful modular open
  takes the reference. The existing `fops_put()` drops it after the
  release callback check. This affects the normal open and final-release
  paths. [Reference helpers](/home/sasha/linux-
  cve/include/linux/fs.h:2353) · [Debugfs proxy](/home/sasha/linux-
  cve/fs/debugfs/file.c:415)
- **2.3 Record:** The bug is a missing module reference leading to use
  after unload. Even though `hwflags_ops` defines no `.release`
  callback, evaluating `real_fops->release` reads the table itself. That
  read requires the module’s storage to remain valid.
- **2.4 Record:** The fix puts ownership on the object that debugfs
  already knows how to pin. The open-error path already balances an
  acquired reference. The intended operational effect is that ordinary
  unload reports the module in use while the file holds it. Regression
  risk is very low. [Open handling](/home/sasha/linux-
  cve/fs/debugfs/file.c:434) · [Unload reference
  check](/home/sasha/linux-cve/kernel/module/main.c:772)

## Phase 3 — Git history

- **3.1 Record:** Blame attributes the ownerless table and its `0600`
  registration to `3ad4fce66e4f`, “wifi: mac80211: add strict mode
  disabling workarounds”. That commit replaced the short read-only
  operations with a full read/write table. Release-tag ancestry places
  this form of the bug in **v6.15**, beginning with `v6.15-rc1`. The
  introducing commit is an ancestor of local `HEAD`.
- **3.2 Record:** The Git message has no `Fixes` trailer. The original
  submission names `3ad4fce66e4f`, which agrees with blame and the
  introducing diff. The intervening local file history contains no
  repair to the owner field. [Submitted
  patch](https://lists.openwall.net/linux-kernel/2026/10/08/346)
- **3.3 Record:** Recent changes to this file include `c6ffb9514f516`
  for AQM statistics and `bf29d085e0eba` for debugfs reset handling.
  Neither changes `hwflags_ops`. The candidate is a standalone edit.
- **3.4 Record:** A path-limited author search found this candidate in
  Bui Viet Dung’s history through the upstream commit and no earlier
  match under `net/mac80211/` in local `HEAD`. The author also submitted
  the separate cfg80211 sibling fix `ad0726b61b85b`. `MAINTAINERS` lists
  Johannes Berg, the second signatory, as mac80211 maintainer.
  [Maintainer entry](/home/sasha/linux-cve/MAINTAINERS:15662)
- **3.5 Record:** No prerequisite was identified. The local tree
  provides `THIS_MODULE`, the full debugfs proxy, and its paired
  reference operations. The related history hit `67510d7e2e5f5` concerns
  `debugfs_create_file_unsafe()`; `hwflags` uses
  `debugfs_create_file()`.

## Phase 4 — Mailing list and testing

- **4.1 Record:** `b4 dig` matched the submission by patch ID. `b4 dig
  -a` found v1 only. The retrieved thread contained one message, the
  October 8 submission. It contained no reviewer objection, requested
  revision, or independent test reply. [Original thread](https://patch.m
  sgid.link/20261008052412.541780-1-dungvn2345@gmail.com)
- **4.2 Record:** `b4 dig -w` and the archived headers identify Johannes
  Berg and Miri Korenblit as direct recipients. Ilan Peer, linux-
  wireless, linux-kernel, stable, and the author were copied. Berg’s
  maintainer sign-off is present in Git. [Message
  headers](https://lists.openwall.net/linux-kernel/2026/10/08/346)
- **4.3 Record:** The linked submission is the author’s manual-audit
  report and includes the oops. I found no separate reporter or
  affected-user count. Public CI passed its base and patched KASAN
  builds and boot tests and skipped fuzzing. Both CI configurations used
  `CONFIG_MAC80211=y`, so the boot results do not establish a modular
  unload test. [Patch CI results](https://ci.syzbot.org/series/5a3fb380-
  45a8-4f70-bdc2-00ae7a0d83eb)
- **4.4 Record:** The submission is a single `[PATCH]`. The same-day
  cfg80211 patch changes tables in `net/wireless/debugfs.c`. The
  mac80211 change compiles independently. [Sibling
  submission](https://lists.openwall.net/linux-kernel/2026/10/08/349)
- **4.5 Record:** The original email contains `Fixes: 3ad4fce66e4f` and
  `Cc: stable@vger.kernel.org`. The stable-list mirror’s exact-subject
  search returned the author’s submission. I found no separate reviewer
  nomination or stable-specific technical objection. [Stable-list
  message](https://lore-kernel.gnuweeb.org/stable/20261008052412.541780-
  1-dungvn2345@gmail.com/)

## Phase 5 — Code semantics

- **5.1 Record:** The only modified symbol is `hwflags_ops`. Its
  callbacks are `simple_open`, `hwflags_read`, and `hwflags_write`.
- **5.2 Record:** `ieee80211_register_hw()` calls `debugfs_hw_add()`
  after successful wiphy registration. That function registers `hwflags`
  under the radio’s debugfs directory. The type of `hwflags_ops` selects
  `debugfs_create_file_full()`, which installs
  `debugfs_full_proxy_file_operations`. [Hardware
  registration](/home/sasha/linux-cve/net/mac80211/main.c:1630) · [File
  registration](/home/sasha/linux-cve/net/mac80211/debugfs.c:645) ·
  [Proxy selection](/home/sasha/linux-cve/fs/debugfs/inode.c:458)
- **5.3 Record:** The open proxy obtains `fsd->real_fops`, calls
  `fops_get()`, then calls `simple_open()`. `simple_open()` copies
  private data and returns success. The release proxy retrieves
  `fsd->real_fops`, checks `.release`, and calls `fops_put()`. The
  table’s lifetime must cover that entire interval. [Simple
  open](/home/sasha/linux-cve/fs/libfs.c:745) · [Proxy open and
  release](/home/sasha/linux-cve/fs/debugfs/file.c:415)
- **5.4 Record:** This is reachable through ordinary VFS file
  operations. On final close, `fput_close_sync()` calls `__fput()`,
  which invokes the proxy’s `.release`. Radio unregistration removes the
  debugfs directory, but an outstanding file still receives its final
  release. [Close syscall](/home/sasha/linux-cve/fs/open.c:1546) ·
  [Final file release](/home/sasha/linux-cve/fs/file_table.c:486) ·
  [Radio teardown](/home/sasha/linux-cve/net/wireless/core.c:1375)
- **5.5 Record:** `hwflags_ops` is the only full `struct
  file_operations` table in this source file. Its neighbors use
  `debugfs_short_fops`, whose proxy has no release callback. The ath9k
  debugfs code provides an existing wireless example of a full table
  with `simple_open` and `.owner = THIS_MODULE`. [Short
  proxy](/home/sasha/linux-cve/fs/debugfs/file.c:493) · [ath9k
  example](/home/sasha/linux-
  cve/drivers/net/wireless/ath/ath9k/debug.c:114)

## Phase 6 — Local applicability

- **6.1 Record:** `git describe HEAD` returned `v7.3.6`, at
  `1a0388846138e`. The top-level Makefile agrees. The local
  `hwflags_ops` initializer lacks `.owner`. The checkout’s current
  `.config` builds mac80211 in and disables cfg80211 debugfs. The
  affected modular configuration is supported by this same tree. [Local
  table](/home/sasha/linux-cve/net/mac80211/debugfs.c:531) ·
  [Kconfig](/home/sasha/linux-cve/net/mac80211/Kconfig:88)
- **6.2 Record:** **Clean apply.** Local `HEAD` and the candidate’s
  parent have the identical `debugfs.c` blob, `1f914b48e3bbe`. `git
  apply --check --verbose` succeeded on the upstream diff. No backport
  adjustment is needed.
- **6.3 Record:** The live source and local history show no equivalent
  fix. The older `4633dfc32c001` “Fix hwflags debugfs file format”
  restored newline delimiters in the output and has no bearing on module
  lifetime.

## Phase 7 — Subsystem context

- **7.1 Record:** **IMPORTANT** — mac80211 wireless networking. The
  change is confined to a per-radio debugfs file.
- **7.2 Record:** The last 20 local `net/mac80211/` history entries show
  active maintenance, including beacon handling, encryption tailroom,
  mesh, and debugfs fixes. Blame shows that the affected initializer
  itself dates to the strict-mode change.

## Phase 8 — Impact and risk

- **8.1 Record:** Exposure is configuration-specific: modular mac80211,
  module unloading enabled, and mac80211 debugfs enabled for a
  registered radio. `MAC80211_DEBUGFS` depends on `CFG80211_DEBUGFS`,
  which depends on `DEBUG_FS`. [mac80211 Kconfig](/home/sasha/linux-
  cve/net/mac80211/Kconfig:88) · [cfg80211 Kconfig](/home/sasha/linux-
  cve/net/wireless/Kconfig:169)
- **8.2 Record:** The relevant condition is an open file description
  that outlives the module. The file is created with mode `0600`, and
  module removal requires `CAP_SYS_MODULE`. An ordinary unprivileged
  process cannot independently perform the unload. The frequency of this
  overlap in deployments is unverified. [File mode](/home/sasha/linux-
  cve/net/mac80211/debugfs.c:663) · [Capability
  check](/home/sasha/linux-cve/kernel/module/main.c:812)
- **8.3 Record:** **CRITICAL under the requested oops criterion.** The
  author reports a kernel-mode page fault on final close, and the local
  code confirms the stale-table read. A system-wide panic or privilege
  escalation was not established. [Crash
  report](https://lists.openwall.net/linux-kernel/2026/10/08/346)
- **8.4 Record:** **High benefit for the affected configuration, very
  low regression risk.** The fix prevents a kernel oops with one
  initializer. In a modular build, ordinary unload is refused while the
  reference is held. In a built-in build, `THIS_MODULE` evaluates to
  null. [Module definition](/home/sasha/linux-
  cve/include/linux/init.h:172)

## Phase 9 — Synthesis

- **9.1 Record:** Evidence for backporting includes the exact vulnerable
  table in `v7.3.6`, a reported oops consistent with the local release
  code, a balanced reference fix, a clean apply, and a verified change
  in the compiled modular object. The limiting factors are restricted
  exposure and the absence of a verified post-fix runtime unload test.
  No dependency or conflicting local change was found.
- **9.2 Record:** The six requested stable criteria evaluate as follows.
  [Local stable rules](/home/sasha/linux-
  cve/Documentation/process/stable-kernel-rules.rst:9)

| Criterion | Result | Evidence |
|---|---|---|
| Obviously correct and tested | PASS | The local modular object test
verified the owner pointer, source inspection verified the get/put
pairing, and upstream CI passed build and boot. Runtime unload coverage
is unverified. |
| Fixes a real user-visible bug | PASS | The reported final-close oops
matches the local dereference. |
| Important issue | PASS | Kernel-mode page fault accessing unloaded
module storage. |
| Small and contained | PASS | One initializer line in one private
table. |
| No new feature or API | PASS | Uses the existing
`file_operations.owner` contract. |
| Applies to this tree | PASS | Identical pre-patch blob, successful
apply check, and successful patched object build. |

- **9.3 Record:** No exception category is needed. The patch qualifies
  as a kernel oops fix.
- **9.4 Record:** The one-line upstream change is appropriate for the
  checked-out `v7.3.6` tree.

## Verification

| Phase | Actions and results |
|---|---|
| 1 | Identified `HEAD` and read the Makefile. Located the candidate
with a path-limited subject search and read its complete Git message.
The initial sandbox setup failed with `ENOSPC`; the repository checks
succeeded on retry. The matching project directory had no memory index.
|
| 2 | Compared the candidate blobs, inspected `git show --stat` and the
full hunk, then read `fops_get`, `try_module_get`,
`full_proxy_open_regular`, `full_proxy_release`, and `fops_put`.
Together they establish the one-line scope and balanced ownership
change. |
| 3 | Ran focused blame, path-limited file and author logs, and `git
show` on `3ad4fce66e4f`. Ancestry checks placed the introduction after
`v6.14` and in `v6.15-rc1` and local `HEAD`. Checked `MAINTAINERS`, the
related unsafe-proxy commit, and the candidate’s ancestry in mainline. |
| 4 | Ran `b4 dig -c`, `-a`, `-w`, and retrieved the mbox. Verified one
matching v1 message, its headers, and the original trailers. Direct lore
web access failed, including an HTTP 403 on the thread download. `b4`,
the archived original email, and the stable-list mirror supplied the
records. Read the patch-specific CI result and both CI configurations. |
| 5 | Semcode was unavailable. Used targeted `git grep`, `rg`, and
source reads to trace registration, proxy selection, open, final close,
and radio teardown. Compared the neighboring short operations and the
ath9k owner initializer. |
| 6 | Compared both Git blob IDs, ran `git apply --check --verbose`,
examined the last ten file changes, and inspected the historical
formatting fix. Built the original and patched `debugfs.o` with the
checkout’s prepared 7.3.6 headers and isolated modular/debugfs settings.
`objdump` showed the patched table gained a relocation to
`__this_module` at offset zero; its three callback relocations matched
the original. The tracked source was clean afterward. |
| 7 | Read the mac80211 maintainer entry and the last 20 path-limited
subsystem commits to establish scope and activity. |
| 8 | Checked the working `.config`, Kconfig dependencies, Kbuild object
selection, file mode, unload capability check, module reference
handling, and built-in expansion of `THIS_MODULE`. |
| 9 | Compared the findings with the local stable rules. **Unverified:**
a post-fix runtime unload test on this checkout, deployment frequency,
and the number of affected users. The decision rests on the local
lifetime defect and the verified correction. |

**YES**

 net/mac80211/debugfs.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/net/mac80211/debugfs.c b/net/mac80211/debugfs.c
index 1f914b48e3bbe..a8f677cfc77e0 100644
--- a/net/mac80211/debugfs.c
+++ b/net/mac80211/debugfs.c
@@ -529,6 +529,7 @@ static ssize_t hwflags_write(struct file *file, const char __user *user_buf,
 }
 
 static const struct file_operations hwflags_ops = {
+	.owner = THIS_MODULE,
 	.open = simple_open,
 	.read = hwflags_read,
 	.write = hwflags_write,
-- 
2.53.0

