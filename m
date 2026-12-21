Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874536;
	b=ISzvpExagbWGjZ5VzE1xuIR6+WWheYI4dRe1/qWAA46B/+z6Enfux7OydFp5IHac8Vzx
	 iGa9jBFoug2v6r0CKYjg/pa549L5PaK49LU0VUedI7RTIhhpsbQilR09pl3Bw++6FTQ8F
	 rmXblBfiDhSu1lbnxOJLQZyOYHl1aQamSJWka62xF1QgTF4JYGOSWK9XqDj/VUBorhk+N
	 HiTxmXi1m1y/Ep8QK+egdMODl8YmarzDhsC4uE277yo5ZurThKIPi6Av8Ekobf75RFUcN
	 zcrT9op9CCm7WVZraHkrGSpfHhs5Vb4VWKOeHL7lsDyb326gMB0q1j3NjqSouwlgZ3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874536;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=Ex5twzN6/lLKB7BakGWuAtHvg+zAbZ9Y2RCp5mCLWyM=;
	b=J3ik+A6m6N+jCVZJYyC7Fg2664uIiK1UuIA/5WZ4aPObWdPbnYo3jb0qHS7I6rvqpgtI
	 PaTyJtkvhxBFnqnJ5iN9pXnWJFmWUwfPKuACRnfpxcGscLJy3DwMQifrh4g1FQLQ0/tmm
	 R2OWdG3HBCYkiXQMHdCRGtZhRRvaaKn/Ha86aBsx109wtwkWj13pLsdX/gvey1IAhd0s0
	 EOd9Hwri4kkXYsZDQflwiIzJmJt/Sw7216NN3HRawNUTxzkncep97OXBa59ycQiG3xtp9
	 V9JGJXEWAHkN/ym5UBeYOSjyQnWjqtoEfBYh6h4UsUu01pcM74rsESUrKWDv46rmBnw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=d+fnhGx5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E80676126327;
	Mon, 21 Dec 2026 17:35:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=d+fnhGx5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 915B81F000D9;
	Mon, 21 Dec 2026 17:35:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874535;
	bh=Ex5twzN6/lLKB7BakGWuAtHvg+zAbZ9Y2RCp5mCLWyM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=d+fnhGx5sa9nZbCoIj0hmTybyuezmApsHAdGStld2ootVu7QEQmmXDQFaH7Hzb/sx
	 4PS2hkMF1opCsKqKTVszI70pFz7ndazpt4p8FmhTa9ZGvo99euWrLrsa5WtFo5E1z2
	 HCz26hS+t0WdbYbhZQCZNkQEtuHZsVaxhbpE164J8JBFmvLLjnF5SDEjFlOnLZQd/B
	 tL4jT5ytVhcMLTOACFpILiFQDh+CO7qv3xkj0/DEQrzkUKZJ6h/bDjC2kfKMhq3b6H
	 Dn/6IR2TR1azbFJm2ez/gGU7X0WxTGyZvCXuJZpxr20rTkKJEPYkyzr+KZe/BKlXFt
	 87fD+InFrfmCA==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Myeonghun Pak <mhun512@gmail.com>,
	Ijae Kim <ae878000@gmail.com>,
	Tony Luck <tony.luck@intel.com>,
	"Borislav Petkov (AMD)" <bp@alien8.de>,
	Sasha Levin <sashal@kernel.org>,
	jbaron@akamai.com,
	mchehab@kernel.org,
	linux-edac@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.18] EDAC/ie31200: Disable PCI device when probing fails
Date: Mon, 21 Dec 2026 12:00:38 -0500
Message-ID: <20261221171316.1184659-723-sashal@kernel.org>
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

From: Myeonghun Pak <mhun512@gmail.com>

[ Upstream commit 68a3e57814dea71157450ed5fb96c5cf62da8435 ]

