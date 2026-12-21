Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874527;
	b=y69JqBeD+C1W5BJC02OPweUq1SQ3QkAgwgUCV1PSP9Y9ylh41JDOavhZ7rpcN55fFX7O
	 AJs4OnZgrwLQ0vjypV2K9JKJvUiZlk3rclrNj8mRmobtC2Cso1ueVqppdFXD7rnF54LGz
	 Z2aVFEyD6ia+k0htRb+2OqN2ofsxIUfBLgfCg6vX27gx02lKLaw0hkrzJWgGmrqeZG35T
	 i0tJUNTZ5UHp0rWE9bODdEaCaFpjtYlhMNMc7HR8+q9nY4Opk2NtOZwiiKQUikR2m3geQ
	 tX4kck/MYXNM+TzA6D3jLo9RiuqfN0MhrKe9zDDoNvyKTeUD130NVffj8dFXEDtSluA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874527;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:X-stable:
	 X-Patchwork-Hint:X-stable-base:Content-Transfer-Encoding;
	bh=LbrA4qc9Qvj4xYCur5W01DpciMNHirQBdAPJvbZdX2I=;
	b=mdQMEaRTl+P0BXbYZVQ9AWQpRKAydZliIxeSYhigsqjPn8cs/sLwWgObx8e+QdJynGAs
	 yTFqm12p7vLj2zCA4wnY7ykFcTjv0bjsUi8TEuj0MgCiZCK7+OcjrhV+r1V98BICaHXUa
	 ZE8Gv4HPzKLQS7QElOytvFn+s4zh0newrwSmgFAZQ37CwKI2KID4Xoj3S7guCUDL6pCHD
	 aY4ihVwWg5Vo4BHic+tYx6723a9+K3e3MoX+oV5xjG8pTgqxl1iLhQ8lH5HOh6RwAZJc1
	 DdSCp+iqSiIZd6EQ4+egzZUiFBJM84ESvlzD9ANh2AbrOLIJ+vdgN+lAa2GoJLlpNMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LNXa9gkP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F5C5607F8D1;
	Mon, 21 Dec 2026 17:35:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LNXa9gkP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 799561F000DD;
	Mon, 21 Dec 2026 17:35:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874526;
	bh=LbrA4qc9Qvj4xYCur5W01DpciMNHirQBdAPJvbZdX2I=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=LNXa9gkPniV33lypaROnCVV1IOMpd/5fpitPjyiko7HiWp0iFJcuFJ6ADScYVrM/w
	 zfIJ/QBvFcXHLJYWTPmgZv0wlphQiBR+mMoOQ7vU/5OaK+W/hDZlPKxPkbmKwpB42x
	 F8BVNWSATR//8tSDDfRSTkamIkqbsRHNfkjZlfu0z1S7IWW71Mu0NYau4lCSQ0RDGu
	 wc1Ocwcy9z3DPF9Bvv2l6K7warR4rb56Ri7vwFzM+gwQZ7qtsu8D2ECDqPZBrv8ELV
	 VWq1STLTlXZOYyljGw3jJ87jS/Tea6+c5NhxlEfUzzY+ziY8j/2a+perul6p3IT9lH
	 EEawHg6Mf/IwA==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Shyam Sundar S K <Shyam-sundar.S-k@amd.com>,
	"Mario Limonciello (AMD)" <superm1@kernel.org>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	Sasha Levin <sashal@kernel.org>,
	hdegoede@redhat.com,
	markgross@kernel.org,
	platform-driver-x86@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3] platform/x86/amd/pmc: Add PMC driver support for AMD 1Ah Family DCh SoC
Date: Mon, 21 Dec 2026 12:00:33 -0500
Message-ID: <20261221171316.1184659-718-sashal@kernel.org>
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

From: Shyam Sundar S K <Shyam-sundar.S-k@amd.com>

[ Upstream commit 3d9d391f42ec3cd32e23b02c4b2443d7c3b3e9b8 ]

