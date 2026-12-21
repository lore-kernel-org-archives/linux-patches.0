Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797875414;
	b=psBV9xuxyzt9QwySWVODM4VeKlDgx7RlgYpzfYLVc/LTd/T9gtznpwQpK2OrfY6aOXwk
	 wuoYUljqsXNThLI6GetIJVPGGgkTO17GwHf0Yu17Y2kjSCUgOGzrEQFR3BjkdkKJBqWg6
	 yiqcI6HFQmCCuiYqO7CsbbzRs03eURcniFlA6lpMzf9hODia9gK7DS8mfukTnlQmB/2EE
	 IAKY71eDDeE9kTKE2Ekjz0y7pa7i5QS+xs8VKilUjFgHfmtV5Fy4YZmSmSC+F+PqQrmeq
	 EgZ/m1nqXk/ORDfj3aI9rpocYIhcHyK1ZBubJ8+pNJ9Xoxbmf7wfrHJPDoN57p6RXag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797875414;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:X-stable:
	 X-Patchwork-Hint:X-stable-base:Content-Transfer-Encoding;
	bh=bg6g47ROy6f0LDKvfoeavt8mFLiFq67GjCYIdjfK77Q=;
	b=HTYKHz0BECorvZ2aY3ccUXdLo6O9bOBKf4k6teBWEEyiZTQfN+qqawN73ulxh8FZJy+h
	 c1a66N0e8KMbg564mahlu3Dd/3VI0CiXblqYYjJGA/ekpq9dFbMxlZEJuVVnkygrPQRtY
	 hZyV6QYgyz5j0b/beFnUQIk9kUN7iJkTQcf7OkpJYLs/CqMlf6zUZhIkwQR0nmD4cWAzI
	 38rMbkWFHiNz/tUZJVyBKZYH41fxThgqdvMRTtgNaoCxye1j4IY3MIrdGrTCVq36ykckH
	 rw4zORhjZKOaMGfRAJJXWDV7p7rvLMDHXXR3xW7vuynT0i3ZKfwCsUSerFGcs7V8z/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NPgBqQOb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 901CE608EC90;
	Mon, 21 Dec 2026 17:50:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NPgBqQOb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5A5FA1F008B3;
	Mon, 21 Dec 2026 17:50:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797875414;
	bh=bg6g47ROy6f0LDKvfoeavt8mFLiFq67GjCYIdjfK77Q=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=NPgBqQObOuQv5B03JzRX1KactqGMO6/y7qXyjitVfShQ3zE3GN0Z1qE7onaUm+BZp
	 eqT2E5x8Ii/A8mcubTcjwIYDXlA+uWcxFHLEFYzqcargyQep++eYlS7NMVlRtmXtKo
	 hBpYZDNftwqSNwWOvF6ROzu9Ug6Q/K5wJgVdCmZH7Jwwz4S0vxWQ4lOGBb2PyRGRiL
	 ZT0y5nNPnj5yxxzBgW5+c8uPqptN0R+cEbCfSJ11sxVnsuceVEeCI6nMzZl0VvDcap
	 540InFN5karF+B/N3NphnKMYvqGuO4MhhbrIqPRaLo6bvKSQ9Ky5stcic0csOtj7Gx
	 lTYPJo4jpsU3A==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Mattias Andersson <86.mattias@gmail.com>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	Sasha Levin <sashal@kernel.org>,
	alexhung@gmail.com,
	hdegoede@redhat.com,
	markgross@kernel.org,
	platform-driver-x86@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.1] platform/x86/intel/hid: Enable 5 button array on HP EliteBook x360 1030 G2
Date: Mon, 21 Dec 2026 12:08:42 -0500
Message-ID: <20261221171316.1184659-1207-sashal@kernel.org>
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

From: Mattias Andersson <86.mattias@gmail.com>

[ Upstream commit ea40f1e9f07aab937b9a217633be7a1f66260394 ]

The HP EliteBook x360 1030 G2 is a 2-in-1 convertible with volume up and
volume down buttons on the side of the chassis. These buttons are reported
through the intel-hid 5 button array, but the array is not enabled by
default on this model, so pressing them produces no input events at all.

Loading the driver with enable_5_button_array=1 makes both buttons work as
KEY_VOLUMEUP and KEY_VOLUMEDOWN. Add the model to button_array_table so the
array is enabled automatically.

