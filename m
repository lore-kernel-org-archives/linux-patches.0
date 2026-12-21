Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874208;
	b=VZC1YOc1pdasYkrx54iu58A9jqdW2yxF1SMtRYoV19khVzS9DnWyfbXLPCFl0j+kzqWQ
	 JOd4ElLuxJLrtlauuzthXWxKq/pX65knILnEv569/494MbF5EzBzK0O5ZfAizlrk1JuSF
	 MiwykbPELLG5m6tMYMQ4Mb85jM70syCgsmK6gIDa1v72SYgfEepeRLs2iNXJU1yWEqbDq
	 rzJPeKB8vJeuTok2gqOeVJBhwWz+6mvw9mMk2XEHRELGQ3EzJOxQiOsDvXk9C7iQcwA8B
	 47OUsgV++JTpECRh5KxaV5mAPTXMwzRk9h3BVyCKDQ0+VUYv9En7qm04tlvtItN3WSQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874208;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=HN+ExPcBiT1xLwoqSKgc4mPDoTZzUJPzl8ArUqqOBus=;
	b=t9qmqhDV/gTfdQ5malTYujNFXWZl4nLfnVDcNhYwScZj4DQjM22fM+65MojX7yXmdwE7
	 bs/TNriCU59XeY4zG1faA8+IoahxSYNHfEWjrMX71BRLx2rPSypI+66zxGdRAn+lRU+al
	 aoRXk7HyOEeZxuo0C29liZYb7LyAgq8Ip6zHl6WGN/JNbFm/rR7aqgEQKwqVqw4vy/rDi
	 VLpplHoIdd2IkSxOetN0f6iPXo7KYvsvn66jqNx5lRNjq5urvp4Zvs9Vh0U1VPjIVoAak
	 ZeuwCgkEsxmm5Dok5HQgGyyBjvLRxEx4+v3Yo8w+ynz/9cEaI1QXGgPEQhOxKJ4Nqfw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=n6UIP48x;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91F756096467;
	Mon, 21 Dec 2026 17:30:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=n6UIP48x
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B11391F000E4;
	Mon, 21 Dec 2026 17:30:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874208;
	bh=HN+ExPcBiT1xLwoqSKgc4mPDoTZzUJPzl8ArUqqOBus=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=n6UIP48xXubb+3DGG2ijC7KpTS+0N30JP2mjysJKyGQKC0ff4AkKsx66Q4uIwP3Zj
	 8o7/N3blWpn2YqR652Gk4Dk0Ljyh2UtXW/6KqLXvt8pAqHY54bSscMkLK5MfnA7uGt
	 CJGnaXOJYDQo4np5DmpvcikJbsHB3ffbWlsvtBHkFKEWxRO+QLeiLSQRyItczRAvoQ
	 jZCnNgtMlrzKq5XbKrhcX21OKdHDCpBIJvtndixXrRmousNYj4f7vMoGMUahdqLAy6
	 PSJKCWePumWw9n3FLjHnKLCE3j98HmvG4yWk8EXoVfGBYA1f0uYAI4JnIIFQy2Pc97
	 FyJJ6WfGlTZBg==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Shivansh Dhiman <shivansh.dhiman@amd.com>,
	Sean Christopherson <seanjc@google.com>,
	Sasha Levin <sashal@kernel.org>,
	pbonzini@redhat.com,
	tglx@linutronix.de,
	mingo@redhat.com,
	bp@alien8.de,
	dave.hansen@linux.intel.com,
	x86@kernel.org,
	kvm@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3] KVM: SVM: Clear VMCB save area instead of entire VMCB on shutdown intercept
Date: Mon, 21 Dec 2026 11:57:33 -0500
Message-ID: <20261221171316.1184659-538-sashal@kernel.org>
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

From: Shivansh Dhiman <shivansh.dhiman@amd.com>

[ Upstream commit bdd05706f146a6aa3d6e0847fc3b4c61bf40901e ]

