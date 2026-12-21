Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873601;
	b=LfewjQ8FWFjbw+Sm127V56uoCJqFX/9sGgA+6ucFfxl0yXgNFs1E9+IkF7rKJJ61CRhP
	 Isgdscx1bWiYQ5ngq60IMWs3Bugjcql24acTxC+gwCXIk2XEk4tD3VHmNeyPdfdHQef5z
	 mxd/LtP/l9qzhJCFtq//8Ln66myP7juD1wlIMXIMzLvrUYaq+pC2lYs+HKgiiKWKm1FxR
	 4T80pfxn/rogdbCbY5eLbdalC6rOBLkFOu3im9aOlmlJxPdh/U/8P1RgWTKk/CAmvtKhS
	 CcXKMQukiBWMltcjfVXHwTcj1pPC5FyIAd27yILqltzP2YL6QPPFQFiql7PJmbJ37kA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873601;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=9MY7VOXDq/PwFpHmwl1GIOWjgulywgFlMvp2B6+YNUs=;
	b=nYs8WPyaKQ9hrH/GdG9/5sFoJyqmbnw6o3q21n3IQAk7DU9Vx66upd9K4LlNqP3PxF8Q
	 HaxeSBS3yjHfgynfwYbPIFa2rqGgwRgbpbAPf/O6ZXNOFDWWLx78M+3Xj4O3fDS4aZwdx
	 Z44tsDQet7I/cBCbqQDxSIP5yqqbkXEFwLOyWNYbFxKl9QecG0CAKUIGZHDCP6fomeKf5
	 D2JJ4mxnOuSP3l+BExcawLOUeUSoLzjbBKwywMI8OYypE5XM3Z5lpUq7bG3KncQvibe1H
	 JyMRIl8ttonk7Ywkm3UB/1Fq3NMoqenQlNWgIqstcjAhx+u5ufOo/S+yfA4azufeE1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DmVumc6F;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68326606DA75;
	Mon, 21 Dec 2026 17:20:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DmVumc6F
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D25821F000DA;
	Mon, 21 Dec 2026 17:19:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797873601;
	bh=9MY7VOXDq/PwFpHmwl1GIOWjgulywgFlMvp2B6+YNUs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=DmVumc6F4o48mGHE75Ne9Vg/32CjQ07EhZgKJIxKKKKlBp47oBgn8+kasoj67B/j9
	 GRU870cMYI0F+GaHI4lcpvFdTnnYvY7LHB3LveLi4+NWLMLdccCbLQRvvphLbul21h
	 Uvhk3NEZCBJu06IJFdi0GtacfViQInsLNL6RK0xdRDcLLer1zhGa1nFxuPYnWAsEJ2
	 NxDFxVLfCdqyKs5OfRDDH2ey3SjLeLpX8baNfu4q4dovvfQv4EScqoiTT0yoCcFxQK
	 PQoiSAjBeySWtu1Q0WGGp0+BuDva0h4JgszzPcYVVF6+KTDxSTAoyhQs2DTXSaoM8n
	 wLElUqJZOIYCw==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Bart Van Assche <bvanassche@acm.org>,
	John Garry <john.garry@linux.dev>,
	Hannes Reinecke <hare@kernel.org>,
	Damien Le Moal <dlemoal@kernel.org>,
	Jonathan Corbet <corbet@lwn.net>,
	Hannes Reinecke <hare@suse.de>,
	"Martin K. Petersen (Oracle)" <mkp@kernel.org>,
	Sasha Levin <sashal@kernel.org>,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.1] scsi: core: Fix scsi_done() documentation
Date: Mon, 21 Dec 2026 11:52:13 -0500
Message-ID: <20261221171316.1184659-218-sashal@kernel.org>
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

From: Bart Van Assche <bvanassche@acm.org>

[ Upstream commit 931a0649b9a8da36d63b108262ba82a41cd5ded3 ]

Commit 11b68e36b167 ("scsi: core: Call scsi_done directly") changed
scsi_done from a function pointer member into a regular function.

Replace all references to the scsi_done function pointer member
with references to the scsi_done() function.

