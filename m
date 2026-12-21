Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873268;
	b=hBmOQ1bXxFGx4loTzN0fgzgBXcynIqItSMROVdpKuhndwGf2XkXRIUPWRydIsZi4we4h
	 soeMmppeKBImJRF1dG2cRNGopdxTVvB+3QBN03ME7qYPPd2qgR2kLbdPFEZJ1/l74YMOP
	 qFoIkPi1NYbQBMgRDcbnuumlGO+HkeemEJ5HARgCiLTbGsJSs/Vt3PMSZDNKuWfSGcQq7
	 QWi7mwwrG8YwvXGEHhrUVRTHEkNIhFp3wArLbL2w6Pw4Tmwg8nPLsG7h01ctmV/3pqceD
	 4afYMe4qn6foo8tLGSnm5TMZpfO0uEC81RR4OBFqzXdVYr6emiZW2SE/KauWst79olA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873268;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=Zcd8R4gjGO5yZ67NQqS6nv2l246GnZjWMHaotPHb7mE=;
	b=GU+9orK4ViweqhrMB/Rk9cu/U4VmUJOaXWAoy4CRdnIlaRO0EOmohxKvCLSIzrV6ojRn
	 2pDNc5D6EUBtpBqrathYOS4Vj1mA9Jh6JbVtKV/8icLmyGMGXOw85nL0O4qorTfEPoVki
	 d6PL5xvZT5jjHRBxyyvstyUl0Z6hFziWuRZlGXOvFgrvHHTSh79QgobBdobaady5g+zvS
	 4HZsroSxZNpjaLqrwgXKt0XbtjB/vhqQYDlYOM6W03JR+8S8IWN05yAfNkVyqiWzLN0vs
	 bBsiLxmzyyY8e2jRZu2cmWtTJR9VmQMUYw2fPaSu9MN7/8V2biJh4P6O7730uaBF4IA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UrgOckTm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AFE06606A31A;
	Mon, 21 Dec 2026 17:14:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UrgOckTm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 52FF41F000E8;
	Mon, 21 Dec 2026 17:14:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797873268;
	bh=Zcd8R4gjGO5yZ67NQqS6nv2l246GnZjWMHaotPHb7mE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=UrgOckTmusHQtNyIpaDB7rCQNxTCKaeBoBjg32XMa09b8KMdkon0GizBVCoM0nI92
	 k4imeF92+LFiEQ/0udhXG/ltLe3W4Ic+8odBBltLbvr7PCwcJ+z/MyFAbIPWbRWwpj
	 ezWDkraclBn5/lJMCY8u1HsubVbimCbbpnoGL2QvLNIZsvayYXOCwVjXEGCKIiTXHY
	 VSo8vqry9kRROyeIVJWBmWCTo2ilH6aJyMdITh8ft2Mws4QlhlCB6wJYpGLDckFk+8
	 WL0y3TJTSOj6//KpN493EovYbBsYEITTcSYBLcXaeCjpCiHQdBzv7wp+wleSTRPdHm
	 ZC6aUAc68Sl6A==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Jameson Thies <jthies@google.com>,
	Benson Leung <bleung@chromium.org>,
	Heikki Krogerus <heikki.krogerus@linux.intel.com>,
	Marco Crivellari <marco.crivellari@suse.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Sasha Levin <sashal@kernel.org>,
	linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3] usb: typec: ucsi: allow retries of ucsi_resume_work
Date: Mon, 21 Dec 2026 11:49:13 -0500
Message-ID: <20261221171316.1184659-38-sashal@kernel.org>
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

From: Jameson Thies <jthies@google.com>

[ Upstream commit a2463e239443d7a132624700153f0cb1fab13b2c ]

On resume, the UCSI driver will re-enable notifications by sending
SET_NOTIFICATION_ENABLE. The LPM/PPM may be busy during system
resume causing SET_NOTIFICATION_ENABLE to fail and preventing the UCSI
driver from receiving connection status changes.

Change resume work to a delayed workqueue to allow retries on failed
SET_NOTIFICATION_ENABLED commands. Additionally, cancel resume work
on suspend to prevent pending resume commands from impacting suspend.

