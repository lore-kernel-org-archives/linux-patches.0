Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874557;
	b=O4Bn+67XsSqL19SeRm54VVrtzo/G9P/MJqlbOWznapUpmmy8GLPnUkahTVO95esqdgjf
	 ZyvrMJ3KLXwwBXz5V96Dgc5KbnHQlFqlwiPUEO5urMapmeQIJNsZ41Re0EhBzqqY7nHu+
	 cPetWX3hiX9UcCEBWcoEMeyNrzGZEWFYri57NEtNz1tJarGFezJcQamfnXBkzloSMY/mP
	 uTDNCoOVdoPrvNQOLO0Ch5pHQ0KCUNNGX4EKxuZkMpTIFUhHZT0UG7lwowfGyeY3c/bIw
	 l4ac2KkpfalxhNppN8pgQaXId2kSKzpjsOYjKIkJWBP6TJ69EEkFsPWIqANc2e7Abyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874557;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=Q+cjDzlTpjb1dMYwFN4MxT1sOpypFvK5ffRWBTQ4uqM=;
	b=Ds5AvRQNL2eoMUMASWMfYoiMksPms6KSCVcyf/bKJBCwS96AOT4BFY0LlBCMy+AI2RHE
	 4BSG9DSv9SzJsKS8++733UubmCQJ5Inc0YVZDmq2Fqr7y4XQLRjSLf/TbvGjjVkKGxGTf
	 TIDem7f62VnR5/FdKRqTe+x5/+64At+WUJ0/Fjbi+RaGPHGyK54VWMRevYS/lX1cMFsXk
	 zxuXLTIFP3o7dHVuPDqSnq9kR6FMFACmzL0rZehkQEKpO7rCnzaLHjCsc8JR4yqxIOrc4
	 O1QkpJ04G2upimAvaRJxHDpJGX8JexzqamOF2zZG3ZbkUGSpKeaImeeT3ZiCb4EmXzw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gHbOxPg8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3C57612A707;
	Mon, 21 Dec 2026 17:35:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gHbOxPg8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 203FC1F008B4;
	Mon, 21 Dec 2026 17:35:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874557;
	bh=Q+cjDzlTpjb1dMYwFN4MxT1sOpypFvK5ffRWBTQ4uqM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=gHbOxPg8bRGBbmb2epV/suIzWYPebBuJn2fex2xZxV6EDVUClWPyEeBbGVCQpuSi1
	 3bPbZdQ79TRHQcyfClDs3s+nhNCK1zhqy8Of99c/W9OGpJ9WwUL8TFWriyYABfq6BO
	 hDH8jdbdofpkhM9/r5GLLNktB+e3w2zLz92kxn7faGzuVDszqCEkPKqt1agn8GSER+
	 r0Om7U2xK1X3Vz4aUDsS7Nd5uxJPW3+JM8LivDXCDcTyxfuuh4OPQDcSzgpEztmuEx
	 MZxJnnBWaypvPCFB4GP+tciw1goNQ4c6HQxJ8tZLfj6L4PYYXFYX6u4VrT1/mGPKl7
	 LFRd+v5lNdSyg==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Mike Snitzer <snitzer@kernel.org>,
	Anna Schumaker <anna.schumaker@hammerspace.com>,
	Sasha Levin <sashal@kernel.org>,
	chuck.lever@oracle.com,
	jlayton@kernel.org,
	trond.myklebust@hammerspace.com,
	anna@kernel.org,
	corbet@lwn.net,
	linux-nfs@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3] NFS/localio: give the LOCALIO probe a short timeout of its own
Date: Mon, 21 Dec 2026 12:00:49 -0500
Message-ID: <20261221171316.1184659-734-sashal@kernel.org>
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

From: Mike Snitzer <snitzer@kernel.org>

[ Upstream commit 5e810a57a1cf2fc785d89e711ff40f1112f6404c ]

The LOCALIO probe clones the NFS client with rpc_bind_new_program(),
which NULL-pings the new program before the probe sends UUID_IS_LOCAL.
Both calls use the mount's timeout.  With timeo=600 and the default
retrans, a server that does not answer the LOCALIO program holds each
probe for about 170 s.  The client then logs "nfslocalio: server ... not
responding, timed out".  On such a server, one mkdir took about 170 s
of a 202 s run and ended when the probe gave up.