Cc: John Garry <john.garry@linux.dev>
Cc: Hannes Reinecke <hare@kernel.org>
Cc: Damien Le Moal <dlemoal@kernel.org>
Cc: Jonathan Corbet <corbet@lwn.net>
Signed-off-by: Bart Van Assche <bvanassche@acm.org>
Reviewed-by: Damien Le Moal <dlemoal@kernel.org>
Reviewed-by: John Garry <john.garry@linux.dev>
Reviewed-by: Hannes Reinecke <hare@suse.de>
Link: https://patch.msgid.link/9d10e1068d75c1a708b3a56e85782d651411fe06.1790359673.git.bvanassche@acm.org
Signed-off-by: Martin K. Petersen (Oracle) <mkp@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

Backport `931a0649b9a8` to the checked-out **Linux v7.3.6** tree. Its
SCSI driver guide names a removed structure member. Using this tree’s
headers and build flags, GCC accepted `scsi_done(scp)` and rejected
`scp->scsi_done(scp)`. The patch applies cleanly and corrects the
detailed completion instructions. It misses one occurrence in the
`queuecommand` summary at line 838. [Local SCSI
guide](/home/sasha/linux-
cve/Documentation/scsi/scsi_mid_low_api.rst:838) · [Local API
declaration](/home/sasha/linux-cve/include/scsi/scsi_cmnd.h:161)

### Phase 1 — Commit message

| Step | Record: |
|---|---|
| 1.1 Subject | Subsystem `scsi: core`. Action `Fix`. The stated intent
is to correct the documentation for `scsi_done()`. |
| 1.2 Tags | `Cc:` John Garry `<john.garry@linux.dev>`, Hannes Reinecke
`<hare@kernel.org>`, Damien Le Moal `<dlemoal@kernel.org>`, Jonathan
Corbet `<corbet@lwn.net>`. `Signed-off-by:` Bart Van Assche
`<bvanassche@acm.org>` and Martin K. Petersen (Oracle)
`<mkp@kernel.org>`. `Reviewed-by:` Damien Le Moal
`<dlemoal@kernel.org>`, John Garry `<john.garry@linux.dev>`, Hannes
Reinecke `<hare@suse.de>`. No `Fixes:`, `Reported-by:`, `Tested-by:`,
`Acked-by:` or stable Cc. The `Link:` identifies the [original submissio
n](https://patch.msgid.link/9d10e1068d75c1a708b3a56e85782d651411fe06.179
0359673.git.bvanassche@acm.org). |
| 1.3 Body | The author identifies `11b68e36b167` as the change that
removed the function-pointer member. The guide continued to describe
that member. The message gives no affected release, crash, or downstream
incident. |
| 1.4 Hidden fix | This is an explicit documentation defect. The diff
changes prose describing an existing driver API. |

### Phase 2 — Diff

| Step | Record: |
|---|---|
| 2.1 Inventory | One file, `Documentation/scsi/scsi_mid_low_api.rst`,
with 12 additions and 12 deletions. All edits are inside the
`queuecommand` description. No C function is modified. |
| 2.2 Hunks | The first corrects the completion call after an immediate
error. The second corrects the instructions for accepting or rejecting
command ownership, including completion before returning zero. The third
corrects references in the deferred completion, timeout, and CHECK
CONDITION discussion. Each retains the existing rule about when to
complete a command. |
| 2.3 Mechanism | The old spelling requires a `scsi_done` field in
`struct scsi_cmnd`. The local header instead declares `void
scsi_done(struct scsi_cmnd *cmd)`. The compiler verified the practical
difference. |
| 2.4 Quality | The replacement is accurate and changes only a
reStructuredText literal block. Coverage is incomplete. Applying the
candidate to a copy reduces explicit `scp->scsi_done` references from
nine to one, leaving the summary at line 838 inconsistent with the
corrected body. |

### Phase 3 — Git history