ie31200_init_one() enables the PCI device before calling ie31200_probe1().
If probing fails, it returns without balancing the successful enable,
leaving the PCI enable count elevated.

Call pci_disable_device() on that failure path. This also covers the
direct ie31200_init_one() call from the module initialization fallback,
while preserving the existing return values and successful probe path.

This issue was identified during our ongoing static-analysis research while
reviewing kernel code.

Assisted-by: LLM
Co-developed-by: Ijae Kim <ae878000@gmail.com>
Signed-off-by: Ijae Kim <ae878000@gmail.com>
Signed-off-by: Myeonghun Pak <mhun512@gmail.com>
Signed-off-by: Tony Luck <tony.luck@intel.com>
Signed-off-by: Borislav Petkov (AMD) <bp@alien8.de>
Link: https://patch.msgid.link/20260913212500.60272-1-mhun512@gmail.com
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Backport `68a3e57814de` to the checked-out Linux v7.3.6 tree.** Each
time `ie31200_probe1()` fails after a successful `pci_enable_device()`,
this tree retains one PCI enable count. The count is visible through
sysfs and can prevent the PCI core from performing its final disable
when the last legitimate user releases the device. The patch applies
cleanly, and a before-and-after test confirmed that it restores the
previous count while preserving probe return values.

### Phase 1 — Commit message

| Step | Record: |
|---|---|
| 1.1 Subject | Subsystem `EDAC/ie31200`. Action verb `Disable`. The
stated intent is to release a PCI enable acquired by a probe that
subsequently fails. |
| 1.2 Tags | `Assisted-by: LLM` · `Co-developed-by: Ijae Kim
<ae878000@gmail.com>` · `Signed-off-by: Ijae Kim <ae878000@gmail.com>` ·
`Signed-off-by: Myeonghun Pak <mhun512@gmail.com>` · `Signed-off-by:
Tony Luck <tony.luck@intel.com>` · `Signed-off-by: Borislav Petkov (AMD)
<bp@alien8.de>` · `Link:` [original submission](https://patch.msgid.link
/20260913212500.60272-1-mhun512@gmail.com). There are no `Fixes`,
`Reported-by`, `Tested-by`, `Reviewed-by`, `Acked-by`, or stable `Cc`
trailers. |
| 1.3 Body | The authors found the imbalance through static analysis.
The stated symptom is an elevated enable count after probe failure. The
message identifies both the PCI callback and the module-init fallback.
It supplies no affected release, hardware incident, reproducer, or crash
trace. |
| 1.4 Hidden fix | The fix is explicit. The message identifies the
resource acquired, the failure path, and the missing release. |

### Phase 2 — Diff

| Step | Record: |
|---|---|
| 2.1 Inventory | One file, `drivers/edac/ie31200_edac.c`, with **3
additions and 1 deletion** in one hunk. `ie31200_init_one()` is the only
modified function. |
| 2.2 Behavior | A failed `pci_enable_device()` still returns `-EIO`
immediately. Previously, a nonzero `ie31200_probe1()` result returned
directly with the enable held. The patch first calls
`pci_disable_device(pdev)`, then returns the same result. On success, it
still takes a device-object reference only when `mci_pdev` is unset. |
| 2.3 Mechanism | PCI enable-count leak. `pci_enable_device()`
increments `enable_cnt`. `pci_disable_device()` decrements it and
performs the final disable only at zero. The fallback’s `pci_dev_put()`
releases a separate device-object reference and cannot balance the
enable. |
| 2.4 Quality | The cleanup sits in the one function shared by both
callers, after an enable known to have succeeded. An existing enable
held by another user keeps the count above zero. The hardware-facing
effect occurs when this probe held the last enable, where the PCI core
can clear active bus mastering. |

### Phase 3 — Git history