Give the probe a soft timeout of its own, with no retries and no log
message.  The new nfs module parameter localio_timeout sets it in
seconds, 10 by default and at most 600.  Set it on a private clone of
the NFS client before rpc_bind_new_program(), so that the ping uses it
as well.  Clear cl_noretranstimeo, which NFSv4 mounts set, because with
it a sent call does not time out while the connection stays up.  With
localio_timeout set to 0, the probe uses the NFS client's timeouts, as
before.  The probe still shares the NFS client's transport and runs
beside its RPCs.  The NFS client's own timeouts do not change.

Tested through a proxy that drops every call to the LOCALIO program:
the probe gave up after 10.6 s and logged nothing.  With
localio_timeout=0 it took 182.9 s and logged the message above.  The
probe still succeeds against a server that supports LOCALIO: with no
proxy, a 64 MiB O_DIRECT write through LOCALIO sent no WRITE RPCs.

Signed-off-by: Mike Snitzer <snitzer@kernel.org>
Signed-off-by: Anna Schumaker <anna.schumaker@hammerspace.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Backport `5e810a57a1cf` to the checked-out v7.3.6 tree.** An optional
LOCALIO probe can spend minutes waiting for a server that otherwise
serves NFS requests. The author measured 182.9 seconds with the existing
timeout policy and 10.6 seconds with the fix. The original patch needs
two context adjustments on v7.3.6. I verified that the adjusted patch
preserves every upstream added and removed line, passes `git apply
--check`, and builds `fs/nfs/localio.o` with LOCALIO enabled. [Context-
adjusted patch](/tmp/verify-nfs-timeout-5155l9qq/localio-
timeout-v7.3.6.patch)

### Phase 1 — Commit message

- **1.1 Record:** Subsystem `NFS/localio`. Action verb `give`. The
  intent is to give capability discovery its own short timeout.
- **1.2 Record:** The complete trailers are `Signed-off-by: Mike Snitzer
  <snitzer@kernel.org>` and `Signed-off-by: Anna Schumaker
  <anna.schumaker@hammerspace.com>`. The commit has no `Fixes`,
  `Reported-by`, `Tested-by`, `Reviewed-by`, `Acked-by`, `Link`, or `Cc`
  trailer. Snitzer describes his tests in the body.
- **1.3 Record:** With `timeo=600` and default retransmissions, the
  author observed a probe lasting about 170 seconds and a timeout
  notice. One `mkdir` took about 170 seconds of a 202-second run and
  finished when the probe gave up. A controlled dropped-reply test
  confirmed the probe delay. The message names no affected release and
  gives no stack trace establishing where `mkdir` waited. [Original
  submission](https://lore.kernel.org/linux-
  nfs/20261102215220.16055-4-snitzer@kernel.org/)
- **1.4 Record:** This is an explicit latency fix. The measurable defect
  is that discovery of an optional service inherits the ordinary NFS
  client's long wait for replies.

### Phase 2 — Diff

- **2.1 Record:** `fs/nfs/localio.c` changes by +54/−3 and
  `Documentation/filesystems/nfs/localio.rst` by +9/−0. The patch adds
  `localio_timeout_set()` and changes `nfs_init_localioclient()`. It
  touches one runtime source file.
- **2.2 Record:** The documentation hunk defines a per-reply timeout.
  The parameter hunk registers a writable `uint`, default 10 seconds,
  accepting 0–600. The initialization hunk uses a private clone for a
  nonzero value, sets equal initial and maximum timeouts with zero
  retries, enables soft failure, clears `cl_noretranstimeo` and
  suppresses the timeout notice. It then binds the LOCALIO program and
  releases the private clone. Zero takes the original bind path.
- **2.3 Record:** This fixes RPC timeout policy. Binding sends a NULL
  ping *before* returning the program client. Configuring the private
  parent before the bind covers both that ping and the subsequent
  `UUID_IS_LOCAL`. On this tree the NULL helper already clears
  `RPC_TASK_NO_RETRANS_TIMEOUT` for its own task. Clearing the client
  flag also covers the ordinary UUID call on NFSv4. [Program
  binding](/home/sasha/linux-cve/net/sunrpc/clnt.c:1082) · [NULL
  preparation](/home/sasha/linux-cve/net/sunrpc/clnt.c:2875) · [Soft
  timeout handling](/home/sasha/linux-cve/net/sunrpc/clnt.c:2564)