The AMD APM previously stated that after an intercepted shutdown, the
entire VMCB state is undefined. In practice, only the save area is
undefined and most of the control area remains valid. Revision 3.45 of
the APM now makes this explicit:

  "After an intercepted shutdown, the VMCB control area is valid (with
   the exception of offsets 60h, 61h, and 68h) and the VMCB state save
   area is undefined."

KVM zeroes the entire VMCB before INITing the vCPU based on the old
wording, discarding control area state that hardware preserves.

Clear only the save area and the three undefined control area fields
(int_ctl[15:0] and int_state) in line with the updated APM.

Also explicitly clear EVENTINJ. Hardware clears it on #VMEXIT, but only
if VMRUN fully entered the guest. Clearing it here should be
unnecessary, since a shutdown can only happen if the guest actually ran.
Do so anyway, as there is no reason to carry a stale event across the
vCPU reset, and the cost is negligible.

Signed-off-by: Shivansh Dhiman <shivansh.dhiman@amd.com>
Link: https://patch.msgid.link/20261008062643.1183018-1-shivansh.dhiman@amd.com
Signed-off-by: Sean Christopherson <seanjc@google.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Backport `bdd05706f146` to the checked-out Linux v7.3.6 tree.** Its
SVM shutdown handler erases the guest’s timestamp-counter offset along
with the rest of the VMCB. On the ordinary non-nested INIT path, KVM
retains the offset in software but does not write it back to the VMCB.
If the same vCPU runs again before another offset write, hardware guest
TSC reads use zero for the offset while KVM still reports the configured
value. The patch fixes that discrepancy, applies cleanly, and builds on
this tree. [Shutdown handler](/home/sasha/linux-
cve/arch/x86/kvm/svm/svm.c:2159) · [SVM offset
writer](/home/sasha/linux-cve/arch/x86/kvm/svm/svm.c:1009) · [KVM offset
readback](/home/sasha/linux-cve/arch/x86/kvm/x86.c:3292) · [AMD VMCB
layout, Table B-1](https://kib.kiev.ua/x86docs/AMD/AMD64/24593_APM_v2-
r3.45.pdf#page=829)

## Phase 1 — Commit message

- **1.1 Record:** Subsystem `KVM: SVM`. Action `Clear`. The stated
  intent is to narrow the VMCB clearing performed after an intercepted
  shutdown.
- **1.2 Record:** The complete trailers are `Signed-off-by: Shivansh
  Dhiman <shivansh.dhiman@amd.com>`, `Link:` to the v2 submission, and
  `Signed-off-by: Sean Christopherson <seanjc@google.com>`. The commit
  has no reporter, tester, review, acknowledgment, `Fixes`, or stable-
  copy trailer. [Linked submission](https://patch.msgid.link/20261008062
  643.1183018-1-shivansh.dhiman@amd.com)
- **1.3 Record:** The author attributes the full-page clear to older AMD
  manual wording. Revision 3.45 specifies that the save area is
  undefined and that only offsets `0x60`, `0x61`, and `0x68` are
  exceptions to control-area validity. The message identifies loss of
  valid state. It gives no affected kernel version, field-specific user
  report, or crash trace. [AMD APM §15.14.3](https://kib.kiev.ua/x86docs
  /AMD/AMD64/24593_APM_v2-r3.45.pdf#page=609)
- **1.4 Record:** This is a correctness fix despite the neutral subject
  verb. A nonzero TSC offset at `0x50` is a concrete example of valid
  state lost in this checkout.

## Phase 2 — Diff

- **2.1 Record:** One file, `arch/x86/kvm/svm/svm.c`, with 20 additions
  and 7 removals. The single hunk changes `shutdown_interception()`.
- **2.2 Record:** Previously, non-SEV-ES shutdown handling called
  `clear_page(svm->vmcb)` before synthesizing INIT. The replacement
  zeroes `vmcb->save`, masks off `int_ctl[15:0]`, and zeroes
  `int_state`, `event_inj`, and `event_inj_err`. The hunk also corrects
  the architectural comment. The handler still performs SMM exit when
  applicable, calls `kvm_vcpu_reset(vcpu, true)`, and returns
  `KVM_EXIT_SHUTDOWN` to userspace.
- **2.3 Record:** The bug is an overbroad reset. The VMCB contains guest
  state that needs reinitialization alongside control fields that KVM
  programs for hardware. Clearing the page destroys both. Explicitly
  clearing the injection fields also preserves the old handler’s
  behavior for pending injection.
- **2.4 Record:** The writes match the local structure layout and the
  AMD shutdown specification. The important qualification is that INIT
  still deliberately reprograms some controls, including `int_ctl`. The
  benefit is preserving valid fields that INIT does **not** reconstruct,
  such as `tsc_offset`. No locking, allocation, or ABI changes are
  involved. [Local VMCB layout](/home/sasha/linux-
  cve/arch/x86/include/asm/svm.h:136) · [Local
  initializer](/home/sasha/linux-cve/arch/x86/kvm/svm/svm.c:1117)

## Phase 3 — Git history

- **3.1 Record:** Blame attributes the current `clear_page()` line to
  `bc3d7c5570a0`, which moved it inside the SEV-ES guard. The original
  whole-page wipe was `memset(..., 0, PAGE_SIZE)` in `46fe4ddd9dbb`.
  That commit is an ancestor of v2.6.20 and local `HEAD`, and is absent
  from v2.6.19. This dates the clearing behavior.
- **3.2 Record:** The candidate has no `Fixes:` target. Inspection of
  `265e43530cb2` independently established when KVM switched from
  reinitializing the VMCB alone to synthesizing a full INIT. That change
  retained the whole-page wipe.
- **3.3 Record:** Related local history includes `a2620f8932fa` for
  leaving SMM on shutdown and `e27fc915c8f5` for control fields on
  failed VMRUN. Neither restores the TSC offset erased by this handler.
  The candidate was submitted as one patch.
- **3.4 Record:** Dhiman also authored x86 KVM changes for DEBUGCTL,
  DR6, and nested LBR virtualization. The checkout lists Christopherson
  and Paolo Bonzini as KVM/x86 maintainers. Christopherson signed the
  candidate and provided substantive review.
  [MAINTAINERS](/home/sasha/linux-cve/MAINTAINERS:14387)
- **3.5 Record:** No prerequisite is needed. The referenced fields,
  `GENMASK`, reset helper, and SEV-ES guard are available locally.
  Applying and compiling the isolated patch verified this directly.

## Phase 4 — Mailing-list evidence

- **4.1 Record:** `b4 dig` matched v2 by patch ID. It found v1 dated
  August 24 and v2 dated October 8, 2026. An automated v1 review
  questioned stale event injection. Christopherson explained the
  distinction between a VM exit after guest entry and an early VMRUN
  failure, and requested explicit clearing of both injection fields. V2
  implemented that request. The retrieved threads contain no NAK or
  stable nomination. [v1
  review](https://lore.kernel.org/kvm/asSA2uApsOMMCvgI@google.com/) ·
  [v2 submission](https://patch.msgid.link/20261008062643.1183018-1-
  shivansh.dhiman@amd.com)
- **4.2 Record:** `b4 dig -w` confirmed that both KVM/x86 maintainers,
  the KVM and x86 lists, and AMD developers were recipients.
  Christopherson’s reply establishes his review. Recipient status alone
  establishes no review or testing by the others.
- **4.3 Record:** The commit’s link leads to the patch. Neither revision
  supplies a user incident, reproducer, sanitizer finding, or affected-
  user count. The automated v1 comment concerns a proposed revision and
  supplies no observed crash.
- **4.4 Record:** The maintainer’s pull request identifies preservation
  of the Page Modification Logging (PML) index as the principal upstream
  motivation. This checkout lacks the AMD PML fields and the introducing
  commit. The local case rests on the independently verified TSC offset.
  [Maintainer’s pull request](https://kernelthread.org/t/20261119201813.
  15320-1-seanjc@google.com)
- **4.5 Record:** The successful exact-subject archive search returned
  KVM and automated-review messages. Direct stable-list queries returned
  HTTP 403 or a server error. A separate stable nomination or objection
  therefore remains unverified.

## Phase 5 — Code semantics

- **5.1 Record:** `shutdown_interception()` is the only modified
  function.
- **5.2 Record:** Its local caller is the SVM exit-handler dispatcher,
  through the `SVM_EXIT_SHUTDOWN` table entry. `init_vmcb()` enables
  that intercept. [Dispatch table](/home/sasha/linux-
  cve/arch/x86/kvm/svm/svm.c:3389) · [Dispatcher](/home/sasha/linux-
  cve/arch/x86/kvm/svm/svm.c:3630)
- **5.3 Record:** The relevant reset chain is `kvm_vcpu_reset()` →
  `svm_vcpu_reset()` → `init_vmcb()`. The initializer rebuilds selected
  controls and marks the VMCB dirty for hardware reload. It omits
  `tsc_offset`. The generic `kvmclock_reset()` resets paravirtual clock
  state and also omits the TSC offset. [Generic
  reset](/home/sasha/linux-cve/arch/x86/kvm/x86.c:9556) · [Clock
  reset](/home/sasha/linux-cve/arch/x86/kvm/x86.c:1996) · [SVM
  reset](/home/sasha/linux-cve/arch/x86/kvm/svm/svm.c:1287)
- **5.4 Record:** A VMM reaches the path through the vCPU `KVM_RUN`
  ioctl, the x86 guest-run loop, and `svm_handle_exit()`. An intercepted
  guest shutdown, including a triple fault, reaches the handler. The
  exit path can report shutdown to userspace regardless of whether
  userspace elects to run that vCPU again. [KVM_RUN](/home/sasha/linux-
  cve/virt/kvm/kvm_main.c:4499) · [SVM exit handling](/home/sasha/linux-
  cve/arch/x86/kvm/svm/svm.c:3709)
- **5.5 Record:** The SVM directory search found this single
  `clear_page(svm->vmcb)` site. A sibling nested-SVM error path
  explicitly clears both event-injection fields, providing a local
  example of the same field handling. [Nested SVM](/home/sasha/linux-
  cve/arch/x86/kvm/svm/nested.c:1104)

## Phase 6 — Checked-out tree

- **6.1 Record:** `git describe HEAD` returned **v7.3.6**, at
  `1a0388846138`. The Makefile agrees. The full-page clear is present at
  [svm.c line 2177](/home/sasha/linux-cve/arch/x86/kvm/svm/svm.c:2177).
- **6.2 Record:** `git apply --check --verbose` succeeded with a line
  offset of −50. The unmodified upstream patch then applied to an
  isolated copy and the patched `svm.o` compiled with `CONFIG_KVM_AMD=y`
  and `CONFIG_KVM_SMM=y`. No backport adjustment was required.
- **6.3 Record:** Inspection of the checked-out handler, reset
  functions, TSC writer, and path-limited history found no equivalent
  repair. In particular, `KVM_VCPU_TSC_OFFSET` readback still returns
  the software copy after the hardware copy has been erased. [TSC
  attribute implementation](/home/sasha/linux-
  cve/arch/x86/kvm/x86.c:3292)

## Phase 7 — Subsystem

- **7.1 Record:** **IMPORTANT**, specific to x86 KVM’s AMD SVM backend.
  `CONFIG_KVM_AMD` selects the driver for supported SVM processors.
  [Kconfig](/home/sasha/linux-cve/arch/x86/kvm/Kconfig:146)
- **7.2 Record:** The subsystem is active. The most recent 20 local
  `arch/x86/kvm` commits include November fixes for INIT, nested state,
  and SVM. The shutdown page clear itself substantially predates those
  changes.

## Phase 8 — Impact and risk

- **8.1 Record:** The affected population is VMMs running guests through
  the SVM backend on the non-SEV-ES shutdown path. The checkout’s
  existing `.config` disables host KVM, so I enabled it in the isolated
  verification build.
- **8.2 Record:** An intercepted shutdown executes the wipe
  deterministically. The clock discrepancy requires a nonzero offset and
  reuse of the vCPU before another offset write. The verified host entry
  point requires access to a KVM vCPU file descriptor. An arbitrary
  unprivileged guest-process trigger and production frequency are
  unverified.
- **8.3 Record:** **MEDIUM severity**, guest timekeeping correctness.
  AMD specifies that hardware adds the offset at `0x50` for guest
  timestamp reads. KVM documents the offset as userspace-configurable,
  including for migration. Losing it can therefore give a resumed guest
  a different TSC from the one its VMM configured. The evidence
  establishes the state mismatch without establishing a host crash,
  security impact, or observed outage. [AMD Table B-
  1](https://kib.kiev.ua/x86docs/AMD/AMD64/24593_APM_v2-
  r3.45.pdf#page=829) · [KVM TSC-offset
  documentation](/home/sasha/linux-
  cve/Documentation/virt/kvm/devices/vcpu.rst:241)
- **8.4 Record:** **Moderate benefit, low regression risk.** The fix
  preserves a documented guest clock setting on an exceptional path. Its
  field writes are narrow, the undefined state is still cleared, and the
  existing reset and userspace exit sequence is retained. Hardware
  runtime coverage is the principal remaining limit.

## Phase 9 — Stable decision

**9.1 Record:** The evidence for backporting is a concrete local state
mismatch, an architectural specification identifying the valid fields, a
reviewed single-hunk correction, a clean apply, and successful focused
testing. The limits are the conditional guest impact, absence of a
reported incident, and lack of a hardware run. PML support and stable-
list nomination contribute no weight to the verdict.

**9.2 Record:**

| Stable criterion | Result | Evidence |
|---|---|---|
| Obviously correct and tested | **PASS** | AMD’s field definitions,
successful patched-object build, and an executable byte-level test of
the changed writes. |
| Fixes a real user-affecting bug | **PASS** | A nonzero configured TSC
offset survives in KVM software while the current handler erases the
value used by hardware. |
| Important issue | **PASS** | A reused vCPU can expose an incorrect
guest timestamp counter. This is a functional correctness failure of
medium severity. |
| Small and contained | **PASS** | One shutdown handler, one hunk, 20
added and 7 removed lines. |
| No new features or APIs | **PASS** | The patch changes internal VMCB
clearing and preserves `KVM_EXIT_SHUTDOWN`. |
| Applies to this tree | **PASS** | Clean application and successful
compilation against v7.3.6. |

**9.3 Record:** No exception category is needed. This is a runtime
correctness fix.

**9.4 Record:** Backport the upstream patch as written to the checked-
out tree.

## Verification

| Phase | Actions and results |
|---|---|
| 1 | Read the commit body, author, and complete trailers with `git
show`. Checked AMD APM revision 3.45 §15.14.3 against the author’s
description. The AMD portal did not expose the PDF text directly, so I
verified the revision and wording in an archived copy of AMD’s manual. |
| 2 | Inspected the upstream patch and `--numstat`, the local packed
structures, and both reset implementations. Confirmed the single hunk,
exact field writes, and retained shutdown sequence. |
| 3 | Ran line-range blame, inspected `46fe4ddd9dbb`, `265e43530cb2`,
and `bc3d7c5570a0`, and checked ancestry against release tags and
`HEAD`. Ran file- and subsystem-limited history, subject, and author
searches. |
| 4 | Ran `b4 dig -c`, `-a`, `-w`, and `-m`. Read both revisions’
mailboxes, the maintainer’s review, and the pull request. Direct web
access to some lore pages failed, but the original threads were
recovered. Exact-subject and patch-ID searches succeeded. Direct stable-
list search remained unavailable. |
| 5 | Semcode was unavailable. Source searches and function-body
inspection verified the ioctl, dispatch table, reset chain, TSC readers
and writers, and sibling injection clearing. Confirmed that the ordinary
vCPU load path has no unconditional TSC-offset rewrite. |
| 6 | Checked `git describe HEAD`, the Makefile version, local file
history, patch applicability, and absence of AMD PML fields. Applied the
candidate only to a temporary source copy, built the patched object, and
verified the reviewed checkout files still matched `HEAD`. |
| 7 | Read `MAINTAINERS`, `arch/x86/kvm/Kconfig`, and the last 20 local
subsystem commits. |
| 8 | Cross-checked AMD’s TSC field definition, the KVM userspace
attribute, and the local INIT code. Compiled the patch’s clearing
statements against the real local structures and compared all 4,096
bytes of a seeded page for each of three patterns. All comparisons and
compile-time offset assertions passed. The first harness build used the
compiler’s default C dialect and failed; it passed after using Kbuild’s
GNU C11 dialect and kernel attribute spelling. |
| 9 | Checked the results against the [local stable
rules](/home/sasha/linux-cve/Documentation/process/stable-kernel-
rules.rst:8). **Unverified:** end-to-end SVM behavior on hardware
because `/dev/kvm` was unavailable, production incidence, and a separate
stable-list discussion. |

**YES**

 arch/x86/kvm/svm/svm.c | 27 ++++++++++++++++++++-------
 1 file changed, 20 insertions(+), 7 deletions(-)

diff --git a/arch/x86/kvm/svm/svm.c b/arch/x86/kvm/svm/svm.c
index ef1796aff6818..d7cfd4d41db4f 100644
--- a/arch/x86/kvm/svm/svm.c
+++ b/arch/x86/kvm/svm/svm.c
@@ -2163,18 +2163,31 @@ static int shutdown_interception(struct kvm_vcpu *vcpu)
 
 
 	/*
-	 * VMCB is undefined after a SHUTDOWN intercept.  INIT the vCPU to put
-	 * the VMCB in a known good state.  Unfortuately, KVM doesn't have
-	 * KVM_MP_STATE_SHUTDOWN and can't add it without potentially breaking
-	 * userspace.  At a platform view, INIT is acceptable behavior as
-	 * there exist bare metal platforms that automatically INIT the CPU
-	 * in response to shutdown.
+	 * The VMCB save area is undefined after a SHUTDOWN intercept, as are
+	 * control area offsets 60h, 61h, and 68h (int_ctl[15:0] and int_state).
+	 * INIT the vCPU to put the VMCB in a known good state.  Unfortunately,
+	 * KVM doesn't have KVM_MP_STATE_SHUTDOWN and can't add it without
+	 * potentially breaking userspace.  At a platform view, INIT is
+	 * acceptable behavior as there exist bare metal platforms that
+	 * automatically INIT the CPU in response to shutdown.
 	 *
 	 * The VM save area for SEV-ES guests has already been encrypted so it
 	 * cannot be reinitialized, i.e. synthesizing INIT is futile.
 	 */
 	if (!is_sev_es_guest(vcpu)) {
-		clear_page(svm->vmcb);
+		struct vmcb_control_area *control = &svm->vmcb->control;
+
+		memset(&svm->vmcb->save, 0, sizeof(svm->vmcb->save));
+		control->int_ctl &= ~GENMASK(15, 0);
+		control->int_state = 0;
+
+		/*
+		 * EVENTINJ is cleared on #VMEXIT, but only if VMRUN fully
+		 * entered the guest.  Manually clear the fields even though it
+		 * should be redundant, as there is no downside to doing so.
+		 */
+		control->event_inj = 0;
+		control->event_inj_err = 0;
 #ifdef CONFIG_KVM_SMM
 		if (is_smm(vcpu))
 			kvm_smm_changed(vcpu, false);
-- 
2.53.0