| Step | Record: |
|---|---|
| 3.1 Blame | Blame attributes the affected prose to the 2020
reStructuredText conversion `ce5c5d6503c99`. It became inaccurate when
`11b68e36b167` removed the member. Ancestry checks place that removal in
the v5.16 development cycle and confirm it is in local `HEAD`. |
| 3.2 Referenced change | There is no formal `Fixes:` tag. I followed
the body reference and verified that `11b68e36b167` deleted `void
(*scsi_done)(struct scsi_cmnd *)`. The exported function’s declaration
traces to `a710eacb9d13`, also an ancestor of `HEAD`. |
| 3.3 File history | `d102c6d589c29` corrected other structure
descriptions. `0db3f51839fe7` updated the documented `queuecommand`
return type. Both left the obsolete completion instructions in place. |
| 3.4 Author | Bart Van Assche authored the API conversion and has
multiple SCSI core and driver commits in the local history.
`MAINTAINERS` lists James Bottomley and Martin K. Petersen as the SCSI
subsystem maintainers. |
| 3.5 Prerequisites | The required completion API exists locally. The
difference between the local guide and the candidate’s parent concerns
`Scsi_Host` locking in a separate section. The patch applies
independently. |

### Phase 4 — Mailing-list research

| Step | Record: |
|---|---|
| 4.1 Discussion and revisions | `b4 dig` matched the patch by patch ID.
`-a` found one revision, posted September 25, 2026. In the six-message
thread, all three reviewers endorsed it. John Garry noted he had not
checked the rest of the guide for inaccuracies. The thread contains no
NAK, requested revision, or stable nomination. [Review
thread](https://lore.kernel.org/linux-scsi/9d10e1068d75c1a708b3a56e85782
d651411fe06.1790359673.git.bvanassche@acm.org/#t) |
| 4.2 Recipients | `b4 dig -w` and the original headers confirm that the
author addressed SCSI maintainer Martin K. Petersen and copied `linux-
scsi`, all three reviewers, and documentation maintainer Jonathan
Corbet. |
| 4.3 Bug report | The linked message is the patch submission. The
thread contains no separate bug report or count of affected users. |
| 4.4 Related patches | The submission is standalone. The same author
separately corrected `Documentation/driver-api/libata.rst` concerning
recovery behavior. That edit touches a different document and supplies
no prerequisite. [Separate libata
submission](https://lore.kernel.org/linux-ide/291519238580d795929d44437f
3c863403d14e1f.1790359497.git.bvanassche@acm.org/) |
| 4.5 Stable discussion | The stable-list subject and commit searches
found no matching discussion. Direct archive pages were inaccessible. I
recovered the review thread through `b4` and checked the stable archive
through `liblore`. These searches cannot establish the absence of
discussion under another subject. |

### Phase 5 — Code semantics

| Step | Record: |
|---|---|
| 5.1 Functions | The patch documents the relationship between the low-
level driver’s `queuecommand` operation and `scsi_done()`. It adds or
modifies no executable function. |
| 5.2 Callers | In the local tree, `scsi_dispatch_cmd()` calls
`host->hostt->queuecommand(host, cmd)`. A concrete driver example is
`virtscsi_complete_cmd()`, which calls `scsi_done(sc)` after recording
the result. [SCSI dispatch](/home/sasha/linux-
cve/drivers/scsi/scsi_lib.c:1672) · [virtio-scsi
completion](/home/sasha/linux-cve/drivers/scsi/virtio_scsi.c:176) |
| 5.3 Callees | `scsi_done()` calls `scsi_done_internal(cmd, false)`.
For ordinary block-layer completion, that path calls
`blk_mq_complete_request()`. [Implementation](/home/sasha/linux-
cve/drivers/scsi/scsi_lib.c:1782) |
| 5.4 Reachability | The block request path runs through
`scsi_queue_rq()` and `scsi_dispatch_cmd()` to the driver. The
documentation defect affects a developer consulting the guide. It has no
syscall or I/O trigger. |
| 5.5 Similar patterns | A scoped search of `Documentation/scsi` and
`include/scsi` located the explicit obsolete member spelling in this
guide. The patched copy still contains it in the `queuecommand` summary.
|

### Phase 6 — Local applicability

| Step | Record: |
|---|---|
| 6.1 Presence | `git describe HEAD` returned `v7.3.6`, and the Makefile
independently reported `7.3.6`. The checked-out guide contains the stale
text. The corresponding header and implementation use the direct
function. |
| 6.2 Backport difficulty | `git apply --check --verbose` passed.
Applying the exact diff to an isolated copy of the local file also
succeeded. No adjustment is required to take the candidate. |
| 6.3 Equivalent fix | File history and inspection of `HEAD` show that
earlier documentation corrections left these passages intact. The eight
explicit member references removed by this patch are present locally. |

### Phase 7 — Subsystem

| Step | Record: |
|---|---|
| 7.1 Criticality | **IMPORTANT** subsystem, SCSI storage. The affected
artifact is the interface guide for low-level driver authors. |
| 7.2 Activity | The latest 20 local SCSI changes include core,
`scsi_debug`, SAS, tape, and adapter fixes. Blame and API history
establish the age of this particular defect independently of that
activity. |

### Phase 8 — Impact and risk

| Step | Record: |
|---|---|
| 8.1 Population | SCSI low-level driver developers and maintainers
using the v7.3.6 guide. |
| 8.2 Trigger | Using the documented member-call form in driver source
produces a compiler error. Merely running a SCSI workload does not
trigger a failure from this prose. How often developers encounter it is
unverified. |
| 8.3 Severity | **LOW.** GCC confirmed a concrete source-level
consequence. The evidence establishes no kernel crash, data loss, or
security impact. |
| 8.4 Trade-off | Modest benefit for driver developers and negligible
regression risk. The patch changes one document, and parsing the
complete patched file produced zero diagnostics. The residual summary
reference limits the benefit. |

### Phase 9 — Decision

**9.1 Record:** The local API mismatch, compiler result, three
independent reviews, and clean application favor taking the correction.
The case against is limited impact and the missed summary line. The
number of affected developers and any downstream incident remain
unverified.

**9.2 Record:** The six requested stable criteria assess as follows.
[Local stable rules](/home/sasha/linux-cve/Documentation/process/stable-
kernel-rules.rst:6)

| Criterion | Result |
|---|---|
| 1. Obviously correct and tested | **PASS** — Verified the replacement
against the declaration, implementation, driver usage, and GCC. The
patched document also parsed cleanly. |
| 2. Fixes a real bug | **PASS** — The guide directs readers to a member
that the compiler confirms does not exist. |
| 3. Important crash, security, corruption, or deadlock issue | **FAIL**
— The demonstrated impact is inaccurate developer guidance. |
| 4. Small and contained | **PASS** — 12 lines replaced in one
documentation block. |
| 5. No new feature or API | **PASS** — It names the API already
exported by this kernel. |
| 6. Applies to this tree | **PASS** — Both the dry run and isolated
application succeeded. |

**9.3 Record:** The requested documentation-fix exception applies. The
correction has a demonstrable benefit to readers implementing the
interface.

**9.4 Record:** Take the candidate for v7.3.6. Correcting the remaining
summary line would complete the document’s terminology. It is
independent of applying these hunks.

### Verification

- **Phase 1:** Located `931a0649b9a8` by exact subject and document
  path, then read its full message and trailers. The hash embedded in
  the email Message-ID did not resolve as a local commit. The path-
  limited Git lookup and `b4` patch-ID match established the candidate’s
  identity.
- **Phase 2:** Inspected the file inventory, numstat, and three
  standard-context hunks. `git diff --check` passed. Compared obsolete
  member references before and after applying the diff.
- **Phase 3:** Blamed the guide and header, inspected both API commits
  and the earlier documentation correction, checked ancestry against
  `HEAD` and historical release tags, and examined path-limited file and
  author logs.
- **Phase 4:** Ran `b4 dig` in default, `-a`, `-w`, and `-m` modes. Read
  all six archived messages and checked the separate libata submission.
  Direct web fetches failed, and HTTP returned 403. Stable-scoped
  `liblore` searches returned no match. A control query retrieved
  stable-list mail.
- **Phase 5:** Searched the local guide and headers, then traced
  dispatch and completion in `scsi_lib.c` and `virtio_scsi.c`. The host-
  template header independently confirms the completion rules for
  accepted and rejected commands. [Driver contract](/home/sasha/linux-
  cve/include/scsi/scsi_host.h:55)
- **Phase 6:** Checked the tag, Makefile, local file contents,
  candidate-parent difference, and file history. Verified clean
  application against the checkout and applied the patch only to a
  temporary copy.
- **Phase 7:** Checked the SCSI and documentation entries in
  `MAINTAINERS` and inspected the 20 most recent changes under the SCSI
  paths.
- **Phase 8:** An initial syntax check lacked the kernel build flags and
  was inconclusive. Repeating it with the checkout’s recorded GCC flags
  accepted the direct call and rejected the member call with `‘struct
  scsi_cmnd’ has no member named ‘scsi_done’`. Docutils parsed both
  complete documents with nine literal blocks and zero diagnostics.
- **Phase 9:** Compared the verified scope, API behavior, and
  applicability against the local stable rules and the requested
  documentation exception. No affected-user count or runtime failure was
  established or used to justify the decision.

**YES**

 Documentation/scsi/scsi_mid_low_api.rst | 24 ++++++++++++------------
 1 file changed, 12 insertions(+), 12 deletions(-)

diff --git a/Documentation/scsi/scsi_mid_low_api.rst b/Documentation/scsi/scsi_mid_low_api.rst
index 7f59dff43eb54..0e6f4d628180a 100644
--- a/Documentation/scsi/scsi_mid_low_api.rst
+++ b/Documentation/scsi/scsi_mid_low_api.rst
@@ -865,7 +865,7 @@ Details::
     *
     *      Other types of errors that are detected immediately may be
     *      flagged by setting scp->result to an appropriate value,
-    *      invoking the scp->scsi_done callback, and then returning 0
+    *      invoking the scsi_done() function, and then returning 0
     *      from this function. If the command is not performed
     *      immediately (and the LLD is starting (or will start) the given
     *      command) then this function should place 0 in scp->result and
@@ -873,11 +873,11 @@ Details::
     *
     *      Command ownership.  If the driver returns zero, it owns the
     *      command and must take responsibility for ensuring the
-    *      scp->scsi_done callback is executed.  Note: the driver may
-    *      call scp->scsi_done before returning zero, but after it has
-    *      called scp->scsi_done, it may not return any value other than
+    *      scsi_done() function is called.  Note: the driver may
+    *      call scsi_done() before returning zero, but after it has
+    *      called scsi_done(), it may not return any value other than
     *      zero.  If the driver makes a non-zero return, it must not
-    *      execute the command's scsi_done callback at any time.
+    *      call scsi_done(scp) at any time.
     *
     *      Locks: up to and including 2.6.36, struct Scsi_Host::host_lock
     *             held on entry (with "irqsave") and is expected to be
@@ -887,16 +887,16 @@ Details::
     *      Calling context: in interrupt (soft irq) or process context
     *
     *      Notes: This function should be relatively fast. Normally it
-    *      will not wait for IO to complete. Hence the scp->scsi_done
-    *      callback is invoked (often directly from an interrupt service
+    *      will not wait for IO to complete. Hence the scsi_done()
+    *      function is invoked (often directly from an interrupt service
     *      routine) some time after this function has returned. In some
     *      cases (e.g. pseudo adapter drivers that manufacture the
-    *      response to a SCSI INQUIRY) the scp->scsi_done callback may be
-    *      invoked before this function returns.  If the scp->scsi_done
-    *      callback is not invoked within a certain period the SCSI mid
+    *      response to a SCSI INQUIRY) the scsi_done() function may be
+    *      invoked before this function returns.  If the scsi_done()
+    *      function is not invoked within a certain period the SCSI mid
     *      level will commence error processing.  If a status of CHECK
-    *      CONDITION is placed in "result" when the scp->scsi_done
-    *      callback is invoked, then the LLD driver should perform
+    *      CONDITION is placed in "result" when the scsi_done()
+    *      function is invoked, then the LLD driver should perform
     *      autosense and fill in the struct scsi_cmnd::sense_buffer
     *      array. The scsi_cmnd::sense_buffer array is zeroed prior to
     *      the mid level queuing a command to an LLD.
-- 
2.53.0

