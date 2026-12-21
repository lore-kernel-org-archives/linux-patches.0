Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874913;
	b=buHRRjpCaiuh4fxSUybmizxuUcfEGTyWFlhnsE/B6UqNrcf9a/XIGC/J4w54roVMcXy8
	 pOd3n2HRdhWVS0rynwrM6YbeZkiqS7ShKkVYm7esrED0o4c5CWtlFk4XT2zPHWxp1/nqa
	 12ExjAdfOMQc4BNVM3220EKPIvu03zGxaI7xr23XPi6Q484EiA5DkckESVouJZMx+9e2O
	 jGMcjnlnTRYz2ybzWu9SJnCxJajcJmA/DQuKi8Km8rJdRkyR435nusLL6xGbpWtQv8/Fi
	 LDkbLg4MZk8Qbf31vej/1d5XIg+7LTaqve/DT62U874aNu4eoVc/oM7/P8BmTbkTvNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874913;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=9eNJAXLVH2tnlRjwbjvtfs09q/3e8BcM+0Vp+mrQf2Y=;
	b=KTN7ckAbkrdeECORro4h4ieoquAxyL9v/r95SYkF8KhRHCEgRa2A9bFgQe97zIwJwEBW
	 /CFlVr/JC3PDIi5p1udX50zwflVtZpqNhqH9ZZmGqNVnf9aT3SFGttneExmgSz2yVE2ib
	 0w9DaIITPJWqTa0PwrpuohwaZHH4j0p1VhH0I/mW5oOMRlWa+Ek+faBOLG47NS0fBK6Wj
	 m5P46gQ3TuXBpW9Lqzr4wGRUSBN5pdtrQH9Cq2vv5q0g86XFOktWWjDQi7pLTK+W+4abw
	 /2O9Whuuo3KQuDIoc0R8sbRhQGieCwxGpX2BiVJZiGVAtvi5rqQwM5q8QflJfJZOZiQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dUpE8duK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E9DD6085573;
	Mon, 21 Dec 2026 17:41:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dUpE8duK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 66DA91F000DC;
	Mon, 21 Dec 2026 17:41:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874913;
	bh=9eNJAXLVH2tnlRjwbjvtfs09q/3e8BcM+0Vp+mrQf2Y=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=dUpE8duK8xJpiHkzNSUGntZbbsQaOF5cKHnD8Ilay0aqeamPvVq47GVX5zQI3Ap7D
	 d0eac/ReQKe10f0Dqt64RiRUfKSxDlOCt7+QSPCgo2/lYHIgV2DnjOKah5GT5UOR9K
	 yQMpwGq9uxQVEjtrAzylKqc4qnFWIJD5FU8GUuocpnLHI4+OhLESBR0MXusTc5Ti5j
	 wOti6ZK7JgREKmGrliNrjO0LPADJ8esiNm7YP0xTaNu3dRfeyMfDpalJBdFhD+2YlA
	 rdBjmcPwtBWGb8pUHSBaKCyF0VDLEVIsFYtIne8EG9w66ClW/jWquAYWMRJKLFJpnO
	 5jzX6ppHsKWvg==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Yang Siyuan <hsyysy@163.com>,
	Philipp Zabel <p.zabel@pengutronix.de>,
	Sasha Levin <sashal@kernel.org>,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3] reset: core: honour optional resets when the GPIO fallback returns -ENOENT
Date: Mon, 21 Dec 2026 12:04:09 -0500
Message-ID: <20261221171316.1184659-934-sashal@kernel.org>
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

From: Yang Siyuan <hsyysy@163.com>

[ Upstream commit 586a87701101ba11477c8b5cdc1528413318ab77 ]

__fwnode_reset_control_get() honours RESET_CONTROL_FLAGS_BIT_OPTIONAL by
returning NULL when the requested reset is not described in the device
tree.  The reset-gpio fallback breaks this: when
__reset_add_reset_gpio_device() fails with -ENOENT, the error is returned
even for an optional reset.

