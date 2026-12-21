Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874709;
	b=qjTfTlepxkuZK+cjOXTKCiE3xz10hqI3G6YwUA/HD9XDFAaavHzW+tvn2GtH70alyr4z
	 cc4oi1Br7U3CecV8Nh0xghaNWhU6qx4IOvYaGIlGx7sbGsCHW+jAiVPdtN0MF1x93t79t
	 b3Z7unBJ0ksDn/J3smNTrIXEKGWgEKOXtvdnmDG5dImXk4X7LCRX8O/q8+sOn/gNvLgui
	 2Y7mT3D/wZzfQT9Yb6IEQZdUaTO/qMWHzF4HPgcDfONL+SVKvlmPkzdUJeCX1jy0DeDRh
	 dkXvws28bcUU/tjHgSZDZd4L0nj1OvalHkOAU05GSpIkiOWELjBSe8ytbW9KdjThJ6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874709;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:X-stable:
	 X-Patchwork-Hint:X-stable-base:Content-Transfer-Encoding;
	bh=hwTUsJ2TfOD25AOKcFwhfDsJNq2837w3aSAkULNk3HQ=;
	b=qcPd+OeJO41nwWp9DGR6TZf5XAKtUiOdNkydhlX1WonAUL0EWgd9lO1Qozu2TsLYv75z
	 d6iTuZYbvEhH6NP3uvTG194mlwDg6tggxIXwi0yQqMjlK9qM94U3Bc+ehKqNU5zqzu1Ui
	 /LfiS7/GZCsXSXZ18VWm9yayXQX97Fek18OcRHhSa08/m2HTZsbXL1cEJjo0kxXaBdQ1J
	 BpRdNmAue+eUtMdlmTXur1WDyUTNZ1tK+adHayylY4yEeLDbWJAZdGcLg8HtFKwHS74bo
	 scJ1ldGOVm8pmW7iHDLwz5S46WCCvkeTh20PUDXqLDtXguz5JWJLp9FkWU13hOEzEKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VO3fNuCd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5BD260B6233;
	Mon, 21 Dec 2026 17:38:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VO3fNuCd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C74841F000D9;
	Mon, 21 Dec 2026 17:38:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874708;
	bh=hwTUsJ2TfOD25AOKcFwhfDsJNq2837w3aSAkULNk3HQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=VO3fNuCd3HvFKIU/fMG5zWvNVP2v4ytMarlLs4ksP5YoCkW6G3lNXVvS16zedVCDc
	 k3rtCU6KuZool2we3GkTbqyBlZ6W2epEVPo53nSsRVDeP3uJyUflVAhgfqpVJkXJYk
	 oE5Pox9Dxp+PLv3Ic2ROis3w8ZD6pF8perVut7kU4y9QiEaaEGnES5s4YbHNA0XOww
	 QRl28RgwD65YF+aFzvRrK/Pdekr4d4uk7ZconuBpHzDnK7kx0QfnhQ2EegTCZE+fRG
	 U3ZiEKBrA4+2G/SKa6BMofUyHLbORJ98o7VjKeLaLa1MYbS/Rhep7UGRxwRB2H+Swx
	 iNpod2svvpHAA==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Marco Scardovi <scardracs@disroot.org>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	Sasha Levin <sashal@kernel.org>,
	hdegoede@redhat.com,
	markgross@kernel.org,
	platform-driver-x86@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3] platform/x86: asus-armoury: Add power limits quirk for GA401IHR
Date: Mon, 21 Dec 2026 12:02:12 -0500
Message-ID: <20261221171316.1184659-817-sashal@kernel.org>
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

From: Marco Scardovi <scardracs@disroot.org>

[ Upstream commit f03ec815842c4593f0d743ae21b11bb399137668 ]

Add power limits quirk entry for ASUS ROG GA401IHR laptop.
The limits are extracted from the device's ThrottleGear XML
configuration file.