Add the PCI root complex device ID (0x1b20) for AMD Family 1Ah model DCh
to the PMC driver. This new model shares the same PMC configuration as
the existing Family 1Ah model 80h, so reuse amd_1ah_m80_cpu_info for the
device data.

Signed-off-by: Shyam Sundar S K <Shyam-sundar.S-k@amd.com>
Reviewed-by: Mario Limonciello (AMD) <superm1@kernel.org>
Link: https://patch.msgid.link/20260929155317.1710272-1-Shyam-sundar.S-k@amd.com
Reviewed-by: Ilpo Järvinen <ilpo.jarvinen@linux.intel.com>
Signed-off-by: Ilpo Järvinen <ilpo.jarvinen@linux.intel.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

## Analysis: platform/x86/amd/pmc: Add PMC driver support for AMD 1Ah
Family DCh SoC

**Recommendation: YES for 7.3.6.** This is a two-line PCI device-ID
addition to a driver that already exists here. It reuses a config struct
that is also already here and applies cleanly. Without it, the PMC
driver refuses to probe on Family 1Ah model DCh systems, so s2idle can't
reach S0i3 on that hardware.

### Phase 1: Commit message
- **1.1 Record:** Subsystem `platform/x86/amd/pmc`. Verb is "Add". It
  adds PCI root-complex ID 0x1b20 (Fam 1Ah model DCh) and maps it to the
  existing `amd_1ah_m80_cpu_info`.
- **1.2 Record:** Author is Shyam Sundar S K (AMD, maintainer of the AMD
  PMC driver).
  - Reviewed-by: Mario Limonciello (AMD) and Ilpo Järvinen (pdx86
    maintainer).
  - Link: patch.msgid.link/20260929155317.1710272-1-Shyam-
    sundar.S-k@amd.com.
  - No Reported-by, Fixes, Cc: stable or Tested-by.
- **1.3 Record:** No bug text. DCh "shares the same PMC configuration
  as" M80h.
- **1.4 Record:** It isn't a hidden bug fix. It belongs to the device-ID
  exception class.

### Phase 2: Diff
- **2.1 Record:** Two lines added: one `PCI_DEVICE_DATA` entry in
  `pmc_pci_ids[]` in pmc.c, and one `#define` in pmc.h. Single driver,
  surgical.
- **2.2 Record:** Before the change, `amd_pmc_set_cpu_info()` gets NULL
  from `pci_match_id()` for root device 0x1b20 and returns `-ENODEV`, so
  `amd_pmc_probe()` fails. After it, the device matches and gets
  `amd_1ah_m80_cpu_info`.
- **2.3 Record:** Category (h), a hardware device-ID addition.
- **2.4 Record:** Obviously correct. Matching is on the full root device
  ID, so no existing platform's behaviour changes.

### Phase 3: Git history
- **3.1 Record:** Blame shows the table entries come from c3a2521bcc8e49
  (M20H/M60H) and 043af31c8d303 (M80H, v7.2 merge window). Both are in
  this tree.
- **3.2 Record:** No Fixes: tag, so there is nothing to follow.
- **3.3 Record:** The upstream commit is 3d9d391f42ec3, merged for v7.4.
  It is a standalone single patch.
  - Related backports already here: a2b02a7870a04 (drops `scratch_reg`
    from M80 info), d7d78fc750c15 and 6565df5ee31b8.
  - Mainline 5013243b80341 (only create the idlemask debugfs file if
    `scratch_reg` exists) is not here, but isn't needed.
    `amd_pmc_idlemask_read()` in this tree already returns `-EINVAL`
    when `scratch_reg` is 0 (pmc.c:488).
- **3.4 Record:** The author is the AMD PMC/PMF maintainer and wrote the
  M20H/M60H/M80H entries too.
- **3.5 Record:** No dependencies. `amd_1ah_m80_cpu_info` exists here
  (pmc.c:181).