| Step | Record: |
|---|---|
| 3.1 Blame | `7ee40b897d18` introduced the driver with
`pci_enable_device()` followed by a direct return from
`ie31200_probe1()`. The commit is absent from v3.16, present in
v3.17-rc1 and v3.17, and an ancestor of this checkout. The first
released version with the imbalance was **v3.17**. |
| 3.2 Introducing commit | There is no `Fixes:` target. Inspection of
the original driver independently established the origin. `709ed1bcef12`
added the direct fallback in 2020 and retained the imbalance. |
| 3.3 Related changes | `498550e1fa7c` split up `ie31200_probe1()`.
`2a52cce64861` changed its configuration argument. `f18e71cd6c54` later
added `put_device(&priv->dev)` to memory-controller cleanup. That last
fix releases a different resource. |
| 3.4 Author | The path-limited author search found this candidate as
Myeonghun Pak’s only EDAC commit on the inspected `origin/master`
history. `MAINTAINERS` names Jason Baron for IE31200 and Tony Luck and
Borislav Petkov for EDAC core. |
| 3.5 Prerequisites | No prerequisite identified. The patch uses the
existing PCI API and existing probe return value. The entire driver file
in v7.3.6 matches the candidate’s parent byte for byte. |

### Phase 4 — Mailing list and reports

| Step | Record: |
|---|---|
| 4.1 Submission and review | `b4 dig` matched the patch by exact patch
ID. It found one revision, v1, in a five-message thread. Tony Luck
accepted the patch upstream. Borislav Petkov corrected the assistance
trailer and later commented on reply etiquette. The thread contains no
technical objection, test report, or stable nomination. [Review
thread](https://lore.kernel.org/linux-
edac/20260913212500.60272-1-mhun512@gmail.com/) |
| 4.2 Recipients | The original submission went to driver maintainer
Jason Baron. Tony Luck, Borislav Petkov, Ijae Kim, `linux-edac`, and
`linux-kernel` were copied. The archive establishes receipt by the
maintainers and replies from Luck and Petkov. It contains no review
reply from Baron. |
| 4.3 Bug report | The commit link leads to the static-analysis
submission. The thread and archive searches yielded no separate field
report for this leak. The affected-user count is unknown. |
| 4.4 Series | `b4 dig -a`, the newer-revision check, and the
author/subject search found a standalone patch. No companion patch or
later code revision surfaced. |
| 4.5 Stable discussion | Searches of the stable archive by subject and
enable-count terms found no independent nomination, objection, or reason
to withhold this change. |

### Phase 5 — Code semantics and reachability

| Step | Record: |
|---|---|
| 5.1 Function | `ie31200_init_one()` owns the enable operation and
decides whether to retain `mci_pdev`. |
| 5.2 Callers | `ie31200_driver.probe` invokes the function during PCI
driver binding. `ie31200_init()` also calls it directly after finding a
matching PCI device when registration has left `mci_pdev` unset. |
| 5.3 Callees | The wrapper calls `pci_enable_device()`,
`ie31200_probe1()`, and conditionally `pci_dev_get()`. The patch adds
`pci_disable_device()` on failure. Verified failure exits include an ECC
capability check returning `-ENODEV`, controller allocation returning
`-ENOMEM`, and mapping or EDAC registration failure returning `-ENODEV`.
|
| 5.4 Call chain | Normal binding reaches `pci_device_probe()` →
`__pci_device_probe()` → `pci_call_probe()` → `local_pci_probe()` → the
driver callback. On a negative callback return, the PCI core unwinds its
runtime-PM, IRQ, and device-object handling without releasing this
driver-acquired enable. Module initialization also reaches the wrapper
directly. Administrative module loading and driver binding are userspace
entry points. |
| 5.5 Similar patterns | `i5100_edac.c` explicitly calls
`pci_disable_device(pdev)` during failed initialization. The i3000 and
i3200 drivers also have enable-then-probe wrappers. This candidate
changes only IE31200. |

### Phase 6 — Local-tree applicability