Signed-off-by: Mattias Andersson <86.mattias@gmail.com>
Link: https://patch.msgid.link/20261005192915.25392-1-86.mattias@gmail.com
Reviewed-by: Ilpo Järvinen <ilpo.jarvinen@linux.intel.com>
Signed-off-by: Ilpo Järvinen <ilpo.jarvinen@linux.intel.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

I recommend backporting this to 7.3.y (YES). It adds a DMI quirk entry
to an existing driver, so it falls under the hardware-quirk exception.
The patch applies cleanly here, and an entry of exactly the same shape
for another HP model has already been taken into several stable trees.

## Phase 1: Commit message

- **1.1 Subject.** Record: subsystem `platform/x86/intel/hid`; verb
  "Enable"; adds a DMI entry so the 5-button array is used on the HP
  EliteBook x360 1030 G2.
- **1.2 Tags.** Record: Signed-off-by from Mattias Andersson (author)
  and Ilpo Järvinen (maintainer); Reviewed-by from Ilpo Järvinen; Link
  to `20261005192915.25392-1-86.mattias@gmail.com`. There is no
  Reported-by, Tested-by, Fixes: or Cc: stable.
- **1.3 Body.** Record: on this convertible the side volume up and
  volume down buttons produce no input events at all. Booting with
  `enable_5_button_array=1` makes them work as KEY_VOLUMEUP and
  KEY_VOLUMEDOWN, which means the author tested it on the real machine.
- **1.4 Hidden bug fix?** Record: not hidden. This is a plain hardware
  quirk: the firmware does not advertise the button array, so the
  buttons are dead.

## Phase 2: Diff analysis

- **2.1 Scope.** Record: one file, +7/-0, one new entry in the static
  `button_array_table[]` DMI table. Single-file, data-only change.
- **2.2 Code flow.** Record: `button_array_present()` (hid.c:680-700)
  returns true if HEBC v2 or v1 advertises the array, if the module
  parameter is set, or if `dmi_check_system(button_array_table)`
  matches.
  - Before: on this model it returns false, `priv->array` stays NULL,
    and `notify_handler()` drops events like 0xc4–0xc7 as "unknown
    event".
  - After: the array input device is created and those events go through
    `intel_array_keymap`.
- **2.3 Bug class.** Record: (h) hardware workaround, a DMI quirk table
  entry.
- **2.4 Quality.** Record: obviously correct. It is the same pattern as
  the existing "HP ProBook x360 440 G1" entry and uses the same
  DMI_SYS_VENDOR "HP" plus exact DMI_PRODUCT_NAME match. No logic
  changes, so the only effect is on machines whose DMI strings match.

## Phase 3: Git history

- **3.1 Blame.** Record: the quirk table and the `dmi_check_system()`
  hook have been in the driver for years. The neighbouring ProBook entry
  is c39023ca9a447, which first landed in `platform-drivers-x86-v7.2-1`.
- **3.2 Fixes: tag.** Record: none present, so nothing to follow.
- **3.3 File history.** Record: recent changes are other quirk entries
  (ProBook, X1 Fold 16, Surface Go 4) plus the recursion fix
  c085d82613d56. The patch stands alone and is not part of a series.
- **3.4 Author.** Record: the author is an outside contributor. It was
  applied and reviewed by Ilpo Järvinen, the pdx86 maintainer.
- **3.5 Dependencies.** Record: none. The only context is the ProBook
  entry, which is already in this tree.

## Phase 4: Mailing list

- **4.1 Discussion.** Record: `b4 dig -a` finds only v1 (2026-10-05).
  The thread has the patch plus Ilpo's "applied" reply. No NAKs or
  concerns.
- **4.2 Reviewers.** Record: the maintainer (Ilpo) reviewed and applied
  it.
- **4.3 Bug report.** Record: the report is the commit itself: the
  author's own hardware, confirmed with the module parameter.
- **4.4 Related patches.** Record: none; single patch.
- **4.5 Stable history.** Record: the earlier entries of the same kind
  were taken into stable. The ProBook x360 440 G1 entry is in 5.10.271,
  5.15.222, 6.1.189 and 6.12.111; the X1 Fold and Surface Go 4 entries
  also went to several trees.

## Phase 5: Semantic analysis

- **5.1 Functions touched.** Record: none. Only the `button_array_table`
  data changes.
- **5.2 Callers.** Record: the table is read only in
  `button_array_present()`, which is called from `intel_hid_probe()` at
  boot or module load.