This is reachable on Allwinner SoCs, whose pinctrl uses three-cell GPIO
specifiers.  The reset-gpio fallback only supports two cells, so it
returns -ENOENT and a consumer asking for an optional reset fails to
probe instead of falling back to its own GPIO handling.  mmc-pwrseq-simple
on the Anbernic RG35XX family hits this: its wifi_pwrseq node has
reset-gpios but no resets, so the SDIO WiFi adapter never probes.

Return NULL only for -ENOENT when the reset was requested as optional.
A reset that is described but cannot be used is still an error, so
-EPROBE_DEFER and all other failures are propagated.

Signed-off-by: Yang Siyuan <hsyysy@163.com>
Reviewed-by: Philipp Zabel <p.zabel@pengutronix.de>
Signed-off-by: Philipp Zabel <p.zabel@pengutronix.de>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Backport `586a87701101` to the checked-out v7.3.6 tree.** On the
Anbernic RG35XX Plus, v7.3.6 returns `-ENOENT` for an optional reset and
stops the MMC power-sequence driver before it can request the GPIO that
controls Wi-Fi. The two-line fix applies cleanly. A focused before-and-
after test confirmed that the driver reaches its GPIO fallback with the
patch and that genuine errors still propagate. [Reset
lookup](/home/sasha/linux-cve/drivers/reset/core.c:1181) · [MMC
probe](/home/sasha/linux-cve/drivers/mmc/core/pwrseq_simple.c:137) ·
[Board device tree](/home/sasha/linux-
cve/arch/arm64/boot/dts/allwinner/sun50i-h700-anbernic-rg35xx-
plus.dts:12)

### Phase 1 — Commit message

| Step | Record: finding |
|---|---|
| 1.1 Subject | Subsystem `reset: core`. Action verb `honour`. The
stated intent is to preserve optional-reset semantics when the GPIO
fallback returns `-ENOENT`. |
| 1.2 Tags | `Signed-off-by: Yang Siyuan <hsyysy@163.com>`; `Reviewed-
by: Philipp Zabel <p.zabel@pengutronix.de>`; `Signed-off-by: Philipp
Zabel <p.zabel@pengutronix.de>`. These are the complete committed
trailers. There is no `Tested-by` or independent reporter trailer. |
| 1.3 Body | The author reports that the Anbernic SDIO Wi-Fi adapter
never probes. The fallback accepts two GPIO argument cells, while the
board supplies three. The consumer receives an error pointer and exits.
The message gives no affected kernel version or crash trace. |
| 1.4 Hidden fix | The body explicitly identifies a functional
regression, the affected device, and the erroneous return value. |

### Phase 2 — Diff

| Step | Record: finding |
|---|---|
| 2.1 Inventory | One file, `drivers/reset/core.c`, one hunk in
`__fwnode_reset_control_get()`, two insertions, zero deletions. |
| 2.2 Behavior | Previously every error from
`__reset_add_reset_gpio_device()` became `ERR_PTR(ret)`. The new
condition returns `NULL` for `optional && ret == -ENOENT`. The existing
`fwnode_handle_put()` runs before either return. |
| 2.3 Mechanism | This is an error-handling bug. The helper deliberately
returns `-ENOENT` when `args->nargs != 2`. For an optional reset, the
caller needs the documented `NULL` result to choose its alternative. |
| 2.4 Quality | The predicate is narrow. Required requests still receive
`-ENOENT`. Optional requests still receive `-EPROBE_DEFER`, `-EINVAL`,
and `-ENOMEM` from the helper. The successful lookup path, locking, and
reference handling are preserved. |

[Two-cell check](/home/sasha/linux-cve/drivers/reset/core.c:1021) ·
[Optional-reset contract](/home/sasha/linux-cve/Documentation/driver-
api/reset.rst:135)

### Phase 3 — Git history