Signed-off-by: Marco Scardovi <scardracs@disroot.org>
Link: https://patch.msgid.link/20260811065703.6626-1-scardracs@disroot.org
Reviewed-by: Ilpo Järvinen <ilpo.jarvinen@linux.intel.com>
Signed-off-by: Ilpo Järvinen <ilpo.jarvinen@linux.intel.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Backport `f03ec815842c` to the checked-out v7.3.6 tree.** On the ASUS
GA401IHR, the local `asus-armoury` driver can expose the two CPU power
controls but returns `-ENODEV` when users try to read or write their
values. The patch supplies the missing AC limits. A GA401IHR owner’s
screenshots independently confirm 15–80 W for both controls. The patch
applies cleanly, the driver compiles, and a test using the kernel’s DMI
matcher preserved the first match for all 80 existing table entries.
[Owner’s hardware evidence](https://github.com/OpenGamingCollective/asus
ctl/issues/124#issuecomment-4827505877)

### Phase 1 — Commit message

| Step | Record: |
|---|---|
| 1.1 Subject | Subsystem `platform/x86: asus-armoury`. Action `Add`.
The stated intent is to supply model-specific power limits for the
GA401IHR. |
| 1.2 Trailers | `Signed-off-by` Marco Scardovi
`<scardracs@disroot.org>`; `Reviewed-by` and `Signed-off-by` Ilpo
Järvinen `<ilpo.jarvinen@linux.intel.com>`. The only other trailer is
`Link`. There is no `Fixes`, `Reported-by`, `Tested-by`, `Acked-by`, or
stable `Cc` trailer. [Submitted patch](https://patch.msgid.link/20260811
065703.6626-1-scardracs@disroot.org) |
| 1.3 Body | The author attributes the limits to this device’s
ThrottleGear XML. The message gives no affected version, Linux error,
crash trace, or reproduction steps. The `-ENODEV` consequence comes from
the local driver code. |
| 1.4 Hidden fix | The subject accurately describes a hardware quirk.
Its functional significance is that this driver requires a matching
board profile to service power-value reads and writes. |

### Phase 2 — Diff

| Step | Record: |
|---|---|
| 2.1 Inventory | One hunk in `drivers/platform/x86/asus-armoury.h`,
**14 additions, 0 deletions**. It adds one initializer to
`power_limits[]`. No function changes. |
| 2.2 Before and after | Previously, `GA401IHR` matched no entry. The
new entry sets AC `ppt_pl1_spl` and `ppt_pl2_sppt` to 15–80 W and sets
`requires_fan_curve = true`. It supplies no DC profile. Initialization
caches 80 as the initial value for both controls. Programming the
firmware requires a subsequent write. |
| 2.3 Mechanism | Missing hardware-specific data. With no match,
`init_rog_tunables()` warns and returns success without installing
tunables. A firmware-advertised attribute group can still be created,
but its value handlers return `-ENODEV`. [Initialization](
/home/sasha/linux-cve/drivers/platform/x86/asus-armoury.c:1031) · [Group
creation](/home/sasha/linux-cve/drivers/platform/x86/asus-armoury.c:968)
· [Value handlers](/home/sasha/linux-cve/drivers/platform/x86/asus-
armoury.h:254) |
| 2.4 Quality and risk | The entry uses existing range checks and the
existing fan-curve guard. `DMI_MATCH` uses a substring comparison. The
compiled lookup test confirmed the intended board matches and all 80
existing table entries keep their previous first match. On the newly
matched board, other power groups with an unspecified maximum are
filtered out. |

### Phase 3 — Git history

| Step | Record: |
|---|---|
| 3.1 Blame | `39ae6c50e599a` introduced the tuning table, the no-match
path, and the neighboring `GA401Q` entry. Ancestry places the original
table in v6.19-rc1 and outside v6.18, making v6.19 its first final
release. This dates the missing coverage. There is no GA401IHR line to
blame. |
| 3.2 `Fixes` target | Inapplicable. The candidate names no introducing
commit. |
| 3.3 File history | Local history includes comparable entries for
`FA608WV` (`9e917ab411eab`), `FA401KM` (`c036e9e5643d2`), and `GA402NJ`
(`0b38a42bf59fc`). The GA401IHR submission is standalone. |
| 3.4 Author | Marco Scardovi contributed the FA608WV and FA401KM quirks
and a G614PR limits update. `MAINTAINERS` lists reviewer Ilpo Järvinen
as an x86 platform maintainer. [Maintainer entry](/home/sasha/linux-
cve/MAINTAINERS:29629) |
| 3.5 Prerequisites | Both the original table and `7bc99dff4d975`, which
enforces the active-fan-curve requirement on PPT writes, are ancestors
of local `HEAD`. No prerequisite backport is needed. |

### Phase 4 — Mailing list and hardware evidence

| Step | Record: |
|---|---|
| 4.1 Discussion | `b4 dig` found one v1 submission dated August 11,
2026. The retrieved thread contains the patch and Ilpo’s reply
identifying it as `[1/1]`. Neither message raises an objection, requests
a change, reports a hardware test, or nominates it for stable. [Original
submission](https://lists.openwall.net/linux-kernel/2026/08/11/581) ·
[Maintainer reply](https://lists.openwall.net/linux-
kernel/2026/09/15/3224) |
| 4.2 Recipients | `b4 dig -w` identified Ilpo Järvinen, Hans de Goede,
Corentin Chary, Denis Benato, Luke Jones, Marco Scardovi, `platform-
driver-x86`, and `linux-kernel`. Ilpo is the recorded reviewer. |
| 4.3 Hardware report | One GA401IHR owner posted AC screenshots showing
**both** SPL and SPPT at 15 W at the bottom of their sliders and 80 W at
the top. The owner also supplied a model-labelled XML file. Its payload
is encrypted. The screenshots independently verify the endpoints. I
found no owner report of running the patched Linux driver. [Screenshots]
(https://github.com/OpenGamingCollective/asusctl/issues/124#issuecomment
-4827505877) · [Owner’s XML](https://github.com/OpenGamingCollective/asu
sctl/issues/124#issuecomment-5237149764) · [Author’s extracted values](h
ttps://github.com/OpenGamingCollective/asusctl/issues/124#issuecomment-
5237890886) |
| 4.4 Series | `b4 dig -a` listed only v1. The single-patch thread and
the clean local build support treating the entry independently. |
| 4.5 Stable discussion | The stable-list mirror returned no results for
`GA401IHR`. Direct lore searches were inaccessible, so a broader absence
of stable discussion is unverified. [Stable archive
search](https://lore-kernel.gnuweeb.org/stable/?q=GA401IHR) |

### Phase 5 — Code semantics

| Step | Record: |
|---|---|
| 5.1 Changed functions | None. The changed object is the static DMI
table. |
| 5.2 Callers | At module initialization, `asus_fw_init()` calls
`init_rog_tunables()` and then `asus_fw_attr_add()`. The former selects
the profile. The latter checks WMI presence before creating attribute
groups. [Initialization sequence](/home/sasha/linux-
cve/drivers/platform/x86/asus-armoury.c:1145) |
| 5.3 Callees | `dmi_first_match()` selects the first matching entry.
`get_current_tunables()` selects AC or DC. `armoury_attr_uint_store()`
rejects out-of-range values with `-EINVAL`. For these PPT controls,
`armoury_set_devstate()` returns `-EBUSY` without an active custom fan
curve, before calling `asus_wmi_set_devstate()`. [AC/DC
selection](/home/sasha/linux-cve/drivers/platform/x86/asus-
armoury.c:777) · [Range check](/home/sasha/linux-
cve/drivers/platform/x86/asus-armoury.c:296) · [Fan-curve
guard](/home/sasha/linux-cve/drivers/platform/x86/asus-armoury.c:222) |
| 5.4 Reachability | Userspace reaches the handlers through the two
firmware attributes’ `current_value` files when firmware advertises the
corresponding WMI methods. Mode `0644` permits an ordinary user to
observe the read failure. Writes require owner permission under default
sysfs ownership. Battery operation still selects a null DC profile.
[Attribute permissions](/home/sasha/linux-cve/drivers/platform/x86/asus-
armoury.h:72) · [PPT attribute definitions](/home/sasha/linux-
cve/drivers/platform/x86/asus-armoury.c:801) |
| 5.5 Similar patterns | The neighboring `GA401Q` profile supplies the
same two AC ranges and no DC data. It has a different board match and
does not set the fan-curve flag. [Neighboring entry](/home/sasha/linux-
cve/drivers/platform/x86/asus-armoury.h:1061) |

### Phase 6 — Local applicability

| Step | Record: |
|---|---|
| 6.1 Local tree | `git describe HEAD` returned **v7.3.6**, commit
`1a0388846138`. The Makefile independently reports 7.3.6. The checked-
out driver has the table and all required fields. Its matcher found no
profile for `GA401IHR`. [Kernel version](/home/sasha/linux-
cve/Makefile:2) |
| 6.2 Backport difficulty | **Clean apply.** The local header and the
candidate parent’s header share blob `0e301d663d0c2`. `git apply
--check` passed. A temporary copy of the local driver compiled with the
patched header into an x86-64 object. |
| 6.3 Equivalent fix | File-scoped subject and content-history searches
found no earlier GA401IHR entry in this checkout. Running the original
table through the matcher also ruled out coverage by a shorter board-
name match. |

### Phase 7 — Subsystem context

| Step | Record: |
|---|---|
| 7.1 Scope | **PERIPHERAL** under the requested classification. This is
an x86 ASUS laptop firmware driver. `CONFIG_ASUS_ARMOURY` depends on
`ASUS_WMI`. [Kconfig](/home/sasha/linux-
cve/drivers/platform/x86/Kconfig:256) |
| 7.2 Activity | Active. The latest 20 local x86-platform commits
include ASUS fan-curve validation and an Armoury dGPU fix. The header
history separately shows repeated additions of model-specific limits. |

### Phase 8 — Impact and risk

| Step | Record: |
|---|---|
| 8.1 Population | GA401IHR users running `asus-armoury` whose firmware
advertises the corresponding PPT methods. |
| 8.2 Trigger | Reading or writing a power value through this driver
encounters the missing profile. The failure is deterministic under those
conditions. An ordinary user can trigger it by reading. The proposed
limits apply on AC. |
| 8.3 Severity | **MEDIUM functional impact** for affected users. Both
CPU power controls are unusable through this interface. The evidence
establishes no crash, corruption, or security consequence. |
| 8.4 Trade-off | **High benefit for the affected model, low regression
risk.** The patch makes two existing controls usable with owner-
corroborated bounds. The remaining uncertainty is actual firmware
behavior during a Linux write with a custom fan curve active. |

### Phase 9 — Decision

| Step | Record: |
|---|---|
| 9.1 Evidence | **For:** verified missing match, user-visible error
path, owner-confirmed endpoints, maintainer review, existing
prerequisites, clean application, successful compilation and DMI tests.
**Limitations:** one model, AC only, and no verified on-device Linux
write. |
| 9.2 Stable criteria | **1. PASS** — the data matches the owner’s
screenshots, and the build and lookup tests passed. **2. PASS** — the
missing profile makes existing value handlers return `-ENODEV`. **3.
PASS** — loss of both controls qualifies under the documented hardware-
quirk criterion. **4. PASS** — one file, +14/−0. **5. PASS** — existing
attributes and WMI methods are reused. **6. PASS** — clean application
and compilation on the local source. [Local stable
rules](/home/sasha/linux-cve/Documentation/process/stable-kernel-
rules.rst:9) |
| 9.3 Exception | Model-specific hardware quirk in an existing driver. |
| 9.4 Decision | Include this commit in the local v7.3.6 tree. |

### Verification

| Phase | Actions and results |
|---|---|
| 1 | Located the upstream commit by a path-limited subject search. Read
the complete Git message and compared its trailers with the submission.
Verified upstream ancestry against `origin/master`. |
| 2 | Inspected `git show --numstat` and the complete hunk. Confirmed
one initializer, four numeric assignments, the fan-curve flag, and
omitted DC data. |
| 3 | Blamed the insertion site and the no-match path. Read the
introducing and fan-guard commits. Checked release and local ancestry
with `git merge-base --is-ancestor`. Inspected the 20-entry file
history, author history, function-related history and `MAINTAINERS`. |
| 4 | Ran `b4 dig` with `-c`, `-a`, `-w`, and `-m`. Exact patch-ID
lookup returned a server error, but the author/subject fallback
recovered the thread, and the maintainer reply names the exact SHA. Read
both messages, the owner’s comments, the XML header and both CPU
screenshots. Direct lore queries returned access errors. The stable
mirror explicitly reported no results. |
| 5 | Semcode was unavailable. Traced the local DMI, initialization,
attribute creation, AC/DC selection, read/write, range-check and fan-
curve code directly. Checked the sysfs modes and the neighboring
profile. |
| 6 | Verified `HEAD` by tag and Makefile, compared header blob IDs,
searched scoped history for an equivalent fix, ran `git apply --check`,
and compiled the patched driver object in an isolated directory. The
initial sandbox launcher exhausted `/tmp` inodes. The checkout checks
and build succeeded on retry. |
| 7 | Inspected Kconfig, Kbuild and the latest 20 path-limited
x86-platform commits. |
| 8 | Compiled and ran the kernel’s DMI matching functions against both
tables with supplied board names. Verified the new match, every power-
limit field, the null DC pointer, the fan flag, and preservation of all
80 prior first matches. Physical WMI writes and fan response on a
GA401IHR remain unverified. |
| 9 | Compared the verified scope, user impact and test results with the
checked-out stable rules, which explicitly include hardware quirks. |

**YES**

 drivers/platform/x86/asus-armoury.h | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/drivers/platform/x86/asus-armoury.h b/drivers/platform/x86/asus-armoury.h
index 0e301d663d0c2..6dfe5ddfe4ac4 100644
--- a/drivers/platform/x86/asus-armoury.h
+++ b/drivers/platform/x86/asus-armoury.h
@@ -1056,6 +1056,20 @@ static const struct dmi_system_id power_limits[] = {
 			.requires_fan_curve = true,
 		},
 	},
+	{
+		.matches = {
+			DMI_MATCH(DMI_BOARD_NAME, "GA401IHR"),
+		},
+		.driver_data = &(struct power_data) {
+			.ac_data = &(struct power_limits) {
+				.ppt_pl1_spl_max = 80,
+				.ppt_pl1_spl_min = 15,
+				.ppt_pl2_sppt_max = 80,
+				.ppt_pl2_sppt_min = 15,
+			},
+			.requires_fan_curve = true,
+		},
+	},
 	{
 		.matches = {
 			DMI_MATCH(DMI_BOARD_NAME, "GA401Q"),
-- 
2.53.0