- **2.4 Record:** The bound client copies the timeout into its own
  storage and holds a parent reference. The original NFS client and
  shared transport timeout are never written by the patch. The main
  regression risk is that a slow but capable server can miss discovery
  and use ordinary NFS I/O. Zero restores the previous policy. [Timeout
  copy](/home/sasha/linux-cve/net/sunrpc/clnt.c:414) · [Parent
  reference](/home/sasha/linux-cve/net/sunrpc/clnt.c:440) · [I/O
  fallback](/home/sasha/linux-cve/fs/nfs/pagelist.c:766)

### Phase 3 — Git history

- **3.1 Record:** Blame attributes the direct bind and synchronous UUID
  call to `56bcd0f07fdb`, “nfs: implement client support for
  NFS_LOCALIO_PROGRAM.” Ancestry checks place it after v6.11, in
  v6.12-rc1, and in the checked-out HEAD.
- **3.2 Record:** There is no `Fixes` target. Inspection of the blame-
  identified change and the current function confirms that the original
  bind survived into v7.3.6.
- **3.3 Record:** Local history includes `1ff4716f420b5`, which moved
  normal probing to asynchronous work. Upstream, the candidate follows
  `000a879102135`, which changes work-item lifetime, and
  `b3497ac6e96ef`, which reprobes when `localio_enabled` is switched on.
  The latter explains both patch-context conflicts.
- **3.4 Record:** Snitzer authored the original client probe and
  subsequent LOCALIO fixes, including `f29fa7b0e4d77` and
  `ca85441a75b52`. The local `MAINTAINERS` file lists Anna Schumaker and
  Trond Myklebust for the NFS client. [Maintainer
  entry](/home/sasha/linux-cve/MAINTAINERS:19335)
- **3.5 Record:** The essential SUNRPC behavior, passing
  `old->cl_timeout` into the bind, is present through `0dc9f430027b8`.
  The range setter and clone APIs also exist locally. Neither preceding
  series patch supplies a function or field needed by this change. The
  standalone build verifies that conclusion.

### Phase 4 — Mailing list

- **4.1 Record:** `b4 dig` found patch 3/3 by author and subject after
  its patch-ID queries returned server errors. `b4 dig -a` found v1.
  Schumaker asked what zero meant in a comment. Snitzer supplied clearer
  wording, which Schumaker agreed to fold in and which appears in the
  commit. The retrieved thread contains no NAK or stable nomination.
  [Submission](https://lore.kernel.org/linux-
  nfs/20261102215220.16055-4-snitzer@kernel.org/) · [Maintainer’s
  reply](https://lore.kernel.org/linux-
  nfs/66beadbd-5735-4941-821e-059d5cb9850a@app.fastmail.com/)
- **4.2 Record:** `b4 dig -w` listed Snitzer, Schumaker, Myklebust, and
  `linux-nfs@vger.kernel.org`. The thread verifies Schumaker’s
  participation. It establishes recipient status for Myklebust.
- **4.3 Record:** A search for `UUID_IS_LOCAL`, `mkdir`, and the
  reported timing returned the author’s series and replies. I found no
  independent bug report or affected-user count. The author also
  reported that a 64 MiB `O_DIRECT` write to a supporting server
  generated no WRITE RPCs. [Author’s test
  results](https://lore.kernel.org/linux-
  nfs/20261102215220.16055-4-snitzer@kernel.org/)
- **4.4 Record:** The cover letter identifies three distinct changes
  covering client lifetime, reprobe on re-enable, and timeout policy.
  Only the third is needed for this timeout backport. [Series cover
  letter](https://lore.kernel.org/linux-
  nfs/20261102215220.16055-1-snitzer@kernel.org/)
- **4.5 Record:** The broad stable-archive search yielded no message
  matching the candidate title, parameter, or distinctive test timing.
  Exact archive searches returned errors. A separate stable nomination
  or objection remains unverified.

### Phase 5 — Code semantics

- **5.1 Record:** The two affected functions are `localio_timeout_set()`
  and `nfs_init_localioclient()`. Semcode was unavailable, so I used
  scoped `git grep` and read the function bodies.
- **5.2 Record:** Module-parameter parsing and sysfs writes invoke the
  setter through its registered callback. The initializer has one direct
  caller, `nfs_server_uuid_is_local()`, reached from
  `nfs_local_probe()`. [Parameter dispatch](/home/sasha/linux-
  cve/kernel/params.c:579) · [Probe caller](/home/sasha/linux-
  cve/fs/nfs/localio.c:149)