### Phase 4: Mailing list
- **4.1 Record:** `b4 dig -a` finds only v1 (2026-09-29). The thread has
  Mario's Reviewed-by and Ilpo's "applied to review-ilpo-next"
  (2026-10-12). No objections and no stable nomination.
- **4.2 Record:** pdx86 maintainer Ilpo reviewed and applied it.
- **4.3 Record:** No bug report exists; this is hardware enablement.
- **4.4 Record:** A lore search on the subject returns the patch, the
  review, the apply notice and the v7.4-1 pdx86 pull. The other two hits
  are unrelated.
- **4.5 Record:** No stable discussion found.

### Phase 5: Code semantics
- **5.1 Record:** Only the data table changes. The consumer is
  `amd_pmc_set_cpu_info()`.
- **5.2 Record:** It is called only from `amd_pmc_probe()`. That runs
  when the platform driver binds to an AMDI0005–AMDI000C ACPI device;
  the root is fetched with `pci_get_domain_bus_and_slot(0,0,0)`.
- **5.3 Record:** On success, probe:
  - maps the PMC registers through SMN; `amd_smn_init` finds roots
    generically with `pci_get_class(PCI_CLASS_BRIDGE_HOST)`, so no ID
    list is needed there;
  - registers the LPS0 s2idle handler;
  - sends the OS hint (`MSG_OS_HINT_RN`) using M80H's SMU mailbox
    registers.
- **5.4 Record:** It is reached at boot on that hardware and on every
  s2idle cycle afterwards.
- **5.5 Record:** `amd_is_stb_supported()` has no M80H case and so
  returns false for DCh, which is the same as M80H. Nothing else
  switches on the M80H ID inside pmc/.

### Phase 6: Local tree (v7.3.6)
- **6.1 Record:** The driver, the M80H entry and `amd_1ah_m80_cpu_info`
  are all present.
- **6.2 Record:** `git apply --check` succeeds; the pmc.c hunk applies
  at a 1-line offset.
- **6.3 Record:** Nothing in this tree covers 0x1b20.

### Phase 7: Subsystem
- **7.1 Record:** AMD laptop/desktop power management. Peripheral to
  IMPORTANT, since it controls whether s2idle reaches S0i3 on AMD client
  platforms.
- **7.2 Record:** Actively maintained, with several fixes already
  backported to 7.3.y.

### Phase 8: Impact and risk
- **8.1 Record:** Only affects systems with root complex 0x1b20 (Fam 1Ah
  model DCh).
- **8.2 Record:** Every boot and every suspend on that hardware.
- **8.3 Record:** Without the ID, probe fails with `-ENODEV` and no LPS0
  handler is registered. Suspend-to-idle then never reaches S0i3, which
  means high power draw in suspend on new AMD laptops. Severity is
  MEDIUM-HIGH (functional hardware support).
- **8.4 Record:** Benefit is high for owners of that hardware. Risk is
  very low: two lines, and other platforms can't match the new ID.

### Phase 9: Synthesis
- **9.1 Evidence for:** the device-ID exception applies, the patch is
  trivial, it was reviewed by the maintainer and by AMD, and the config
  it reuses already exists here. **Evidence against:** none. **Open
  questions:** none of substance.
- **9.2 Checklist:**
  1. Correct: PASS.
  2. Real issue: PASS, the driver doesn't bind on DCh.
  3. Importance: PASS under the device-ID exception.
  4. Small: PASS, 2 lines.
  5. No new feature or API: PASS (exception class).
  6. Applies to this tree: PASS.
- **9.3 Record:** New device ID for an existing driver.
- **9.4 Decision:** YES.

### Verification
- [Phase 1] Read the upstream commit 3d9d391f42ec3 message and tags
  (`git show`).
- [Phase 2] Diff is 2 insertions across pmc.c and pmc.h (`git show
  --stat`).