| Step | Record: finding |
|---|---|
| 3.1 Blame | `c721f189e89c` introduced both the two-cell restriction
and unconditional error propagation. It first appeared in the v6.9
development cycle. Blame attributes the present spelling of the return
to `1f10008aff71`, which converted an equivalent `ERR_PTR(ret)` and
cleanup jump into a direct return. |
| 3.2 Introducing commit | The candidate has no `Fixes:` trailer.
Inspection independently identified `c721f189e89c`, and ancestry
confirms it is in this checkout. The MMC consumer adopted reset-control
lookup in `73bf4b7381f7`, in the v6.13 development cycle. |
| 3.3 Related changes | `3f31337cf2a5` made MMC use its GPIO path when
reset lookup returns `NULL`. `9035073d0ef1` converted reset lookup to
firmware nodes. Both are in local `HEAD`. The candidate is a standalone
patch. |
| 3.4 Author and reviewer | The author-name and email searches found
only this commit by Yang Siyuan in upstream `drivers/reset/` history.
Philipp Zabel is the listed reset framework maintainer and reviewed the
final revision. |
| 3.5 Dependencies | Both context changes cited during review,
`1f10008aff71` and `9035073d0ef1`, are present. The candidate’s upstream
parent changed controller unregistration in separate hunks. The backport
needs no additional commit. |

[Reset framework maintainer entry](/home/sasha/linux-
cve/MAINTAINERS:23404)

### Phase 4 — Mailing-list investigation

| Step | Record: finding |
|---|---|
| 4.1 Submission and revisions | `b4 dig` matched v2 by patch ID, and
`-a` listed v1 and v2. The full seven-message thread also contains v3.
V2 and v3 have the same code and patch ID as the commit. Zabel objected
to v1 suppressing other errors, proposed the exact `-ENOENT && optional`
condition, and reviewed v3. [Initial review](https://lore.kernel.org/all
/1c82364fad5948bc1154ce92f029324cc3cddf26.camel@pengutronix.de/) ·
[Final revision](https://lore.kernel.org/all/20261117110812.20371-1-
hsyysy@163.com/) |
| 4.2 Recipients | `b4 dig -w` identified Zabel, LKML, and the stable
list on v2. V3 went to Zabel with LKML copied. His reply supplies the
`Reviewed-by`. [Final review](https://lore.kernel.org/all/7e6e10acc08d15
d193e9af69eba54bb2d93aadbc.camel@pengutronix.de/) |
| 4.3 Bug report | Yang’s October submission and November revisions
describe the Wi-Fi failure. The searches found the author’s report and
review discussion. The number of affected users and an independent
hardware retest remain unverified. [October report](https://lore.kernel.
org/stable/20261026144809.1392806-1-hsyysy@163.com/) |
| 4.4 Series | This was one patch revised several times. V3 explains the
trailer changes. The maintainer’s final reply identifies the upstream
commit as `586a87701101`. [Maintainer reply](https://lore.kernel.org/all
/9f67320a8b2629ce9010ed597a925c3919f3ad7e.camel@pengutronix.de/) |
| 4.5 Stable discussion | The author nominated the earlier revision.
Zabel asked to drop the tags because the hunk would not apply directly
atop the introducing commit and an older source layout would need
adaptation. That was a concrete applicability concern. Both named
refactors are in v7.3.6, and the exact hunk passes `git apply --check`
here. [Stable-list discussion](https://lore.kernel.org/stable/b9ca3ed2df
a418145eb84ca12889bb16540f4342.camel@pengutronix.de/) |

### Phase 5 — Code semantics and reachability