- **5.3 Record:** The setter calls `param_set_uint_minmax()`, which
  rejects out-of-range values. The initializer calls
  `rpc_clone_client()`, `rpc_bind_new_program()`, and
  `rpc_shutdown_client()`. After a successful bind, the caller issues
  the synchronous UUID RPC and releases the program client. [Range
  check](/home/sasha/linux-cve/kernel/params.c:244) · [UUID
  call](/home/sasha/linux-cve/fs/nfs/localio.c:158)
- **5.4 Record:** New-client initialization, NFSv4 state recovery,
  flexfiles data-server connection, and optionally throttled NFSv3 I/O
  queue probe work. Local filehandle revalidation also calls the probe
  synchronously on selected errors. This establishes reachability from
  mount and file activity. The `mkdir` path dispatches to the protocol
  operation, and I found no direct call from it to the probe. [Client
  initialization](/home/sasha/linux-cve/fs/nfs/client.c:459) ·
  [Revalidation](/home/sasha/linux-cve/fs/nfs/localio.c:245) · [`mkdir`
  dispatch](/home/sasha/linux-cve/fs/nfs/dir.c:2479)
- **5.5 Record:** The NFSv3 ACL client also uses
  `rpc_bind_new_program()`. NFS already uses a clone’s
  `cl_timeout_default` for private timeout storage. The candidate
  changes only the LOCALIO caller. [ACL client](/home/sasha/linux-
  cve/fs/nfs/nfs3client.c:33) · [Existing private
  timeout](/home/sasha/linux-cve/fs/nfs/client.c:659)

### Phase 6 — Local applicability

- **6.1 Record:** `git describe HEAD` returned `v7.3.6`, commit
  `1a0388846138`. The local initializer still binds directly from
  `clp->cl_rpcclient`. [Affected code](/home/sasha/linux-
  cve/fs/nfs/localio.c:135)
- **6.2 Record:** The original `git apply --check` failed at the
  parameter declaration and documentation insertion. In an isolated
  copy, the functional hunk applied with a line offset alone. Adjusting
  the other two hunks’ context preserved the exact upstream
  addition/deletion sequence. The resulting patch passed `git apply
  --check`, and the LOCALIO object compiled for x86-64. [Verified
  patch](/tmp/verify-nfs-timeout-5155l9qq/localio-timeout-v7.3.6.patch)
- **6.3 Record:** Local code and path-limited history show earlier
  changes to probe scheduling and revalidation. Neither supplies a
  private timeout. The reviewed checkout files remained unchanged.

### Phase 7 — Subsystem

- **7.1 Record:** **IMPORTANT**, with config-specific exposure. This
  affects NFS client capability discovery. `CONFIG_NFS_LOCALIO` depends
  on `NFS_FS` and `NFSD` and defaults off. When built, the runtime
  `localio_enabled` switch defaults on. [Kconfig](/home/sasha/linux-
  cve/fs/Kconfig:387) · [Runtime default](/home/sasha/linux-
  cve/fs/nfs/localio.c:57)
- **7.2 Record:** The latest 20 local `fs/nfs` commits include LOCALIO,
  flexfiles, and NFS protocol fixes. The subsystem is active, while
  blame shows this particular bind has persisted since LOCALIO client
  support was introduced.

### Phase 8 — Impact and risk

- **8.1 Record:** Exposure is limited to clients with LOCALIO compiled
  and enabled whose probe passes the `RPC_AUTH_UNIX` gate. A remote
  server can trigger the wait because the purpose of probing is to
  discover whether it is local. [Eligibility checks](/home/sasha/linux-
  cve/fs/nfs/localio.c:182)
- **8.2 Record:** The measured trigger is an eligible probe whose
  LOCALIO RPC receives no reply. An ordinary user’s I/O can initiate a
  throttled NFSv3 reprobe on an existing mount if the administrator
  enabled that option. Its default is zero. Server prevalence is
  unverified. [NFSv3 probe trigger](/home/sasha/linux-
  cve/fs/nfs/nfs3proc.c:866)
- **8.3 Record:** **HIGH latency impact for the affected workload.** The
  evidence establishes a multi-minute probe delay and timeout notice.
  The `mkdir` observation is evidence of user-visible impact, with its
  exact blocking dependency unverified. No crash, corruption, or system-
  wide lockup was reported.