Signed-off-by: Jameson Thies <jthies@google.com>
Reviewed-by: Benson Leung <bleung@chromium.org>
Reviewed-by: Heikki Krogerus <heikki.krogerus@linux.intel.com>
Acked-by: Marco Crivellari <marco.crivellari@suse.com>
Link: https://patch.msgid.link/20260904234124.2336922-1-jthies@google.com
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Backport `a2463e239443` to the checked-out v7.3.6 tree.** A single
failed firmware command currently ends UCSI resume processing. Linux can
then miss USB-C attach and detach notifications and expose stale partner
state to userspace. The patch applies cleanly, preserves the immediate
first attempt, and gives a temporarily busy controller four more chances
to recover. The patched driver object built, and focused tests passed.
Physical suspend/resume testing remains unverified.

## Phase 1 — Commit message

- **1.1 Record:** Subsystem `usb: typec: ucsi`. Action verb `allow`. The
  stated intent is to retry notification setup when firmware is busy
  during resume.
- **1.2 Record:** The commit contains the following trailers, in order.
  There is no `Fixes:`, `Reported-by:`, `Tested-by:`, or stable `Cc:`
  trailer. [Upstream commit](https://git.kernel.org/linus/a2463e239443d7
  a132624700153f0cb1fab13b2c)

  | Trailer | Value |
  |---|---|
  | `Signed-off-by` | Jameson Thies `<jthies@google.com>` |
  | `Reviewed-by` | Benson Leung `<bleung@chromium.org>` |
  | `Reviewed-by` | Heikki Krogerus `<heikki.krogerus@linux.intel.com>`
  |
  | `Acked-by` | Marco Crivellari `<marco.crivellari@suse.com>` |
  | `Link` | [Original v2 submission](https://patch.msgid.link/202609042
  34124.2336922-1-jthies@google.com) |
  | `Signed-off-by` | Greg Kroah-Hartman `<gregkh@linuxfoundation.org>`
  |