| Step | Record: |
|---|---|
| 6.1 Presence | `git describe HEAD` returned **v7.3.6**, at
`1a0388846138`. The unchecked failure return is present at lines
660–666. [Local probe wrapper](/home/sasha/linux-
cve/drivers/edac/ie31200_edac.c:654) |
| 6.2 Application | The checkout and candidate parent both have driver
blob `6f5fdf43e7732`. `git apply --check --index` passed with the actual
commit diff. No backport adjustment is needed. |
| 6.3 Equivalent fixes | The local file history and current error paths
show no equivalent cleanup. The earlier controller-object reference fix
leaves `pdev->enable_cnt` untouched. |

### Phase 7 — Subsystem context

| Step | Record: |
|---|---|
| 7.1 Criticality | **PERIPHERAL** in the requested classification. This
is a hardware-specific Intel EDAC memory-controller driver. The patch
changes its probe wrapper only. |
| 7.2 Activity | The latest 20 local EDAC commits include active work on
Intel, AMD, Altera, and Versal drivers, including resource-lifetime
fixes. IE31200’s own recent changes include DIMM decoding and PCI ID
initializers. Its unbalanced enable predates those changes. |

### Phase 8 — Impact and risk

| Step | Record: |
|---|---|
| 8.1 Population | Systems with a matching Intel PCI device and
`CONFIG_EDAC_IE31200` enabled. The driver depends on PCI, x86, and Intel
machine-check support under EDAC. The checkout’s current `.config` has
`CONFIG_RAS` off, so that particular configuration does not enable the
driver. |
| 8.2 Trigger | PCI enable must succeed and the subsequent EDAC probe
must fail. Each such attempt retains one enable. A device lacking ECC
capability provides a concrete, timing-independent path. Direct module
loading requires `CAP_SYS_MODULE`, and the driver’s sysfs `bind`
attribute is owner-writable. No direct unprivileged trigger or field
frequency was established. |
| 8.3 Severity | **MEDIUM.** The PCI `enable` sysfs attribute exposes
the stale count. A later legitimate enable sees an already-enabled
device, and its matching disable can leave the count above zero,
skipping final disable. No crash, corruption, or security incident was
verified. |
| 8.4 Trade-off | **Moderate benefit, low regression risk.** The fix
restores PCI ownership accounting on every affected failure, including
fallback. The existing count protects other enable holders. Hardware
behavior at the final disable remains the principal untested aspect. |

### Phase 9 — Synthesis

**9.1 Record:** Evidence for backporting includes the confirmed local
leak, a reachable non-ECC failure path, the sysfs-visible consequence,
exact source compatibility, and passing branch tests. The limits are the
hardware-specific scope, the lack of field incidence data, and the
absence of a physical-device test.

**9.2 Record:** The six requested stable-rule checks are as follows.
[Local stable rules](/home/sasha/linux-cve/Documentation/process/stable-
kernel-rules.rst:9)

| Criterion | Result | Evidence |
|---|---|---|
| Obviously correct and tested | PASS | The acquisition and release
match. The patched driver object compiled, and isolated before-and-after
branch tests passed. |
| Fixes a real bug affecting users | PASS | A failed probe leaves the
device’s observable PCI enable count elevated. |
| Important issue | PASS | The repeatable resource imbalance interferes
with final PCI disable. Severity is medium. |
| Small and contained | PASS | One function, one hunk, 3 additions and 1
deletion. |
| No new feature or API | PASS | Uses the existing
`pci_disable_device()` API. |
| Applies to this tree | PASS | Identical parent file and successful
indexed applicability check. |

**9.3 Record:** No exception category is needed. This is an error-path
resource-release fix.

**9.4 Record:** The demonstrated accounting error and clean, tested
correction justify the backport to v7.3.6.

### Verification