- **8.4 Record:** **High benefit for affected clients, low regression
  risk.** The fix shortens the wait for an optional service without
  shortening data RPC timeouts. Its costs are an extra clone per
  nonzero-timeout probe, possible fallback for a slow responder, and a
  new administrator-visible parameter. Ten seconds is a per-reply
  setting, not an end-to-end deadline for the two-call sequence.

### Phase 9 — Synthesis

- **9.1 Record:** The measured delay, confirmed local mechanism,
  successful supporting-server test, and standalone build favor
  backporting. The new parameter and earlier fallback weigh against it.
  Independent runtime reproduction, the precise `mkdir` dependency, and
  the number of affected installations remain unverified.
- **9.2 Record:** The requested stable criteria evaluate as follows.
  [Local stable rules](/home/sasha/linux-
  cve/Documentation/process/stable-kernel-rules.rst:7)

| Criterion | Result | Evidence |
|---|---|---|
| Obviously correct and tested | PASS | Timeout inheritance and
ownership verified in code. Author tested both failure and success.
Adjusted object built locally. |
| Fixes a real bug | PASS | Dropped LOCALIO replies produced a measured
182.9-second wait under the old policy. |
| Important issue | PASS | A multi-minute delay in optional discovery is
material to an otherwise usable NFS workload. |
| Small and contained | PASS | +63/−3 across one source file and its
documentation, 88 hunk lines including standard context. |
| No new feature or API | FAIL | `localio_timeout` adds a writable
administrator interface. Its zero setting also provides a compatibility
fallback. |
| Applies to this tree | PASS | Context-adjusted patch passed the apply
check and compiled independently of the other series patches. |

- **9.3 Record:** No device-ID, quirk, device-tree, build, or
  documentation-only exception applies.
- **9.4 Record:** The demonstrated wait justifies the bounded probe on
  v7.3.6. The parameter is a real interface cost, but it also lets
  administrators restore inherited timeouts on slow systems.

### Verification

- **Phase 1:** Matched the subject to the upstream commit, read its full
  message and trailers, and checked its ancestry against
  `origin/master`.
- **Phase 2:** Inspected the diff and `--numstat`, counted the hunk
  lines, ran `git diff --check`, and traced timeout copying, retry
  flags, logging, parent acquisition, and release in SUNRPC.
- **Phase 3:** Blamed both changed files, inspected the introducing and
  neighboring commits, checked release and HEAD ancestry, and searched
  scoped file, function, and author history.
- **Phase 4:** Ran `b4 dig` and its revision, recipient, and mbox modes.
  Read the seven-message thread and checked the folded comment against
  the commit. Direct archive HTML access failed, but the Lore mbox
  succeeded. Stable-specific search limitations are recorded in 4.5.
- **Phase 5:** Traced callers with `git grep` and inspected the mount,
  recovery, I/O, revalidation, parameter, and RPC paths. Checked the ACL
  sibling and the network-I/O fallback.
- **Phase 6:** Confirmed the version with the Makefile and `git
  describe`. Tested the original and adjusted patches, compared upstream
  and adjusted edits, built `fs/nfs/localio.o` with
  `CONFIG_NFS_LOCALIO=y`, and verified the parameter symbol in the
  object.
- **Phase 7:** Read Kconfig, the NFS Makefile, `MAINTAINERS`, and the
  last 20 local `fs/nfs` commits.
- **Phase 8:** Checked the authentication gate, trigger defaults, and
  `mkdir` dispatch against local source. The timings and successful
  direct-I/O result are the author’s measurements. I did not run a
  patched kernel or independently reproduce them.
- **Phase 9:** Compared the verified scope, user impact, interface
  addition, and build result with the checked-out stable rules.

**YES**

 Documentation/filesystems/nfs/localio.rst |  9 ++++
 fs/nfs/localio.c                          | 57 +++++++++++++++++++++--
 2 files changed, 63 insertions(+), 3 deletions(-)

diff --git a/Documentation/filesystems/nfs/localio.rst b/Documentation/filesystems/nfs/localio.rst
index 79808b37d7457..a02e043fcd452 100644
--- a/Documentation/filesystems/nfs/localio.rst
+++ b/Documentation/filesystems/nfs/localio.rst
@@ -313,6 +313,15 @@ Module Parameters
 controls if LOCALIO is enabled, defaults to Y. If client and server are
 local but 'localio_enabled' is set to N then LOCALIO will not be used.
 