| Step | Record: finding |
|---|---|
| 5.1 Function | The sole modified function is
`__fwnode_reset_control_get()`. |
| 5.2 Callers | Direct callers are `__reset_control_get()`,
`fwnode_reset_control_array_get()`, and five OF wrappers for exclusive,
optional-exclusive, shared, and indexed requests. The verified failing
caller runs during platform-device probe. |
| 5.3 Callees | Firmware-property lookup obtains the GPIO reference.
`__reset_add_reset_gpio_device()` checks its argument count before
allocating or registering a device. `fwnode_handle_put()` releases the
caller’s reference on error. On success, lookup continues to
`__reset_find_rcdev()`. |
| 5.4 Failure chain | `mmc_pwrseq_simple_probe()` counts **one GPIO
specifier**, so it calls `devm_reset_control_get_optional_shared()`. The
managed getter reaches the modified function through
`__reset_control_get()`. `ERR_PTR(-ENOENT)` exits probe before
`mmc_pwrseq_register()`. The Sunxi MMC host then gets `-EPROBE_DEFER`
from `mmc_pwrseq_alloc()` and exits before `mmc_add_host()`. Returning
`NULL` lets the power-sequence driver call `devm_gpiod_get_array()`. |
| 5.5 Similar handling | The same reset getter already returns `NULL` on
an optional reset-name miss. The Sunxi GPIO driver has its own three-
cell translator for bank, pin, and flags, so the MMC driver has an
existing implementation for this board’s GPIO format. |

[Reset API wrappers](/home/sasha/linux-cve/include/linux/reset.h:889) ·
[Managed getter](/home/sasha/linux-cve/drivers/reset/core.c:1329) · [MMC
power-sequence lookup](/home/sasha/linux-
cve/drivers/mmc/core/pwrseq.c:21) · [Sunxi host
probe](/home/sasha/linux-cve/drivers/mmc/host/sunxi-mmc.c:1440) · [Sunxi
GPIO translator](/home/sasha/linux-cve/drivers/pinctrl/sunxi/pinctrl-
sunxi.c:1080)

### Phase 6 — Local applicability

| Step | Record: finding |
|---|---|
| 6.1 Target and presence | `git describe HEAD` returned `v7.3.6`, and
`make -s kernelversion` returned `7.3.6`. `HEAD` is `1a0388846138`. The
unsupported-width return is at line 1028 and the unconditional error
propagation is at line 1184. |
| 6.2 Application | `git apply --check --verbose` succeeded with a
35-line offset. It also succeeded with the supplied wider context. No
edit, prerequisite cherry-pick, or conflict resolution is needed. |
| 6.3 Equivalent fix | The live source still returns the error pointer.
The path-limited history search found no equivalent correction, and a
focused test of the unpatched code confirmed the old behavior. |

### Phase 7 — Subsystem context

| Step | Record: finding |
|---|---|
| 7.1 Criticality | **IMPORTANT.** The change is in the shared reset-
controller framework. The verified impact is loss of a peripheral on a
supported platform. |
| 7.2 Activity | The latest 20 changes under `drivers/reset/` include
driver additions, GPIO-related work, and hardware fixes. File history
shows that the erroneous return survived the later reset-core refactors.
|

### Phase 8 — Impact and risk

| Step | Record: finding |
|---|---|
| 8.1 Population | Platform- and configuration-specific. The RG35XX Plus
device tree provides a verified example. The path requires the MMC
simple power sequencer and GPIO reset fallback. The arm64 defconfig
enables Sunxi MMC and configures `RESET_GPIO=m`. |
| 8.2 Trigger | Ordinary driver probe is sufficient once it reaches
reset lookup. The compiled board DTB contains one active-low PG18 reset
GPIO with three argument cells, no `resets` property on the power
sequencer, and an enabled MMC1 host referencing it. The failure requires
no race or userspace action. |
| 8.3 Severity | **HIGH for affected users.** The power sequencer fails
to register, which blocks enumeration of the onboard SDIO Wi-Fi device.
|
| 8.4 Trade-off | **High benefit on affected boards, low regression
risk.** The shared core gives the change broader reach, but behavior
changes only for optional requests receiving this specific helper error.
The focused test exercised required and optional requests, error
propagation, and reference release. |

### Phase 9 — Synthesis