- **1.3 Record:** The author describes a timing failure. The platform or
  local policy manager can still be busy when Linux sends
  `SET_NOTIFICATION_ENABLE`. If the command fails, the driver can stop
  receiving connection changes. The message gives no affected kernel
  version, hardware model, crash trace, or reproduction procedure.
  [Original submission](https://lkml.iu.edu/2609.0/12051.html)
- **1.4 Record:** The subject sounds like an enhancement, but the body
  identifies a lost driver function. The local error branch confirms
  that one negative return ends the worker before it requests any
  connection checks. [Local resume worker](/home/sasha/linux-
  cve/drivers/usb/typec/ucsi/ucsi.c:2171)

## Phase 2 — Diff analysis

- **2.1 Record:** `drivers/usb/typec/ucsi/ucsi.c` changes by **+13/−5**
  and `ucsi.h` by **+2/−1**. The patch changes five existing functions
  and the private `struct ucsi`. Total scope is **15 insertions and 6
  deletions** within one driver.
- **2.2 Record:** Each change has a specific role. [Upstream diff](https
  ://git.kernel.org/linus/a2463e239443d7a132624700153f0cb1fab13b2c)

  | Location | Change in behavior |
  |---|---|
  | `struct ucsi` | Stores delayed resume work and a per-instance retry
  counter. |
  | `ucsi_create()` | Initializes the resume item with
  `INIT_DELAYED_WORK()`. |
  | `ucsi_resume()` | With connectors present, resets the counter and
  queues the first attempt with zero delay. |
  | `ucsi_resume_work()` | Recovers the enclosing object through
  `to_delayed_work()`. After failures one through four it requeues for
  500 ms later. The fifth consecutive failure logs the error. Success
  proceeds directly to the existing partner-check loop. |
  | `ucsi_suspend()` | Synchronously cancels pending or running resume
  work before returning through the core suspend path. |
  | `ucsi_unregister()` | Uses the delayed-work cancellation API before
  disabling notifications and tearing down connectors. |

- **2.3 Record:** This is a firmware-readiness and error-recovery bug.
  The local command layer can return `-EBUSY` after cancelling a busy
  command. The old worker abandons restoration on that result. Resending
  the saved mask lets recovery succeed once firmware accepts commands.
  [Command handling](/home/sasha/linux-
  cve/drivers/usb/typec/ucsi/ucsi.c:129)
- **2.4 Record:** The change is contained. It introduces no lock, public
  interface, or synchronous wait between attempts. It does retry
  **every** negative command result, so a permanent failure can incur
  four extra commands and a later final error message. The four 500 ms
  delays exclude command execution time. Suspend coverage also depends
  on the transport, as detailed below. [Workqueue cancellation
  semantics](/home/sasha/linux-cve/kernel/workqueue.c:4586)

## Phase 3 — Git history

- **3.1 Record:** Blame and the original diffs trace the one-shot
  notification restore to `a94ecde41f7e`, first present in mainline
  v5.3. `99f6d4361113` added connection checks after successful
  restoration. `e0dced9c7d47`, first present in mainline v6.2, moved
  resume into the worker and introduced its current log-and-return
  branch. The latter preserved the older one-shot behavior. [Original
  restore](https://git.kernel.org/linus/a94ecde41f7e) · [Worker
  conversion](https://git.kernel.org/linus/e0dced9c7d47)
- **3.2 Record:** There is no `Fixes:` target to follow. The
  introduction and release boundaries above were established from diffs,
  blame, and tag ancestry.
- **3.3 Record:** Relevant local history includes `7c4a234bd31a`, which
  added core suspend cancellation for initialization and connector work,
  and `90cd20729640`, which moved existing UCSI delayed work to
  `system_dfl_long_wq`. Both are ancestors of local `HEAD`. Neither adds
  resume retries. [Suspend
  helper](https://git.kernel.org/linus/7c4a234bd31a) · [UCSI workqueue
  change](https://git.kernel.org/linus/90cd20729640)
- **3.4 Record:** Jameson Thies is listed as a ChromeOS UCSI maintainer
  and has prior changes in this code, including `7f7283183c62`, which
  invokes UCSI resume after EC reinitialization. Heikki Krogerus, a
  reviewer, is the listed USB Type-C class maintainer. [ChromeOS
  maintainers](/home/sasha/linux-cve/MAINTAINERS:6228) · [Type-C
  maintainer](/home/sasha/linux-cve/MAINTAINERS:28414)
- **3.5 Record:** All required workqueue and suspend APIs exist locally.
  The nearby upstream change `254261381538` modifies **initialization**
  retries. It is absent from local ancestry, but the candidate applies
  and builds without it. The resume fix stands alone.

## Phase 4 — Mailing lists and reports

- **4.1 Record:** `b4 dig` matched the committed patch ID to v2. It
  found v1 on August 18 and v2 on September 4, 2026. Marco Crivellari
  requested the unbound long-running workqueue in v1. Jameson made that
  change, and Marco acknowledged v2. Both retrieved threads contain
  review endorsements and no NAK or reviewer request for stable. [v1 rev
  iew](https://lore.kernel.org/all/20260828100120.139648-1-
  marco.crivellari@suse.com/) · [v2 thread](https://lore.kernel.org/all/
  20260904234124.2336922-1-jthies@google.com/)
- **4.2 Record:** `b4 dig -w` confirmed the original recipients included
  Heikki Krogerus, Greg Kroah-Hartman, Benson Leung, Marco Crivellari,
  Dmitry Baryshkov, Andrei Kuchynski, Abhishek Pandit-Subedi, `linux-
  usb`, and `linux-kernel`. Benson and Heikki each explicitly reviewed
  v2. [v2 submission and replies](https://lore.kernel.org/all/2026090423
  4124.2336922-1-jthies@google.com/)
- **4.3 Record:** The commit links to the submission. A separate Acer
  report contains the same driver diagnostic, `failed to re-enable
  notifications (-22)`, during a hotplug investigation. That report does
  not establish a busy-on-resume cause or recovery with this patch. The
  affected-user count and hardware recovery rate remain unknown. [Acer
  report and maintainer reply](https://lore.kernel.org/all/at8Pmr1Chs4yk
  8Z7@black.igk.intel.com/)
- **4.4 Record:** Both submissions are single patches. `b4` found no
  later revision or companion patch required for v2.
- **4.5 Record:** The stable-list function-name search returned related
  suspend and worker history. The exact-subject search returned no
  match. I found no stable-specific technical objection or nomination
  for this fix in the retrieved material.

## Phase 5 — Code semantics and reachability

- **5.1 Record:** The modified functions are `ucsi_resume_work()`,
  `ucsi_resume()`, `ucsi_suspend()`, `ucsi_create()`, and
  `ucsi_unregister()`. No function is added.
- **5.2 Record:** ACPI and Cypress CCG call `ucsi_resume()` from system-
  resume callbacks. ChromeOS calls it from PM completion, late PD
  initialization, and write-timeout recovery. The workqueue invokes
  `ucsi_resume_work()`. **Only ACPI calls the core `ucsi_suspend()` in
  this checkout.** The create and unregister changes also cover
  lifecycle paths in the ACPI, CCG, ChromeOS EC, GLINK, STM32G0, Yoga
  C630, and Huawei Gaokun transports. [ACPI PM hooks](/home/sasha/linux-
  cve/drivers/usb/typec/ucsi/ucsi_acpi.c:300) · [CCG PM
  hooks](/home/sasha/linux-cve/drivers/usb/typec/ucsi/ucsi_ccg.c:1605) ·
  [ChromeOS callbacks](/home/sasha/linux-
  cve/drivers/usb/typec/ucsi/cros_ec_ucsi.c:225)
- **5.3 Record:** The worker sends the saved mask through
  `ucsi_send_command()`, which serializes firmware communication with
  `ppm_lock`. On success it calls `ucsi_partner_task()` under each
  connector’s lock. That helper schedules the check only for connectors
  with an existing partner. Unregistration cancels the work before
  freeing connector storage. [Command path](/home/sasha/linux-
  cve/drivers/usb/typec/ucsi/ucsi.c:227) · [Partner-task
  guard](/home/sasha/linux-cve/drivers/usb/typec/ucsi/ucsi.c:327) ·
  [Teardown](/home/sasha/linux-cve/drivers/usb/typec/ucsi/ucsi.c:2373)
- **5.4 Record:** Ordinary system resume reaches the worker through the
  transport PM callbacks. Incoming connector notifications normally
  schedule a status read and can cause Type-C partner registration or
  removal. Userspace sees those partners under `/sys/class/typec/`. A
  missed notification can therefore leave a visible partner missing or
  stale. [Connector-change handler](/home/sasha/linux-
  cve/drivers/usb/typec/ucsi/ucsi.c:1445) · [Type-C userspace
  interface](/home/sasha/linux-cve/Documentation/driver-
  api/usb/typec.rst:28)
- **5.5 Record:** The local initialization worker already uses bounded
  delayed retries for `-EPROBE_DEFER`. Partner polling retries `-EBUSY`
  and `-ETIMEDOUT`. Neither path retries the failed resume notification
  command. [Initialization retry](/home/sasha/linux-
  cve/drivers/usb/typec/ucsi/ucsi.c:2221) · [Partner
  polling](/home/sasha/linux-cve/drivers/usb/typec/ucsi/ucsi.c:302)

## Phase 6 — Local applicability

- **6.1 Record:** `git describe HEAD` returned **`v7.3.6`**, at
  `1a0388846138`. The Makefile independently reports `7.3.6`. The
  checked-out worker sends once and returns on error, and the header
  still declares ordinary `work_struct` resume work. [Local
  worker](/home/sasha/linux-cve/drivers/usb/typec/ucsi/ucsi.c:2171) ·
  [Local declaration](/home/sasha/linux-
  cve/drivers/usb/typec/ucsi/ucsi.h:487)
- **6.2 Record:** **Clean apply.** `git apply --check --verbose`
  accepted both files with line offsets only. Applying the same diff to
  a temporary copy of local `HEAD` succeeded, and the patched
  `typec_ucsi.o` compiled for x86-64. No backport edits were needed.
- **6.3 Record:** Local source and path-limited history show earlier
  protections for initialization, missing connectors, and suspend. None
  repeats `SET_NOTIFICATION_ENABLE` after this worker receives an error.

## Phase 7 — Subsystem context

- **7.1 Record:** **IMPORTANT**, shared USB Type-C UCSI driver code. The
  affected feature is connector-state reporting on systems using UCSI.
  [UCSI Kconfig](/home/sasha/linux-cve/drivers/usb/typec/ucsi/Kconfig:3)
- **7.2 Record:** The last 20 local UCSI commits show active maintenance
  across the core and transports, including command timeouts, teardown
  ordering, and alternate-mode handling. Blame establishes that this
  particular failure path predates that recent activity.

## Phase 8 — Impact and risk

- **8.1 Record:** The affected population is systems using
  `CONFIG_TYPEC_UCSI` and a transport that calls core resume. The
  ChromeOS driver explicitly documents that sending the command before
  EC communication is ready can leave it without UCSI notifications.
  [ChromeOS PM explanation](/home/sasha/linux-
  cve/drivers/usb/typec/ucsi/cros_ec_ucsi.c:338)
- **8.2 Record:** The trigger requires initialized connectors and a
  failed notification-enable command during resume or an equivalent
  recovery callback. It depends on firmware readiness. The caller trace
  establishes reachability through normal PM activity. Frequency and a
  direct unprivileged trigger were not established.
- **8.3 Record:** **MEDIUM severity, user-visible loss of device
  functionality.** Linux can miss subsequent attach or detach changes,
  and the failed worker also skips its immediate partner checks. The
  evidence supports incorrect Type-C state reporting. There is no
  evidence here of data loss, a kernel crash, or a security impact.
- **8.4 Record:** **High benefit on affected systems, low-to-moderate
  regression risk.** A transient failure can recover asynchronously
  without delaying the first attempt. Permanent errors consume
  additional firmware transactions. The new suspend cancellation covers
  ACPI. ChromeOS and CCG do not call that helper, and ChromeOS recovery
  events can start a fresh retry budget. Five attempts is the bound for
  one uninterrupted resume sequence. [ChromeOS suspend and
  completion](/home/sasha/linux-
  cve/drivers/usb/typec/ucsi/cros_ec_ucsi.c:321) · [CCG PM
  operations](/home/sasha/linux-
  cve/drivers/usb/typec/ucsi/ucsi_ccg.c:1605)

## Phase 9 — Stable criteria and decision

- **9.1 Record:** Evidence for inclusion is the verified local error
  path, the user-visible state it maintains, a bounded fix, subsystem
  review, clean application, and successful focused tests. The
  counterweights are extra transactions on persistent errors and
  incomplete suspend-cancellation coverage across transports. Physical
  recovery, failure frequency, and behavior under overlapping ChromeOS
  callbacks remain unverified.
- **9.2 Record:** Evaluated against the requested criteria and the
  checked-out stable rules. [Local stable rules](/home/sasha/linux-
  cve/Documentation/process/stable-kernel-rules.rst:6)

  | Criterion | Result | Evidence |
  |---|---|---|
  | Obviously correct and tested | PASS | Reviewed code, successful
  object build, and tests of the actual resume functions with mocked
  firmware and workqueue operations. Hardware timing remains unverified.
  |
  | Fixes a real user-visible bug | PASS | One command error abandons
  notification restoration and skips partner checks. |
  | Important issue | PASS | Missing attach and detach reporting is a
  functional loss on the affected port. |
  | Small and contained | PASS | +15/−6 in two files in one driver. |
  | No new feature or API | PASS | Retries an existing command using
  private driver state. |
  | Applies to this tree | PASS | Unmodified upstream diff applied and
  compiled against v7.3.6. |

- **9.3 Record:** No exception is needed. This qualifies as a driver
  correctness fix.
- **9.4 Record:** The local driver can abandon a necessary resume
  operation after a transient failure. Restoring that operation
  outweighs the bounded extra firmware traffic.

## Verification

| Phase | Actions and results |
|---|---|
| 1 | Located the exact subject on `origin/master` with a path-limited
search. `git show` verified the SHA, body, and complete trailer list. |
| 2 | Inspected the full diff, `--numstat`, and each changed function.
Checked zero-delay queueing and synchronous cancellation against the
local workqueue implementation. |
| 3 | Blamed the worker and header, then followed the pre-worker
implementation. `git show` and `git merge-base --is-ancestor` verified
the introduction, release boundaries, and local prerequisites. File
history, author history, and `MAINTAINERS` verified the related changes
and maintainer roles. |
| 4 | Ran `b4 dig -c`, `-a`, `-w`, and `-m`. Some archive endpoints
returned HTTP 403/503, but direct compressed lore archives yielded both
full review threads. Public-inbox searches returned related stable
history and the separate Acer diagnostic. The exact stable-subject query
returned no match. |
| 5 | No semcode tool was available. Source searches across the checkout
identified the direct callers. Read the transport callbacks, command and
event handlers, partner polling, teardown, and Type-C sysfs
documentation to verify reachability and impact. |
| 6 | Verified the tag, Makefile version, local source, and clean
application. The first object-build attempt used the checkout’s Type-C-
disabled configuration and failed on hidden Power Delivery declarations.
With Type-C enabled for the isolated compile, Kbuild produced
`typec_ucsi.o`. The tracked UCSI sources match `HEAD`. |
| 7 | Read UCSI Kconfig, Kbuild, and the last 20 path-limited subsystem
commits to verify scope and activity. |
| 8 | Compiled and ran a harness using the patched `ucsi_resume()`,
`ucsi_resume_work()`, and `ucsi_suspend()` bodies. It passed the no-
connector case, immediate success, success after one through four
failures, exhaustion on the fifth failure, cancellation of a pending
retry, and counter reset on the next resume. Firmware responses and
workqueue dispatch were mocked. |
| 9 | Compared those results with the local stable rules.
**Unverified:** physical suspend/resume recovery, affected-user count,
failure frequency, and concurrent ChromeOS recovery behavior. No
hardware-specific outcome or security claim was used to decide. |

**YES**

 drivers/usb/typec/ucsi/ucsi.c | 18 +++++++++++++-----
 drivers/usb/typec/ucsi/ucsi.h |  3 ++-
 2 files changed, 15 insertions(+), 6 deletions(-)

diff --git a/drivers/usb/typec/ucsi/ucsi.c b/drivers/usb/typec/ucsi/ucsi.c
index 787a431281bf2..0b2ee6e516ffb 100644
--- a/drivers/usb/typec/ucsi/ucsi.c
+++ b/drivers/usb/typec/ucsi/ucsi.c
@@ -2179,7 +2179,7 @@ static int ucsi_init(struct ucsi *ucsi)
 
 static void ucsi_resume_work(struct work_struct *work)
 {
-	struct ucsi *ucsi = container_of(work, struct ucsi, resume_work);
+	struct ucsi *ucsi = container_of(to_delayed_work(work), struct ucsi, resume_work);
 	struct ucsi_connector *con;
 	u64 command;
 	int ret;
@@ -2188,6 +2188,11 @@ static void ucsi_resume_work(struct work_struct *work)
 	command = UCSI_SET_NOTIFICATION_ENABLE | ucsi->ntfy;
 	ret = ucsi_send_command(ucsi, command, NULL, 0);
 	if (ret < 0) {
+		if (++ucsi->resume_retries < 5) {
+			queue_delayed_work(system_dfl_long_wq, &ucsi->resume_work,
+					   msecs_to_jiffies(500));
+			return;
+		}
 		dev_err(ucsi->dev, "failed to re-enable notifications (%d)\n", ret);
 		return;
 	}
@@ -2208,6 +2213,7 @@ int ucsi_suspend(struct ucsi *ucsi)
 	 * EC is stopped for suspend; state is re-read on resume.
 	 */
 	cancel_delayed_work_sync(&ucsi->work);
+	cancel_delayed_work_sync(&ucsi->resume_work);
 
 	if (!ucsi->connector)
 		return 0;
@@ -2221,8 +2227,10 @@ EXPORT_SYMBOL_GPL(ucsi_suspend);
 
 int ucsi_resume(struct ucsi *ucsi)
 {
-	if (ucsi->connector)
-		queue_work(system_long_wq, &ucsi->resume_work);
+	if (ucsi->connector) {
+		ucsi->resume_retries = 0;
+		queue_delayed_work(system_dfl_long_wq, &ucsi->resume_work, 0);
+	}
 	return 0;
 }
 EXPORT_SYMBOL_GPL(ucsi_resume);
@@ -2320,7 +2328,7 @@ struct ucsi *ucsi_create(struct device *dev, const struct ucsi_operations *ops)
 	if (!ucsi)
 		return ERR_PTR(-ENOMEM);
 
-	INIT_WORK(&ucsi->resume_work, ucsi_resume_work);
+	INIT_DELAYED_WORK(&ucsi->resume_work, ucsi_resume_work);
 	INIT_DELAYED_WORK(&ucsi->work, ucsi_init_work);
 	mutex_init(&ucsi->ppm_lock);
 	init_completion(&ucsi->complete);
@@ -2386,7 +2394,7 @@ void ucsi_unregister(struct ucsi *ucsi)
 
 	/* Make sure that we are not in the middle of driver initialization */
 	cancel_delayed_work_sync(&ucsi->work);
-	cancel_work_sync(&ucsi->resume_work);
+	cancel_delayed_work_sync(&ucsi->resume_work);
 
 	ucsi_debugfs_unregister(ucsi);
 
diff --git a/drivers/usb/typec/ucsi/ucsi.h b/drivers/usb/typec/ucsi/ucsi.h
index dc594388dcd08..1996f04ed5e68 100644
--- a/drivers/usb/typec/ucsi/ucsi.h
+++ b/drivers/usb/typec/ucsi/ucsi.h
@@ -484,7 +484,8 @@ struct ucsi {
 	struct ucsi_connector *connector;
 	struct ucsi_debugfs_entry *debugfs;
 
-	struct work_struct resume_work;
+	struct delayed_work resume_work;
+	int resume_retries;
 	struct delayed_work work;
 	int work_count;
 #define UCSI_ROLE_SWITCH_RETRY_PER_HZ	10
-- 
2.53.0

