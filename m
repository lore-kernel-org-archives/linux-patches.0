Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874471;
	b=DIKe3bBvAJy72LnKeF8+V5LpL47LuIHwYUbNS58R+IRe4MEN/DTuIj8DarhuIjtVsMQC
	 VhkQoRuzdOJuSzddoWrV4FkQGhE3i7A9eIk9FVG2VY9VCFpz5avVYnV8LyEwFbZTxozkX
	 I1rHbsQFL/kKzP3OGWm9uGk3ccErQyG9uI7ha7zLDzb8dC+CxFjSaCmbTZ84dOPdu9ZlX
	 C43ZxALL6cBh8W17LiCilLNJ2WlMFlPL6xPeedosueHuyB+/Io71USZ2O/UDTcadn2X+O
	 ExRv5rMo4pYJJPnEdQPFRoEUoyo0o/D+1EA1XxrVZSZOt2n9IpAU2Q4uZvQvBBYXBhw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874471;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:X-stable:
	 X-Patchwork-Hint:X-stable-base:Content-Transfer-Encoding;
	bh=2XeikNYnCsZxEu3P8Rz6B/uER02lek99dm6Z9D5rNV0=;
	b=bScML7leQGHDlcyKeDANPo9uYQWuohpfv4zcCR3M8LJTIHsTQtB33II3TPpCDLsWFU6N
	 9HtK76zgRlG/vAR/PmgnqDJJdzN6uWIirmnD1Ic5HtOt6NSWucSGniB9WDj0aPkKK0n7U
	 upj/7Ror8SbijZTkSxxi5Gj2gSjHX9TFVUBX1zuGW8VWP3ddhM0y/IAImsUtntAkjkyZU
	 Zsl+NA5X5FcK59tMh6Rtp8EYTNOVy9OsfzB48imtvBqI4yZ3B9uY3zpL99szXCDvMWlXw
	 x1F4+M+ttU7mRgSV4k33TQtytapeIZthyoKcLJ3Y2R3rcb96IIic1Gxoylxan9hUA9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F+M6cIQ1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C83160A8D0E;
	Mon, 21 Dec 2026 17:34:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F+M6cIQ1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 244441F000DC;
	Mon, 21 Dec 2026 17:34:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874471;
	bh=2XeikNYnCsZxEu3P8Rz6B/uER02lek99dm6Z9D5rNV0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=F+M6cIQ19q73hkPhGxG452QhWrGh3atn3r3hOBsGj7fpZx6kKvADDNXNw1Aqg7dUj
	 ykktgyJFxprIJvcJLI6hfyrFvrcTZ13hckJfDRi5dHIYV26uZ1JtbR81RBrjijsY83
	 GzD2kBZg8JiT9lLvSk6yIt9qp6BJZFw2wxPKLFc4IZEmybHTYUI/HCIznQal+WHY/+
	 ieqNzEC+kkEsBOkolFzockdsi7XWm7J1CvmQBykYOC2mAFTNpeLA3vxiX8PWrGlYkT
	 ADuHN+45we0Nzku2BqFaK3U/2WhgcX1bk137PjJMuuxZFS1B0LxfDN3cnb/cS/OhqO
	 W863jXrk94Ehg==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Marco Giunta <marco_giunta@outlook.it>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	Sasha Levin <sashal@kernel.org>,
	hdegoede@redhat.com,
	markgross@kernel.org,
	platform-driver-x86@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.12] platform/x86: ideapad-laptop: Map Smart Connect hotkey to KEY_LINK_PHONE
Date: Mon, 21 Dec 2026 11:59:59 -0500
Message-ID: <20261221171316.1184659-684-sashal@kernel.org>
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
Content-Type: text/plain; charset=UTF-8
X-stable: review
X-Patchwork-Hint: Ignore
X-stable-base: Linux 7.3.10
Content-Transfer-Encoding: 8bit

From: Marco Giunta <marco_giunta@outlook.it>

[ Upstream commit ccc8c8481c1fce1ec092a91883f3a7604f70fc06 ]

On certain 2025 Lenovo laptops, such as the Yoga Pro 7 14ASP10 and Legion
Pro 7 16AFR10H, the F11 key includes a symbol showing a laptop, a tablet
and a smartphone. According to the user manual, the key starts the Lenovo
Smart Connect app, which connects the laptop to phones and tablets.

