Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873391;
	b=X99CXkG9gJiwksQj+Yy5eDKNTgVDBYXB/44qZ+swGFp1+sBVqUEr7o2u4161Thj4ynXI
	 P2fDcMG+KEtqebTVbnFtOggSH1gxWx7ujaeeTCv7KnTdjFqzzu2qSB6qLEIExrV6CvJ57
	 L5yGv2Vp9BJpXJmZZLkhnVV0/2DQAZJMzk7L+2xKaFJLSa1lgCbox2QStxG4O/6YWGJZ7
	 K7ykGR40Ozg8tsoozGqhtQNIwTKm+ww/RQVzbHoR0uF0wEtybGNeD88jpK/swTnxAeteK
	 f9+GN/g1GmFXWQRc9Mx+EyfwGJvWOqyUv4P86TBWAbYYjDZzPlL7GnAL8jttOzaT4PQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873391;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=UjLHAbHUIj5vEMluWnpBXD9T2rOyuocBpAx5Iu+Dcfs=;
	b=i3qDBX5N+2j0kK2KOq4SJGq05uzaTYXZOkdeulv32CBeRYJmzKo8kgWyVy7Ggm+IeMIW
	 XR+nocPayMMDhnNvzPlNbhU8G0PjNOGWHsnOBRbcuOwKcfbjiq74t1rMZ3fP89QPRcUsT
	 t3i8JnP2TO0FZbsxp9j406owQ7D3qV3yXIkXxwDevxnU4ttQENIqd8UaQ5XEYqExLd/+l
	 16qTg9ukC+Hum2QfX3x58PATZBWnXYYubdYLRG5rLw26mI5grEuF7V76e4yq9EyrHNl+g
	 wdkYhwQpImTsKE2yW/A70cmKrxTNqpSMdAEQUTQj6XLMOne5s9/fFz9pFyf+CVexXsQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="e0Rh/d3a";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4BE45607961B;
	Mon, 21 Dec 2026 17:16:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=e0Rh/d3a
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AAEFB1F000E7;
	Mon, 21 Dec 2026 17:16:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797873390;
	bh=UjLHAbHUIj5vEMluWnpBXD9T2rOyuocBpAx5Iu+Dcfs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=e0Rh/d3aJrGXgqJKEgUoHQLSSq74MdVSqgCNDBzER1qISg3jSBxe0kp3KuC6nPg1R
	 cBfXCJKaFQTOq8vbJXB4lLNxLItOKOZAihOyYKmtGGkbu9kCYRrteaaw3i/DksP74c
	 ldRDNNIlycl+U443wyWZJE0qdBVJi6tbyvDbumQ8Rso6ybE5/ksEKcrswBDJT/DHzO
	 +epWDf5eTPzgCkzTlBOGFcmGw/ZEyLCZA9Ku3q1ad+6U+zG1bhpN56g/51UpeTJqwz
	 3S+y5uPXk3ggWSgFB9CEiddSmg90RFbLKPNgfDHvIK4447wrl3LbQhabw89C31nv3W
	 kNreMsfa8HwXQ==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Emmanuel Grumbach <emmanuel.grumbach@intel.com>,
	Miri Korenblit <miriam.rachel.korenblit@intel.com>,
	Sasha Levin <sashal@kernel.org>,
	gregory.greenman@intel.com,
	kvalo@kernel.org,
	davem@davemloft.net,
	edumazet@google.com,
	kuba@kernel.org,
	pabeni@redhat.com,
	linux-wireless@vger.kernel.org,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3] wifi: iwlwifi: honor the per-channel 320 MHz regulatory flag
Date: Mon, 21 Dec 2026 11:50:20 -0500
Message-ID: <20261221171316.1184659-105-sashal@kernel.org>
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

From: Emmanuel Grumbach <emmanuel.grumbach@intel.com>

[ Upstream commit 01d682fdd6e3e2427841498d601bacf0f486f7c7 ]