+/sys/module/nfs/parameters/localio_timeout (uint)
+sets how many seconds the LOCALIO probe waits for each reply from the
+server, defaults to 10, at most 600.  A server that does not support
+LOCALIO may not answer the probe at all.  If no reply comes in time,
+the probe gives up without a log message.  The client then does not use
+LOCALIO.  The mount's timeouts do not apply to the probe.  Set to 0, the
+probe uses the mount's timeouts instead, as an NFS RPC would.  A change
+applies to the next probe.
+
 /sys/module/nfs/parameters/localio_O_DIRECT_semantics (bool)
 controls if O_DIRECT extends down to the underlying filesystem, defaults
 to N. Application IO must be logical blocksize aligned, otherwise
diff --git a/fs/nfs/localio.c b/fs/nfs/localio.c
index d5859e8c2a2a8..2478d3abcccca 100644
--- a/fs/nfs/localio.c
+++ b/fs/nfs/localio.c
@@ -57,6 +57,25 @@ struct nfs_local_fsync_ctx {
 static bool localio_enabled __read_mostly = true;
 module_param(localio_enabled, bool, 0644);
 
+/*
+ * Seconds the LOCALIO probe waits for each reply.  With 0, the probe uses
+ * the NFS client's timeouts instead.
+ */
+static unsigned int localio_timeout __read_mostly = 10;
+
+static int localio_timeout_set(const char *val, const struct kernel_param *kp)
+{
+	return param_set_uint_minmax(val, kp, 0, 600);
+}
+
+static const struct kernel_param_ops localio_timeout_ops = {
+	.set = localio_timeout_set,
+	.get = param_get_uint,
+};
+module_param_cb(localio_timeout, &localio_timeout_ops, &localio_timeout, 0644);
+MODULE_PARM_DESC(localio_timeout,
+		 "LOCALIO probe timeout in seconds (default 10), 0 to use the mount's default");
+
 static void nfs_local_do_read(struct nfs_local_kiocb *iocb,
 			      const struct rpc_call_ops *call_ops);
 static void nfs_local_do_write(struct nfs_local_kiocb *iocb,
@@ -131,13 +150,45 @@ const struct rpc_program nfslocalio_program = {
 
 /*
  * nfs_init_localioclient - Initialise an NFS localio client connection
+ *
+ * A server that does not support LOCALIO may not answer its RPCs at all.
+ * The probe shares the NFS client's transport and runs beside its RPCs.
+ * With localio_timeout set, it gets a quiet, soft timeout of that many
+ * seconds of its own, whatever timeouts the mount uses.  With 0, it uses
+ * the NFS client's timeouts, as an NFS RPC would.
  */
 static struct rpc_clnt *nfs_init_localioclient(struct nfs_client *clp)
 {
-	struct rpc_clnt *rpcclient_localio;
+	unsigned int timeout_secs = READ_ONCE(localio_timeout);
+	struct rpc_clnt *parent = clp->cl_rpcclient;
+	struct rpc_clnt *probe = NULL, *rpcclient_localio;
+
+	/*
+	 * rpc_bind_new_program() pings the new program with the timeout of
+	 * the client it clones, so set the probe's timeout on a private
+	 * clone first.  The clone's cl_timeout points at the transport's
+	 * timeout: give it its own copy rather than write through it.
+	 */
+	if (timeout_secs) {
+		probe = rpc_clone_client(parent);
+		if (IS_ERR(probe))
+			return probe;
+		probe->cl_timeout_default = (struct rpc_timeout) {
+			.to_initval	= timeout_secs * HZ,
+			.to_maxval	= timeout_secs * HZ,
+			.to_retries	= 0,
+		};
+		probe->cl_timeout = &probe->cl_timeout_default;
+		probe->cl_softrtry = 1;
+		probe->cl_noretranstimeo = 0;
+		probe->cl_chatty = 0;
+		parent = probe;
+	}
 
-	rpcclient_localio = rpc_bind_new_program(clp->cl_rpcclient,
-						 &nfslocalio_program, 1);
+	rpcclient_localio = rpc_bind_new_program(parent, &nfslocalio_program, 1);
+	/* The new client holds a reference to its parent, the probe clone */
+	if (probe)
+		rpc_shutdown_client(probe);
 
 	dprintk_rcu("%s: server (%s) %s NFS LOCALIO.\n",
 		__func__, rpc_peeraddr2str(clp->cl_rpcclient, RPC_DISPLAY_ADDR),
-- 
2.53.0