| Phase | Actions and results |
|---|---|
| 1 | Located `68a3e57814de` by exact subject on `origin/master` and
read its full message and trailers. The older local `master` search
returned no match. |
| 2 | Inspected `git show --numstat --patch`, the complete driver probe
and fallback, and both PCI enable-count operations. Confirmed one
changed hunk and distinct enable and object-reference lifetimes. [Driver
fallback](/home/sasha/linux-cve/drivers/edac/ie31200_edac.c:815) · [PCI
enable](/home/sasha/linux-cve/drivers/pci/pci.c:2132) · [PCI
disable](/home/sasha/linux-cve/drivers/pci/pci.c:2254) |
| 3 | Ran line-limited blame, inspected the introducing and related
commits, tested ancestry against release tags and `HEAD`, and searched
path-limited file, function, and author histories. Checked maintainer
roles. [IE31200 maintainer entry](/home/sasha/linux-
cve/MAINTAINERS:9483) |
| 4 | Ran `b4 dig -c`, `-a`, `-m`, and `-w`, read all five messages, and
checked for newer revisions. `b4` rejected combining `-a` and `-m`, so
they were run separately. Direct web fetches failed and direct archive
queries returned HTTP 403. The b4 archive interface recovered the thread
and supported the report, series, and stable-list searches. [Original
submission and replies](https://lore.kernel.org/linux-
edac/20260913212500.60272-1-mhun512@gmail.com/) |
| 5 | With semcode unavailable, used source searches and manual
caller/callee tracing. Read the PCI probe unwind, driver fallback, ECC
and registration failures, device-reference helpers, and sibling driver
paths. [PCI callback unwind](/home/sasha/linux-cve/drivers/pci/pci-
driver.c:352) · [EDAC probe failures](/home/sasha/linux-
cve/drivers/edac/ie31200_edac.c:621) |
| 6 | Checked `git describe HEAD`, the Makefile version, commit
ancestry, driver blob IDs, local file history, and `git apply --check
--index`. The local file matches the candidate parent exactly and the
patch applies. |
| 7 | Checked EDAC `MAINTAINERS`, Kconfig and Makefile entries, and the
latest 20 path-limited subsystem and driver commits. [Driver
configuration](/home/sasha/linux-cve/drivers/edac/Kconfig:181) |
| 8 | Read the sysfs count accessor, PCI final-disable logic, module-
load capability check, and bind permissions. Compiled the patched driver
object against the local prepared headers. Tested the extracted original
and patched wrappers with stubbed callees across enable failure, probe
success, `-ENODEV`, and `-ENOMEM`, varying the starting count and cached
device pointer. All **16 cases per version** matched the expected
behavior. An initial harness build flagged the unused disable stub in
the original version, which was corrected before running both tests.
[Sysfs count](/home/sasha/linux-cve/drivers/pci/pci-sysfs.c:350) · [Bind
permissions](/home/sasha/linux-cve/drivers/base/bus.c:277) |
| 9 | Compared the findings with the checked-out stable rules and
confirmed the candidate is an ancestor of `origin/master`. Physical-
device behavior, field incidence, and any crash or security impact
remain **unverified**. The verdict rests on the enable-count leak and
its verified correction. |

**YES**

 drivers/edac/ie31200_edac.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/edac/ie31200_edac.c b/drivers/edac/ie31200_edac.c
index 6f5fdf43e7732..88af77ee07fe3 100644
--- a/drivers/edac/ie31200_edac.c
+++ b/drivers/edac/ie31200_edac.c
@@ -660,7 +660,9 @@ static int ie31200_init_one(struct pci_dev *pdev,
 	if (pci_enable_device(pdev) < 0)
 		return -EIO;
 	rc = ie31200_probe1(pdev, (struct res_config *)ent->driver_data);
-	if (rc == 0 && !mci_pdev)
+	if (rc)
+		pci_disable_device(pdev);
+	else if (!mci_pdev)
 		mci_pdev = pci_dev_get(pdev);
 
 	return rc;
-- 
2.53.0