When support for the MCC update response version 8 was added, the API
change was implemented only partially. That version introduced two new
pieces of information about 320 MHz: the global capability
REG_CAPA_V5_320MHZ_ALLOWED and a per-channel bit, BIT(12), in the
channel flags carried by the response. Only the former was picked up.
BIT(12) kept its previous meaning in the driver, NVM_CHANNEL_DC_HIGH,
a leftover from old devices that nothing used, so the new bit was
silently dropped.

The two are not equivalent, the per-channel bit can be more restrictive
than the global capability. When that happens, cfg80211 is told that
320 MHz is allowed, mac80211 builds a 320 MHz channel context, and the
firmware rejects the resulting PHY_CONTEXT_CMD and asserts with
0x200014FC.

Rename the bit to NVM_CHANNEL_320MHZ and set NL80211_RRF_NO_320MHZ for
the channels that don't have it, so that we cap the bandwidth at
160 MHz instead of asserting the firmware. The bit is checked in every
band, so that a future band that supports 320 MHz is covered as well.

Assisted-by: GitHub-Copilot:claude-opus-5
Closes: https://bugzilla.kernel.org/show_bug.cgi?id=221675
Signed-off-by: Emmanuel Grumbach <emmanuel.grumbach@intel.com>
Link: https://patch.msgid.link/20260930122439.08094e4c344f.Ic0a4bf544fd6ebaf1fc62b40bf463bd289e58cf0@changeid
Signed-off-by: Miri Korenblit <miriam.rachel.korenblit@intel.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Backport `01d682fdd6e3` to the checked-out Linux v7.3.6 tree.** Its
iwlwifi driver can advertise 320 MHz on a channel where the firmware
forbids it. On Intel BE200 hardware, that mismatch caused firmware
assertion `0x200014FC` and loss of Wi-Fi connectivity. The patch applies
cleanly. In a host-side test of the v7.3.6 parser, the restricted-
channel case failed before the patch and passed afterward. [Local
regulatory parser](/home/sasha/linux-
cve/drivers/net/wireless/intel/iwlwifi/iwl-nvm-parse.c:1630) · [Hardware
report](https://bugzilla.kernel.org/show_bug.cgi?id=221675#c2)

### Phase 1 — Commit message

| Step | Record: |
|---|---|
| 1.1 Subject | Subsystem `wifi: iwlwifi`. Action verb `honor`. The
intent is to enforce the firmware’s per-channel 320 MHz permission when
building regulatory rules. |
| 1.2 Tags | `Assisted-by: GitHub-Copilot:claude-opus-5` · `Closes:
https://bugzilla.kernel.org/show_bug.cgi?id=221675` · `Signed-off-by:
Emmanuel Grumbach <emmanuel.grumbach@intel.com>` · `Link:` [original sub
mission](https://patch.msgid.link/20260930122439.08094e4c344f.Ic0a4bf544
fd6ebaf1fc62b40bf463bd289e58cf0@changeid) · `Signed-off-by: Miri
Korenblit <miriam.rachel.korenblit@intel.com>`. The commit has no
`Fixes`, `Reported-by`, `Tested-by`, `Reviewed-by`, `Acked-by`, or
stable `Cc` trailer. The original mailing-list submission does identify
the introducing commit. |
| 1.3 Body | MCC update response **version 8** added a domain-wide
permission and a per-channel permission. The driver read the former and
retained the obsolete `DC_HIGH` interpretation of channel bit 12. The
author identifies a rejected `PHY_CONTEXT_CMD` and firmware assert
`0x200014FC`. The body gives a firmware API version, without naming a
kernel release. |
| 1.4 Hidden fix | The subject describes regulatory behavior. The body
and hardware report establish the operational consequence: a normal
connection can leave the wireless interface unusable. [Bug
report](https://bugzilla.kernel.org/show_bug.cgi?id=221675#c0) |

### Phase 2 — Diff analysis

| Step | Record: |
|---|---|
| 2.1 Inventory | `iwl-nvm-parse.c` **+3/−3**, `iwl-nvm-parse.h`
**+5/−2**, `tests/nvm_parse.c` **+20/−4**. Total **+28/−9**, confined to
one driver. The changed functions are `iwl_nvm_print_channel_flags()`,
`iwl_nvm_get_regdom_bw_flags()`, and `test_nvm_flags()`. |
| 2.2 Hunk behavior | The C file moves two channel-count constants into
the private header, changes the debug label from `DC_HIGH` to `320MHZ`,
and adds the per-channel bandwidth check. The header updates the enum
name and documentation while retaining `BIT(12)`. The test file updates
its copyright, adds channel index and global capabilities to each case,
adds two 6 GHz cases, and passes those inputs to the parser. |
| 2.3 Mechanism | This fixes a permission-check omission on the normal
regulatory path. An absent per-channel bit now sets
`NL80211_RRF_NO_320MHZ`. The existing global check can independently set
the same restriction. On 6 GHz, both permissions must therefore be
present for this helper to leave 320 MHz available. [Per-channel
checks](/home/sasha/linux-cve/drivers/net/wireless/intel/iwlwifi/iwl-
nvm-parse.c:1630) · [Global check](/home/sasha/linux-
cve/drivers/net/wireless/intel/iwlwifi/iwl-nvm-parse.c:1687) |
| 2.4 Quality and risk | The functional change is two lines and follows
the adjacent 80 and 160 MHz checks. It can only add a restriction. Older
MCC responses leave `allow_320mhz` false, and this checkout’s cfg80211
already rejects 320 MHz outside 6 GHz. That bounds the effect of
checking the channel bit in every band. [MCC capability
decoder](/home/sasha/linux-cve/drivers/net/wireless/intel/iwlwifi/iwl-
nvm-parse.c:1704) · [cfg80211 width validation](/home/sasha/linux-
cve/net/wireless/chan.c:1555) |

### Phase 3 — Git history

| Step | Record: |
|---|---|
| 3.1 Blame | `e9b63341dc15` introduced MCC v8 decoding and read the
global 320 MHz capability. `592fef3eb6a5` subsequently used that
capability to prohibit 320 MHz. Both first appear in the **v6.5**
release line and are ancestors of this checkout. `857fab1bbe89` later
renamed the global constant from V4 to V5 while retaining bit 16. |
| 3.2 Introducing commit | The posted patch names `Fixes: e9b63341dc15
("wifi: iwlwifi: update response for mcc_update command")`. Inspection
confirms that commit decoded global bit 16 without implementing the
channel-bit check. The later global enforcement left the omission in
place. [Original submission](https://lore.kernel.org/linux-wireless/2026
0930122439.08094e4c344f.Ic0a4bf544fd6ebaf1fc62b40bf463bd289e58cf0@change
id/) |
| 3.3 File history | Relevant changes include `7a7c52645ce6` for NVM
KUnit tests, `ad13072308f8` for MCC puncturing capabilities, and
`7786233bffdd` for additional channels. The test infrastructure and
parser changes are present locally. The candidate was submitted as patch
3/5 and is independently applicable. |
| 3.4 Author | Emmanuel Grumbach is a recurring iwlwifi contributor. His
local history includes `a94f50d95ba3`, a firmware-version-specific VHT
fix. Miri Korenblit, the submitting maintainer and final signatory, is
listed in the checkout’s [MAINTAINERS](/home/sasha/linux-
cve/MAINTAINERS:13558). |
| 3.5 Prerequisites | The checkout has the MCC decoder, regulatory flag,
tested helper, and KUnit suite. The other four patches modify different
files. Applying and compiling this patch alone verified independence
from those siblings. |

### Phase 4 — Mailing list and bug report

| Step | Record: |
|---|---|
| 4.1 Discussion | `b4 dig` matched the patch by patch ID. `-a` found
one posted revision, v1, dated September 30. Thorsten Leemhuis raised
the impact of leaving a user with an unusable device. Miri Korenblit
discussed submission timing. The retrieved replies contain no technical
objection, requested code change, or explicit stable nomination. [Patch
thread](https://lore.kernel.org/linux-wireless/20260930122439.08094e4c34
4f.Ic0a4bf544fd6ebaf1fc62b40bf463bd289e58cf0@changeid/) · [Regression
discussion](https://lore.kernel.org/linux-
wireless/41b46ae9-09be-4930-85d7-778e0003a361@leemhuis.info/) |
| 4.2 Recipients | `b4 dig -w` identified Miri Korenblit, Emmanuel
Grumbach, and `linux-wireless@vger.kernel.org`. Maintainer sign-off is
documented. A separate formal review endorsement was not recorded. |
| 4.3 Reports and testing | Bug 221675 and its duplicate 221898
establish **two reporters**. The first supplied a BE200 firmware dump
identifying `0x200014FC`. The second confirmed stable 160 MHz
connectivity with the fix, including roughly ten 60-second throughput
tests without a firmware crash. The hardware-tested attachment limited
the new check to 6 GHz. The submitted patch extends the check to every
band. [Firmware dump
report](https://bugzilla.kernel.org/show_bug.cgi?id=221675#c2) ·
[Duplicate](https://bugzilla.kernel.org/show_bug.cgi?id=221898) ·
[Tested patch](https://bugzilla.kernel.org/attachment.cgi?id=310720) ·
[Hardware test
result](https://bugzilla.kernel.org/show_bug.cgi?id=221675#c49) |
| 4.4 Series | The siblings address an RSS debugfs divisor, transport
configuration lifetime, an old-firmware LARI command, and VHT NSS
reporting. Their diffs do not supply code used by this fix. [Series
thread](https://lore.kernel.org/linux-wireless/20260930122439.f8a1ea3af2
42.I282fab02ab2f183633df0f070229fb5a2d5c9ec3@changeid/) |
| 4.5 Stable discussion | Stable-archive searches by subject, Bugzilla
number, and assert code returned no matching discussion for this fix. A
control search found a sibling patch on the stable list. I found no
documented stable-specific objection or nomination. |

### Phase 5 — Code semantics and reachability

| Step | Record: |
|---|---|
| 5.1 Functions | The production functions are the channel-flag debug
printer and regulatory bandwidth helper. `test_nvm_flags()` is the
parameterized KUnit test. |
| 5.2 Callers | `iwl_init_channel_map()` and `iwl_parse_nvm_mcc_info()`
call the printer. The MCC parser calls the bandwidth helper for each
valid channel. Both MVM and MLD call the MCC parser from their
regulatory-domain paths. KUnit also calls the helper directly. [MCC
parser](/home/sasha/linux-cve/drivers/net/wireless/intel/iwlwifi/iwl-
nvm-parse.c:1828) · [MLD caller](/home/sasha/linux-
cve/drivers/net/wireless/intel/iwlwifi/mld/mcc.c:122) · [MVM
caller](/home/sasha/linux-
cve/drivers/net/wireless/intel/iwlwifi/mvm/mac80211.c:150) |
| 5.3 Callees and effects | The printer emits debug output. The
bandwidth helper computes flags without allocation, locking, or firmware
I/O. Its caller stores those flags in regulatory rules. cfg80211
translates `NO_320MHZ` into a channel restriction and caps the
regulatory bandwidth at 160 MHz or lower. [Rule
construction](/home/sasha/linux-
cve/drivers/net/wireless/intel/iwlwifi/iwl-nvm-parse.c:1849) ·
[Bandwidth cap](/home/sasha/linux-cve/net/wireless/reg.c:1212) · [Flag
translation](/home/sasha/linux-cve/net/wireless/reg.c:1588) |
| 5.4 Reachability | During association, mac80211 checks whether the
operating channel definition is usable and reduces its width when
required. On the reported MLD path, a channel-context change reaches
`iwl_mld_update_phy_chandef()` and `iwl_mld_phy_fw_action()`, which
encodes the width and sends `PHY_CONTEXT_CMD`. The reporter’s trace
independently identifies this path. [Association
logic](/home/sasha/linux-cve/net/mac80211/mlme.c:1337) · [Driver
callback](/home/sasha/linux-
cve/drivers/net/wireless/intel/iwlwifi/mld/mac80211.c:1041) · [Firmware
command](/home/sasha/linux-
cve/drivers/net/wireless/intel/iwlwifi/mld/phy.c:136) · [Reported
trace](https://bugzilla.kernel.org/show_bug.cgi?id=221675#c0) |
| 5.5 Similar patterns | The same helper already combines channel-
specific and domain-wide restrictions for 80 and 160 MHz. A search for
the old `DC_HIGH` name found only its declaration, documentation, and
debug label in Intel wireless code. |

### Phase 6 — Local-tree applicability

| Step | Record: |
|---|---|
| 6.1 Bug present | `git describe HEAD` returned **v7.3.6**, at
`1a0388846138e`. The Makefile agrees. At this HEAD, channel bit 12 is
still `NVM_CHANNEL_DC_HIGH`, and the 6 GHz bandwidth calculation still
uses only the global 320 MHz permission. [Makefile](/home/sasha/linux-
cve/Makefile:2) · [Channel enum](/home/sasha/linux-
cve/drivers/net/wireless/intel/iwlwifi/iwl-nvm-parse.h:104) |
| 6.2 Backport difficulty | **Clean apply.** `git apply --check --index
--verbose` accepted all three files. One C hunk shifted by one line. I
applied the patch to temporary copies of the HEAD files and compiled
both the parser and KUnit test objects against this checkout. No source
adaptation was needed. |
| 6.3 Equivalent fix | The local history search found no equivalent fix.
The stronger check was behavioral: the unmodified local helper failed
the exact case where the global permission is set and channel bit 12 is
clear. The patched helper passed it. |

### Phase 7 — Subsystem context

| Step | Record: |
|---|---|
| 7.1 Criticality | **IMPORTANT, driver-specific.** The affected
subsystem is Intel iwlwifi regulatory handling. The verified impact is
loss of connectivity on affected wireless hardware. |
| 7.2 Activity | The latest 20 local iwlwifi commits include firmware
compatibility, MCC notification, regulatory, and MLD fixes. The driver
is actively maintained. The specific permission omission has persisted
since the MCC v8 implementation. |

### Phase 8 — Impact and risk

| Step | Record: |
|---|---|
| 8.1 Population | Users of affected Intel wireless hardware with
iwlwifi enabled and a 320 MHz-capable connection. The reports establish
BE200 impact. The saved workspace `.config` disables iwlwifi, so a
kernel built with that particular configuration would not exercise the
path. |
| 8.2 Trigger | A 6 GHz AP offers 320 MHz, the firmware allows that
width globally, and the channel lacks bit 12. Ordinary association or
link activation can then expose the mismatch. Direct nl80211 connect and
associate requests require `CAP_NET_ADMIN` in the relevant namespace.
Population-wide frequency is unknown. [nl80211
permissions](/home/sasha/linux-cve/net/wireless/nl80211.c:20069) ·
[Capability check](/home/sasha/linux-cve/net/netlink/genetlink.c:1186) |
| 8.3 Severity | **HIGH.** The documented failure is a firmware crash
followed by failed commands and an unusable Wi-Fi interface. That
device-level failure is sufficient for the recommendation. [Bug
report](https://bugzilla.kernel.org/show_bug.cgi?id=221675#c0) |
| 8.4 Trade-off | **High benefit, low regression risk.** The patch
prevents the reported outage while preserving 320 MHz where both
permissions allow it. The observable cost on a restricted channel is a
lower negotiated width. A reporter verified that this restored reliable
connectivity. [Hardware
confirmation](https://bugzilla.kernel.org/show_bug.cgi?id=221675#c30) |

### Phase 9 — Synthesis and stable criteria

**9.1 Record:** The local defect, firmware dump, duplicate report,
hardware-tested correction, clean application, and before/after parser
results support backporting. The main limitation is that the hardware-
tested attachment used a 6 GHz guard. The submitted all-band form
compiled and passed the local parser tests. I did not boot it on BE200
hardware or run the suite inside a KUnit kernel.

**9.2 Record:**

| Stable criterion | Result | Evidence |
|---|---|---|
| Obviously correct and tested | PASS | Independent permissions are
enforced together. The restricted case failed before the change and
passed after it. Hardware testing confirms the 6 GHz behavior. |
| Fixes a real user bug | PASS | Two BE200 reports, a firmware dump, and
documented recovery after applying the fix. |
| Important issue | PASS | Firmware assertion and loss of wireless
connectivity. |
| Small and contained | PASS | Two functional lines in one driver
helper. The full patch is +28/−9 including tests. |
| No new feature or API | PASS | Uses an existing firmware bit and an
existing nl80211 regulatory restriction. |
| Applies to this tree | PASS | Indexed apply check and isolated
compilation succeeded on v7.3.6. |

**9.3 Record:** No exception is needed. This is a driver correctness fix
for an existing firmware interface.

**9.4 Record:** The technical evidence supports taking the complete
patch, including its regression tests, for this checkout.

### Verification

| Phase | Actions and results |
|---|---|
| 1 | A path-limited subject search located
`01d682fdd6e3e2427841498d601bacf0f486f7c7`. `git show` verified the
author, committer, body, and trailers. |
| 2 | `git show --numstat` and the unified diff verified every changed
file, line count, function, enum value, and test vector. Reading both
permission checks established their combined effect. |
| 3 | Targeted `git blame`, `git show`, path-limited file and author
histories, and `MAINTAINERS` verified provenance and roles. Ancestry
checks placed both historical commits after v6.4, in v6.5-rc1, and in
local HEAD. The candidate is also an ancestor of the locally recorded
mainline `origin/master`. |
| 4 | Ran `b4 dig -c` and its `-a`, `-w`, and `-m` variants. Read the
nine-message mailbox, all five patch subjects and paths, and the
discussion replies. Direct web reads failed, but the mailbox and
Bugzilla HTML, REST comments, duplicate record, and test attachment were
retrieved through alternate access. Configured archive searches returned
no candidate-specific stable match and did return the sibling control. |
| 5 | Semcode was unavailable. `rg`, `git grep`, and source reads traced
the parser callers, rule construction, cfg80211 validation, mac80211
width downgrade, MLD callback, and firmware command. The bug report
supplied the corresponding hardware trace. |
| 6 | `git describe`, `git rev-parse`, the Makefile, and direct source
inspection identified the tree and defect. The indexed apply check
passed. Both patched kernel objects compiled in isolation. A host
harness using the local helper and candidate’s test vectors passed **4/5
before and 5/5 after**. Across **24 combinations** of MCC response
versions 5–10 and both permission bits, mismatches fell from **3 to 0**.
The three checkout files remained untouched. |
| 7 | Read the iwlwifi Kconfig, maintainer entry, saved configuration,
and latest 20 local driver changes to verify scope and activity. |
| 8 | Cross-checked Bugzilla’s assert, interface failure, and post-fix
throughput tests against the local command and association paths. Read
nl80211 and generic netlink permission checks. Overall incidence and an
on-hardware run of this exact patched checkout remain unverified. |
| 9 | Compared these findings with the checkout’s [stable kernel
rules](/home/sasha/linux-cve/Documentation/process/stable-kernel-
rules.rst:8). The recommendation rests on the verified driver failure
and correction. |

**YES**

 .../wireless/intel/iwlwifi/iwl-nvm-parse.c    |  6 ++---
 .../wireless/intel/iwlwifi/iwl-nvm-parse.h    |  7 ++++--
 .../wireless/intel/iwlwifi/tests/nvm_parse.c  | 24 +++++++++++++++----
 3 files changed, 28 insertions(+), 9 deletions(-)

diff --git a/drivers/net/wireless/intel/iwlwifi/iwl-nvm-parse.c b/drivers/net/wireless/intel/iwlwifi/iwl-nvm-parse.c
index 863d5e358152d..f4df00514fb15 100644
--- a/drivers/net/wireless/intel/iwlwifi/iwl-nvm-parse.c
+++ b/drivers/net/wireless/intel/iwlwifi/iwl-nvm-parse.c
@@ -106,8 +106,6 @@ static const u16 iwl_unii9_nvm_channels[] = {
 #define IWL_NVM_NUM_CHANNELS_EXT	51
 #define IWL_NVM_NUM_CHANNELS_UHB	110
 #define IWL_NVM_NUM_CHANNELS_UNII9	ARRAY_SIZE(iwl_unii9_nvm_channels)
-#define NUM_2GHZ_CHANNELS		14
-#define NUM_5GHZ_CHANNELS		37
 #define FIRST_2GHZ_HT_MINUS		5
 #define LAST_2GHZ_HT_PLUS		9
 #define N_HW_ADDR_MASK			0xF
@@ -280,7 +278,7 @@ static inline void iwl_nvm_print_channel_flags(struct device *dev, u32 level,
 		      CHECK_AND_PRINT_I(40MHZ),
 		      CHECK_AND_PRINT_I(80MHZ),
 		      CHECK_AND_PRINT_I(160MHZ),
-		      CHECK_AND_PRINT_I(DC_HIGH),
+		      CHECK_AND_PRINT_I(320MHZ),
 		      CHECK_AND_PRINT_I(VLP),
 		      CHECK_AND_PRINT_I(AFC));
 #undef CHECK_AND_PRINT_I
@@ -1631,6 +1629,8 @@ u32 iwl_nvm_get_regdom_bw_flags(const u16 *nvm_chan,
 		flags |= NL80211_RRF_NO_80MHZ;
 	if (!(nvm_flags & NVM_CHANNEL_160MHZ))
 		flags |= NL80211_RRF_NO_160MHZ;
+	if (!(nvm_flags & NVM_CHANNEL_320MHZ))
+		flags |= NL80211_RRF_NO_320MHZ;
 
 	if (!(nvm_flags & NVM_CHANNEL_ACTIVE))
 		flags |= NL80211_RRF_NO_IR;
diff --git a/drivers/net/wireless/intel/iwlwifi/iwl-nvm-parse.h b/drivers/net/wireless/intel/iwlwifi/iwl-nvm-parse.h
index 9ebb72d3726a5..7b11682f5d45c 100644
--- a/drivers/net/wireless/intel/iwlwifi/iwl-nvm-parse.h
+++ b/drivers/net/wireless/intel/iwlwifi/iwl-nvm-parse.h
@@ -10,6 +10,9 @@
 #include "iwl-nvm-utils.h"
 #include "mei/iwl-mei.h"
 
+#define NUM_2GHZ_CHANNELS		14
+#define NUM_5GHZ_CHANNELS		37
+
 /**
  * enum iwl_nvm_sbands_flags - modification flags for the channel profiles
  *
@@ -82,7 +85,7 @@ struct iwl_reg_capa {
  * @NVM_CHANNEL_40MHZ: 40 MHz channel okay
  * @NVM_CHANNEL_80MHZ: 80 MHz channel okay
  * @NVM_CHANNEL_160MHZ: 160 MHz channel okay
- * @NVM_CHANNEL_DC_HIGH: DC HIGH required/allowed (?)
+ * @NVM_CHANNEL_320MHZ: 320 MHz channel okay
  * @NVM_CHANNEL_VLP: client support connection to UHB VLP AP
  * @NVM_CHANNEL_AFC: client support connection to UHB AFC AP
  * @NVM_CHANNEL_VLP_AP_NOT_ALLOWED: UHB VLP AP not allowed,
@@ -101,7 +104,7 @@ enum iwl_nvm_channel_flags {
 	NVM_CHANNEL_40MHZ			= BIT(9),
 	NVM_CHANNEL_80MHZ			= BIT(10),
 	NVM_CHANNEL_160MHZ			= BIT(11),
-	NVM_CHANNEL_DC_HIGH			= BIT(12),
+	NVM_CHANNEL_320MHZ			= BIT(12),
 	NVM_CHANNEL_VLP				= BIT(13),
 	NVM_CHANNEL_AFC				= BIT(14),
 	NVM_CHANNEL_VLP_AP_NOT_ALLOWED		= BIT(15),
diff --git a/drivers/net/wireless/intel/iwlwifi/tests/nvm_parse.c b/drivers/net/wireless/intel/iwlwifi/tests/nvm_parse.c
index 853911900bfd2..5a50807e31817 100644
--- a/drivers/net/wireless/intel/iwlwifi/tests/nvm_parse.c
+++ b/drivers/net/wireless/intel/iwlwifi/tests/nvm_parse.c
@@ -2,7 +2,7 @@
 /*
  * KUnit tests for NVM parse
  *
- * Copyright (C) 2025 Intel Corporation
+ * Copyright (C) 2025-2026 Intel Corporation
  */
 #include <kunit/static_stub.h>
 #include <kunit/test.h>
@@ -12,7 +12,9 @@ MODULE_IMPORT_NS("EXPORTED_FOR_KUNIT_TESTING");
 
 static const struct nvm_flag_case {
 	const char *desc;
+	int ch_idx;
 	u16 nvm_flags;
+	struct iwl_reg_capa reg_capa;
 	u32 reg_rule_flags;
 	u32 set_reg_rule_flags;
 	u32 clear_reg_rule_flags;
@@ -36,6 +38,20 @@ static const struct nvm_flag_case {
 		.clear_reg_rule_flags = NL80211_RRF_ALLOW_6GHZ_VLP_AP |
 					NL80211_RRF_NO_6GHZ_VLP_CLIENT,
 	},
+	{
+		.desc = "Allow 320 MHz on a 6 GHz channel that reports it",
+		.ch_idx = NUM_2GHZ_CHANNELS + NUM_5GHZ_CHANNELS,
+		.nvm_flags = NVM_CHANNEL_320MHZ,
+		.reg_capa = { .allow_320mhz = true, },
+		.clear_reg_rule_flags = NL80211_RRF_NO_320MHZ,
+	},
+	{
+		.desc = "Restrict 320 MHz on a 6 GHz channel without the bit",
+		.ch_idx = NUM_2GHZ_CHANNELS + NUM_5GHZ_CHANNELS,
+		.nvm_flags = 0,
+		.reg_capa = { .allow_320mhz = true, },
+		.set_reg_rule_flags = NL80211_RRF_NO_320MHZ,
+	},
 };
 
 KUNIT_ARRAY_PARAM_DESC(nvm_flag, nvm_flag_cases, desc)
@@ -43,11 +59,11 @@ KUNIT_ARRAY_PARAM_DESC(nvm_flag, nvm_flag_cases, desc)
 static void test_nvm_flags(struct kunit *test)
 {
 	const struct nvm_flag_case *params = test->param_value;
-	struct iwl_reg_capa reg_capa = {};
 	u32 flags = 0;
 
-	flags = iwl_nvm_get_regdom_bw_flags(NULL, 0, params->nvm_flags,
-					    reg_capa);
+	flags = iwl_nvm_get_regdom_bw_flags(NULL, params->ch_idx,
+					    params->nvm_flags,
+					    params->reg_capa);
 
 	if ((params->set_reg_rule_flags & flags) != params->set_reg_rule_flags)
 		KUNIT_FAIL(test, "Expected set bits:0x%08x flags:0x%08x\n",
-- 
2.53.0