These laptops send WMI hotkey event 0x48 (scancode 0x148) when the key
is pressed, which is currently reported as KEY_UNKNOWN. Map it to
KEY_LINK_PHONE as the closest match, as thinkpad_acpi does for the
Microsoft Phone Link and Intel Unison keys, see
commit 7ba618e893a4 ("platform/x86: thinkpad_acpi: Add support for new
phone link hotkey") and commit b511bbfe4242 ("platform/x86: thinkpad_acpi:
handle HKEY 0x1402 event").

Signed-off-by: Marco Giunta <marco_giunta@outlook.it>
Link: https://patch.msgid.link/SN6PR19MB2303EBD5288E51BA50D904EFFCB92@SN6PR19MB2303.namprd19.prod.outlook.com
Reviewed-by: Ilpo Järvinen <ilpo.jarvinen@linux.intel.com>
Signed-off-by: Ilpo Järvinen <ilpo.jarvinen@linux.intel.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

# ccc8c8481c1fc: ideapad-laptop, map the Smart Connect hotkey to
KEY_LINK_PHONE (local tree v7.3.6)

My verdict is YES. This adds a hotkey keymap entry for existing
hardware, the same kind of change as a device-ID or quirk addition. It
is one table line in a driver this tree already has. The patch doesn't
apply cleanly but goes in with fuzz 1, and ideapad keymap additions have
gone to stable at least eight times before.

## Phase 1: Commit message

**1.1 Subject.** Record: subsystem `platform/x86: ideapad-laptop`; verb
"Map"; intent: report WMI hotkey 0x48 as KEY_LINK_PHONE instead of
KEY_UNKNOWN.

**1.2 Tags.** Record:
- Signed-off-by: Marco Giunta, the author.
- Link: patch.msgid.link/SN6PR19MB2303…
- Reviewed-by and Signed-off-by: Ilpo Järvinen, the pdx86 maintainer.
- No Fixes:, Reported-by:, Tested-by: or Cc: stable.

**1.3 Body.** Record: on 2025 Lenovo laptops (Yoga Pro 7 14ASP10, Legion
Pro 7 16AFR10H), the F11 "Smart Connect" key sends WMI event 0x48
(scancode 0x148). The kernel reports it as KEY_UNKNOWN, so the key does
nothing useful. The commit maps it to KEY_LINK_PHONE, as thinkpad_acpi
already does for its phone-link keys.

**1.4 Hidden bug fix?** Record: not a hidden memory-safety fix. It is a
hardware-enablement fix: a key on shipping hardware does not work, and
adding a keymap entry fixes it.

## Phase 2: Diff

**2.1 Inventory.** Record: one file, +2/-0 (a comment and a `KE_KEY`
entry in the static `ideapad_keymap[]` table). No function logic
changes. Single-file, surgical.

**2.2 Flow.** Record: `ideapad_wmi_notify()` →
`ideapad_input_report(priv, value | IDEAPAD_WMI_KEY)` →
`sparse_keymap_report_event()`. Before the patch, 0x148 has no table
entry and is reported as KEY_UNKNOWN. After it, 0x148 is reported as
KEY_LINK_PHONE.

**2.3 Mechanism.** Record: category (h), a hardware workaround. It is a
keymap-table addition, the same class as a device-ID or quirk entry.

**2.4 Quality.** Record: obviously correct. KEY_LINK_PHONE (0x1bf)
exists in uapi, and no other entry uses 0x48, so nothing conflicts. The
only behaviour change is on machines that already send 0x48, which today
get KEY_UNKNOWN. Regression risk is essentially zero.

## Phase 3: Git history

**3.1 Blame.** Record: the neighbouring WMI keymap entries come from
02c6e43397c39e, 36e66be874a7ea, f492f5f3e4e540, f32e02417614d3 and
cbf3dc32609b97. The keymap infrastructure has been in the tree for many
releases.

**3.2 Fixes:.** Record: no Fixes: tag, which is expected for a keymap
addition.

**3.3 File history.** Record: upstream, the commit sits between
995b085f0e287 (adds the 0x46 Mode key) and 97fa641b21c0b. 995b085f0e287
is not in v7.3.6, and its added line is in this patch's trailing
context. That is the only interaction. There is no functional
dependency.

**3.4 Author.** Record: occasional contributor (one other platform
commit, 6f5f85d10e937). The pdx86 maintainer reviewed and applied it.

**3.5 Prerequisites.** Record: only KEY_LINK_PHONE (1bebc7869c99d),
which is in this tree. The commit stands alone.

## Phase 4: Mailing list

**4.1 Discussion.** Record: `b4 dig -a` found a single v1 (2026-09-16)
and no other revisions. The thread has two messages: the patch and
Ilpo's "applied to review-ilpo-next" reply. No objections, no stable
discussion.

**4.2 Reviewers.** Record: Ilpo Järvinen, the subsystem maintainer.

**4.3 Bug report.** Record: none linked. The motivation is the author's
own hardware and the user manual.

**4.4 Series.** Record: standalone single patch.

**4.5 Stable history.** Record: in ~/stable-queue, the only ideapad-
laptop patch in 7.3.6 is an unrelated one (evaluate-acpi-methods).
Earlier stable releases did take ideapad keymap additions: 6.1.4,
6.1.50, 6.1.142, 6.4.13, 6.6.95, 6.11.11, 6.12.31 and 6.14.9.

## Phase 5: Code semantics

**5.1 Functions.** Record: none modified; only the data table changes.

**5.2 Callers.** Record: the table is consumed by `ideapad_input_init()`
through sparse_keymap. Lookups happen from the WMI fn-key notify path.

**5.3 Callees.** Record: `sparse_keymap_report_event()` turns the
scancode into an input event.

**5.4 Reachability.** Record: reached when the user presses the physical
key. No security relevance.

**5.5 Similar patterns.** Record: thinkpad_acpi maps 0x1320 and 0x1402
to KEY_LINK_PHONE (thinkpad_acpi.c:3289-3290). Both of the thinkpad
commits the message cites (7ba618e893a4, b511bbfe4242) are in the tree.

## Phase 6: Local tree

**6.1 Code present?** Record: yes. `drivers/platform/x86/lenovo/ideapad-
laptop.c` has `ideapad_keymap[]` with the WMI entries, and the 0x48 slot
is unmapped.

**6.2 Apply.** Record: `git apply --check` fails because the 0x46
context line is missing. `patch -p1 --dry-run` succeeds with fuzz 1
(offset 4), and `git apply -C2` succeeds. The resolution is trivial:
drop the context line.

**6.3 Related fixes.** Record: none already present.

## Phase 7: Subsystem

**7.1** Record: platform/x86 vendor driver; PERIPHERAL, but covering a
large population of Lenovo consumer laptops.

**7.2** Record: actively maintained, with regular keymap additions as
new models ship.

## Phase 8: Impact and risk

**8.1** Record: owners of 2025 Lenovo Yoga/Legion models whose firmware
sends 0x48.

**8.2** Record: triggered every time the key is pressed.

**8.3** Record: the key emits KEY_UNKNOWN and is unusable. Userspace can
remap only through hwdb, by scancode. Severity is LOW-MEDIUM, a
functional hardware issue.

**8.4** Record: small benefit (a working key on current hardware)
against near-zero risk (one table entry). The trade-off is favourable.

## Phase 9: Synthesis

**9.1 Evidence.**
- For: a hardware keymap addition to an existing driver, two lines,
  reviewed by the maintainer, with a long record of the same kind of
  change going to stable.
- Against: not a crash or security fix, and it needs a fuzzed apply.
- Unresolved: nothing material.

**9.2 Stable rules.**
1. Obviously correct and tested: PASS.
2. Fixes a real issue: PASS (a non-working key on shipping laptops).
3. Important issue: FAIL on strict severity, but the hardware exception
   covers it.
4. Small and contained: PASS (+2 lines).
5. No new features or APIs: PASS. KEY_LINK_PHONE already exists, so this
   only maps hardware to an existing code.
6. Applies to this tree: PASS, with fuzz 1.

**9.3 Exception.** Record: the hardware quirk/keymap category,
equivalent to a device-ID addition.

## Verification
- [Phase 1] Read the upstream commit ccc8c8481c1fc on origin/master:
  tags as listed; first in next-20261016.
- [Phase 2] Read `ideapad_wmi_notify()`: fn-key events go through
  `ideapad_input_report()`, then `sparse_keymap_report_event()`. No 0x48
  entry exists in the local keymap.
- [Phase 3] git blame on lines 1355-1370 shows a long-standing keymap.
  `git merge-base --is-ancestor 995b085f0e287 HEAD` returned 1 (not in
  tree), which explains the context mismatch.
- [Phase 3] 1bebc7869c99d (KEY_LINK_PHONE), 7ba618e893a4 and
  b511bbfe4242 are all ancestors of HEAD.
- [Phase 4] `b4 dig -a` found only v1. The saved thread holds just the
  maintainer's "applied" reply, with no objections and no stable
  discussion.
- [Phase 4] ~/stable-queue: ideapad keymap additions in 6.1.4, 6.1.50,
  6.1.142, 6.4.13, 6.6.95, 6.11.11, 6.12.31 and 6.14.9.
- [Phase 6] `git describe HEAD` gives v7.3.6. `git apply --check` failed
  on context; `patch --dry-run` succeeded with fuzz 1; `git apply -C2
  --check` succeeded.
- UNVERIFIED: whether other Lenovo models send 0x48 with a different
  meaning. If any did, they would get KEY_LINK_PHONE instead of
  KEY_UNKNOWN, which is harmless.

**YES**

 drivers/platform/x86/lenovo/ideapad-laptop.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/platform/x86/lenovo/ideapad-laptop.c b/drivers/platform/x86/lenovo/ideapad-laptop.c
index 63186d655b34f..affd16a134a58 100644
--- a/drivers/platform/x86/lenovo/ideapad-laptop.c
+++ b/drivers/platform/x86/lenovo/ideapad-laptop.c
@@ -1362,6 +1362,8 @@ static const struct key_entry ideapad_keymap[] = {
 	{ KE_KEY,	0x44 | IDEAPAD_WMI_KEY, { KEY_PROG1 } },
 	/* Eye */
 	{ KE_KEY,	0x45 | IDEAPAD_WMI_KEY, { KEY_PROG3 } },
+	/* Lenovo Smart Connect */
+	{ KE_KEY,	0x48 | IDEAPAD_WMI_KEY, { KEY_LINK_PHONE } },
 	/* Performance toggle also Fn+Q, handled inside ideapad_wmi_notify() */
 	{ KE_KEY,	0x3d | IDEAPAD_WMI_KEY, { KEY_PROG4 } },
 	/* Mode, opens a profile chooser; the Fn+Q button cycles the profile */
-- 
2.53.0