- [Phase 3] `git describe HEAD` gives v7.3.6.
- [Phase 3] Blame of pmc.c:199-201 shows c3a2521bcc8e49 and
  043af31c8d303; 043af31c8d303 is contained in platform-
  drivers-x86-v7.2-1.
- [Phase 3] `git log v7.3..HEAD -- pmc/` lists 4 backports, including
  a2b02a7870a04.
- [Phase 3] `git log v7.3..origin/master` (v7.4-rc5) shows 3d9d391f42ec3
  and 5013243b80341.
- [Phase 3] Read `amd_pmc_idlemask_read()`: it guards `!scratch_reg` at
  pmc.c:488, so 5013243b80341 isn't needed.
- [Phase 4] `b4 dig -a` shows a single v1. The `-m` mbox has Mario's
  Reviewed-by and Ilpo's applied notice.
- [Phase 4] `lei q` on the subject found 6 hits: the patch thread, the
  v7.4-1 pull, and 2 unrelated messages. None is stable-related.
- [Phase 5] Read `amd_pmc_set_cpu_info()` and `amd_pmc_probe()`: an
  unmatched root returns `-ENODEV` before LPS0 registration.
- [Phase 5] arch/x86/kernel/amd_node.c:227 finds SMN roots by PCI class,
  so it needs no ID.
- [Phase 5] `amd_is_stb_supported()` has no M80H case, so DCh behaves
  the same as M80H.
- [Phase 5] `git grep` on origin/master shows `1AH_MDCH`/0x1b20 used
  only in the two lines this patch adds.
- [Phase 6] `git apply --check` passes on v7.3.6 (1-line offset).
- UNVERIFIED: real-world DCh hardware behaviour. This relies on AMD's
  statement that DCh shares M80h's PMC configuration, which Mario
  Limonciello (AMD) also reviewed.

**YES**

 drivers/platform/x86/amd/pmc/pmc.c | 1 +
 drivers/platform/x86/amd/pmc/pmc.h | 1 +
 2 files changed, 2 insertions(+)

diff --git a/drivers/platform/x86/amd/pmc/pmc.c b/drivers/platform/x86/amd/pmc/pmc.c
index c2ca56ef3d4ee..07d8e6356cfc8 100644
--- a/drivers/platform/x86/amd/pmc/pmc.c
+++ b/drivers/platform/x86/amd/pmc/pmc.c
@@ -199,6 +199,7 @@ static const struct pci_device_id pmc_pci_ids[] = {
 	{ PCI_DEVICE_DATA(AMD, 1AH_M20H_ROOT, NULL) },
 	{ PCI_DEVICE_DATA(AMD, 1AH_M60H_ROOT, NULL) },
 	{ PCI_DEVICE_DATA(AMD, 1AH_M80H_ROOT, &amd_1ah_m80_cpu_info) },
+	{ PCI_DEVICE_DATA(AMD, 1AH_MDCH_ROOT, &amd_1ah_m80_cpu_info) },
 	{ }
 };
 
diff --git a/drivers/platform/x86/amd/pmc/pmc.h b/drivers/platform/x86/amd/pmc/pmc.h
index 6973a639d7e31..4633abf2cca1c 100644
--- a/drivers/platform/x86/amd/pmc/pmc.h
+++ b/drivers/platform/x86/amd/pmc/pmc.h
@@ -194,6 +194,7 @@ void amd_mp2_stb_deinit(struct amd_pmc_dev *dev);
 #define PCI_DEVICE_ID_AMD_1AH_M20H_ROOT		0x1507
 #define PCI_DEVICE_ID_AMD_1AH_M60H_ROOT		0x1122
 #define PCI_DEVICE_ID_AMD_1AH_M80H_ROOT		0x115b
+#define PCI_DEVICE_ID_AMD_1AH_MDCH_ROOT		0x1b20
 #define PCI_DEVICE_ID_AMD_MP2_STB		0x172c
 
 int amd_stb_s2d_init(struct amd_pmc_dev *dev);
-- 
2.53.0