- **5.3 Callees.** Record: the table's only consumer is
  `dmi_check_system()`; the rest of the path is the existing array
  registration.
- **5.4 Reachability.** Record: the entry takes effect only on this
  exact laptop model.
- **5.5 Similar patterns.** Record: the table already has 10 entries of
  the same kind.

## Phase 6: This tree

- **6.1 Buggy code present?** Record: the tree is v7.3.6. The table, the
  module parameter and the HEBC fallback all exist (hid.c:29, 104-170,
  695). The upstream commit ea40f1e9f07aa is not in this tree.
- **6.2 Backport difficulty.** Record: `git apply --check` of the
  upstream patch succeeds, so it applies cleanly.
- **6.3 Already fixed here?** Record: no EliteBook entry exists in this
  tree.

## Phase 7: Subsystem

- **7.1 Criticality.** Record: x86 platform driver, PERIPHERAL. It
  affects owners of one laptop model.
- **7.2 Activity.** Record: moderately active, mostly quirk additions.

## Phase 8: Impact and risk

- **8.1 Who is affected.** Record: owners of the HP EliteBook x360 1030
  G2.
- **8.2 Trigger.** Record: every press of the side volume buttons.
- **8.3 Severity.** Record: a hardware control that does nothing. Not a
  crash; MEDIUM functional impact for those users.
- **8.4 Risk/benefit.** Record: risk is close to zero (a data entry with
  an exact DMI match). The benefit is working volume buttons for these
  users, so the ratio clearly favours backporting.

## Phase 9: Synthesis

- **For:** a classic quirk entry, tested on the real hardware, reviewed
  and applied by the maintainer, applies cleanly, and identical in shape
  to quirks already taken in stable.
- **Against:** none.
- **Unresolved:** none that affect the decision.

Stable rules checklist:
1. Obviously correct and tested: PASS. The author verified it with the
   equivalent module parameter.
2. Fixes a real bug: PASS. The buttons produce no events.
3. Important issue: PASS under the hardware-quirk exception. Without it,
   a hardware control is non-functional.
4. Small and contained: PASS. +7 lines in one table.
5. No new features or APIs: PASS.
6. Applies to the local tree: PASS.

Exception category: hardware quirk / DMI match table entry for an
existing driver.

## Verification
- [Phase 1] Read the commit message and tags: maintainer Reviewed-by and
  Signed-off-by, Link present, no Reported-by or Fixes:.
- [Phase 2] Read `button_array_present()` and `notify_handler()` in this
  tree: with `priv->array` NULL, events other than 0xc0 are dropped with
  "unknown event".
- [Phase 3] `git log -- drivers/platform/x86/intel/hid.c`: the ProBook
  entry c39023ca9a447 is in HEAD, which supplies the patch's context.
- [Phase 3] `git show c39023ca9a447`: same mechanism, also confirmed by
  the author with `enable_5_button_array=1`.
- [Phase 4] `b4 dig -a`: single v1. The thread mbox has only the patch
  and Ilpo's "applied" reply, with no objections.
- [Phase 4] `grep` in `~/stable-queue/releases`: the ProBook, X1 Fold
  and Surface Go 4 entries were released in several stable trees.
- [Phase 6] `git describe HEAD` gives v7.3.6. `git merge-base --is-
  ancestor ea40f1e9f07aa HEAD` shows it is not in the tree. `git apply
  --check` succeeds.
- UNVERIFIED: the exact DMI_PRODUCT_NAME string on real hardware. I rely
  on the author's testing for this.

**YES**

 drivers/platform/x86/intel/hid.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/drivers/platform/x86/intel/hid.c b/drivers/platform/x86/intel/hid.c
index acd42e639fa49..6024bf29c4dfd 100644
--- a/drivers/platform/x86/intel/hid.c
+++ b/drivers/platform/x86/intel/hid.c
@@ -165,6 +165,13 @@ static const struct dmi_system_id button_array_table[] = {
 			DMI_MATCH(DMI_PRODUCT_NAME, "HP ProBook x360 440 G1"),
 		},
 	},
+	{
+		.ident = "HP EliteBook x360 1030 G2",
+		.matches = {
+			DMI_MATCH(DMI_SYS_VENDOR, "HP"),
+			DMI_MATCH(DMI_PRODUCT_NAME, "HP EliteBook x360 1030 G2"),
+		},
+	},
 	{ }
 };
 
-- 
2.53.0