**9.1 Record:** The local source, compiled board description, MMC probe
chain, maintainer review, and before-and-after test support backporting.
The main concern raised in review was source-layout compatibility, which
the clean application check resolves for this checkout. Physical Wi-Fi
operation after the patch and the affected-user count remain unverified.

**9.2 Record:** Stable criteria for this checkout are assessed below.
[Local stable rules](/home/sasha/linux-cve/Documentation/process/stable-
kernel-rules.rst:7)

| Criterion | Result | Evidence |
|---|---|---|
| Obviously correct and tested | **PASS** | Matches the documented
contract and the maintainer’s proposed condition. A compiled, isolated
regression test exercised the changed branches. |
| Fixes a real user bug | **PASS** | The reported board configuration
and probe failure chain both exist in v7.3.6. |
| Important issue | **PASS** | An onboard network adapter cannot
enumerate. |
| Small and contained | **PASS** | Two added lines in one function. |
| No new feature or API | **PASS** | Restores an existing optional-
getter contract. |
| Applies to the local tree | **PASS** | Exact upstream patch passes the
local application check. |

**9.3 Record:** No exception is needed. This is a generic correctness
fix with a demonstrated hardware consequence.

**9.4 Record:** The technical evidence supports taking the upstream
change as written for v7.3.6.

### Verification

- **Phase 1.** Matched the exact subject on `origin/master`. `git show`
  verified the author, committer, message, trailers, and commit
  identity.
- **Phase 2.** Compared the supplied preimage and postimage Git blobs
  and inspected the upstream diff, the local helper, the getter, and the
  optional-reset documentation.
- **Phase 3.** Ran line-limited `git blame`, inspected the introducing
  and refactoring diffs, searched reset and MMC file histories and
  author history, and checked `MAINTAINERS`. `git merge-base --is-
  ancestor` verified the introduction boundaries and the presence of the
  relevant commits in local `HEAD`.
- **Phase 4.** Ran `b4 dig` with `-c`, `-a`, `-w`, and `-m`. Read the
  October submission and seven-message November thread, compared patch
  IDs, and searched the general and stable archives with `lei`. Direct
  web fetches failed, but `b4` and `lei` retrieved the messages. The
  thread established v3 and its review beyond the revisions listed by
  `b4 dig -a`.
- **Phase 5.** Used `git grep` and source inspection to trace direct
  callers, the managed getter, OF argument parsing, the power-sequence
  probe and registration, host deferral, and the Sunxi three-cell
  translator.
- **Phase 6.** Checked the tag, Makefile version, source, and recent
  file history. Ran application checks with standard and extended
  context. The tracked source remained unmodified.
- **Phase 7.** Inspected the latest 20 reset-subsystem commits, core-
  file history, the maintainer entry, and reset and MMC Kconfig
  definitions.
- **Phase 8.** Compiled and decoded the RG35XX Plus DTB and checked both
  phandle relationships. In a temporary copy, compiled the actual cell-
  count check, fallback error branch, and MMC probe branch with
  surrounding operations stubbed. All 20 lookup cases passed for each
  version. For the board input, the direct GPIO request count went from
  **zero to one**. This was an isolated branch test. The checkout’s
  existing `.config` disables MMC and the reset controller, and no
  physical board boot was performed.
- **Phase 9.** Compared those results with the checked-out stable rules.
  The verdict rests on the verified local failure path, tested return
  behavior, and clean applicability.

**YES**

 drivers/reset/core.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/reset/core.c b/drivers/reset/core.c
index 4a582721782f4..1ae7ca1e8552f 100644
--- a/drivers/reset/core.c
+++ b/drivers/reset/core.c
@@ -1216,6 +1216,8 @@ __fwnode_reset_control_get(struct fwnode_handle *fwnode, const char *id, int ind
 		ret = __reset_add_reset_gpio_device(fwnode, &args);
 		if (ret) {
 			fwnode_handle_put(args.fwnode);
+			if (ret == -ENOENT && optional)
+				return NULL;
 			return ERR_PTR(ret);
 		}
 	}
-- 
2.53.0

