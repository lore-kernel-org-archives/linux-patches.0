Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873904;
	b=EZapqZt9cex60asxA85oZ0TjCKkE83YDimbs9khml+by4xHIlMvIfGXvzstX4qkvJYm5
	 XnCGdSNDArFn5+UfmhoxNImErwbrsMKHwp01mxuyv4pJ5wncEi+kYCIjarALftFXChwWa
	 2tboEOzugMXhqFAnW2WeYjnWE2oE+KjVdet6q+WElBa8lbfyCL741Hzb+CRZBg0ZoZ+GA
	 Z0qJk6vMBsMWB2m9pRT2s2W1Wo9lkAUlEG/FfBfmA3ezdCUImfVyadXxjJt2wruSviuI3
	 y7UNAAGPQa0heX3MJa73H7GB2ch1KUrzDFz7Dv/m9O4ricukBV9yP66kO0bj2RiMKRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873904;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=UXEl50+Uhk9/k0qDgg5L6ymJIG4n4srWgSzoXqt7q04=;
	b=PIDZ7lJk6AAGY09hvh54RA/4IiCcy6n0X1kV029CTmJve9P/RV5e6MsbNk2n8UfYBlhG
	 iAWukM8+K90pk2N77k7wsFVyKR0HbgrR+04xOqPHQN8ZZ1omWJPGjMBMM00tPyOkfKNK8
	 tTT7mJkHj/7vPTwXok6GxEN9EO44OYK1Rwkw+CDD+gyLrlcBjEcUhwR3IxytGlBy+q5y2
	 dBE7BSPvyzRpD7xCDqJDLIL4rAlzgIFtUyj2DnV9wd8BAQsbklTCdmrk52fbxa6t99ITk
	 3xQqS/hHb/+bXeEJx7F59APMZ3JNHStcHx9GOuEaTm3NEy+deA76g/c0QoM/PjW3C5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=be6KIJYG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E63476073526;
	Mon, 21 Dec 2026 17:25:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=be6KIJYG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6A85B1F000DA;
	Mon, 21 Dec 2026 17:25:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797873903;
	bh=UXEl50+Uhk9/k0qDgg5L6ymJIG4n4srWgSzoXqt7q04=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=be6KIJYG+zCgIEUpyII6OV/y8d7XrDYzE5Gw5i87YrqGspAKoEgOnY3J6czQAzN58
	 m+Ubj82E3wcxWv5uZCALN3yKiHQJQ2JltJLC09fXjHDRau8jlLIFkA3sW+XXqE1PtC
	 akX4A20KoLl30o0NS8VugO+mdhM3c6/GN8qqPGyS6LCdsL9gkN3YQaupYjvUEFCxwI
	 zxFzFyyAu8YJjfP43WBWfgQw2Ve3cV1oWqRcXm2Vd/KQt3Qe9xiehNtBUmY7y6mGbz
	 0YA24ySXmMcJyKpmj4ZiIvYI7Hw2jqw44p0bm0w4HJ8zbcrd8Id0aiSzd7PrXOb8p6
	 RoaPoNt6YHyQA==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Xilin Wu <sophon@radxa.com>,
	Daniele Briguglio <hello@superkali.me>,
	Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
	Sasha Levin <sashal@kernel.org>,
	andrzej.hajda@intel.com,
	neil.armstrong@linaro.org,
	robert.foss@linaro.org,
	airlied@gmail.com,
	daniel@ffwll.ch,
	dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3] drm/bridge: simple: add Chrontel CH7218A
Date: Mon, 21 Dec 2026 11:54:57 -0500
Message-ID: <20261221171316.1184659-382-sashal@kernel.org>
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

From: Xilin Wu <sophon@radxa.com>

[ Upstream commit f146c6086b792cb2c6b3ce5106f0cce62e408df8 ]

The Chrontel CH7218A automatically boots its embedded firmware and
operates without host-side configuration.

Add the CH7218A to the simple bridge driver and expose its output as an
HDMI Type-A connector.

Tested-by: Daniele Briguglio <hello@superkali.me>
Signed-off-by: Xilin Wu <sophon@radxa.com>
Reviewed-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Link: https://patch.msgid.link/20261009-q8b-dts-v2-2-eda11e5dea8b@radxa.com
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Backport `f146c6086b79` to the checked-out Linux v7.3.6 tree.** It
adds the `chrontel,ch7218a` device-tree ID to an existing driver. The
local driver is byte-for-byte identical to the candidate’s parent, and
the patch passes `git apply --check`. The stable rules explicitly accept
device-ID additions. The practical limit is that v7.3.6 does not ship
the Radxa Dragon Q8B device tree, so this backport benefits systems that
supply a matching device tree separately. [Local stable
rules](/home/sasha/linux-cve/Documentation/process/stable-kernel-
rules.rst:15)

### Phase 1 — Commit message

- **1.1 Record:** `drm/bridge: simple` is the subsystem, `add` is the
  action, and the stated intent is to recognize the Chrontel CH7218A and
  expose HDMI Type-A output.
- **1.2 Record:** The complete trailers, in order, are `Tested-by:
  Daniele Briguglio <hello@superkali.me>`, `Signed-off-by: Xilin Wu
  <sophon@radxa.com>`, `Reviewed-by: Dmitry Baryshkov
  <dmitry.baryshkov@oss.qualcomm.com>`, `Link: https://patch.msgid.link/
  20261009-q8b-dts-v2-2-eda11e5dea8b@radxa.com`, and `Signed-off-by:
  Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>`. There are no
  other trailers.
- **1.3 Record:** The author explains that the chip boots its embedded
  firmware and requires no host-side configuration. That explains why
  the existing simple bridge driver is suitable. The message gives no
  crash, reproduction steps, regression, or affected kernel version.
  [Original submission](https://lore.kernel.org/all/20261009-q8b-dts-v2-
  2-eda11e5dea8b@radxa.com/)
- **1.4 Record:** This is an explicit hardware-ID addition. Both the
  subject and the implementation describe the same change.

### Phase 2 — Diff

- **2.1 Record:** `drivers/gpu/drm/bridge/simple-bridge.c` is the only
  file changed, with five lines added and zero removed. The single hunk
  modifies the `simple_bridge_match[]` data table. It changes no
  function.
- **2.2 Record:** Before the patch, a DT node specifying only
  `chrontel,ch7218a` has no match in this table. Afterward, that string
  selects a `simple_bridge_info` with `.connector_type =
  DRM_MODE_CONNECTOR_HDMIA`. The affected path is normal device matching
  and initialization. [Local match table](/home/sasha/linux-
  cve/drivers/gpu/drm/bridge/simple-bridge.c:256)
- **2.3 Record:** The mechanism is a missing OF device ID. The patch
  supplies the mapping that lets the platform driver bind and register
  the bridge.
- **2.4 Record:** Regression risk is very low. The entry follows the
  adjacent HDMI bridge entries, uses an existing connector type, and
  changes no executable code, timing, resource handling, or existing
  match data.

### Phase 3 — Git history

- **3.1 Record:** Blame attributes the per-device connector data to
  `272378ec0eb9`, “Add support for non-VGA bridges.” Ancestry checks
  place that infrastructure in v5.7 and in local `HEAD`. The neighboring
  ASL and MStar entries came from `d525f967e7a4` and `7dbca56a79fe`.
  There is no identified bug-introducing release for an ID being added
  for the first time.
- **3.2 Record:** There is no `Fixes:` target to investigate.
- **3.3 Record:** The driver’s recent history includes comparable
  entries for Algoltek, ASL, MStar, Parade, Realtek, and Radxa bridges.
  The candidate’s immediate parent, `377682cf9170`, adds the CH7218A
  string to the DT binding schema. It changes one YAML line.
- **3.4 Record:** The path-limited author search found no earlier
  bridge-driver commit by Xilin Wu in local `HEAD`. Searching from the
  candidate found this commit. `MAINTAINERS` lists other developers for
  DRM bridge chips. [Bridge maintainers](/home/sasha/linux-
  cve/MAINTAINERS:8737)
- **3.5 Record:** The driver entry has no missing code prerequisite. Its
  structure, connector constant, match table, and consumer all exist
  locally. The companion YAML change documents the ID for schema
  validation. The board DTS supplies a runtime consumer.

### Phase 4 — Mailing-list evidence

- **4.1 Record:** `b4 dig` matched the patch by patch ID. The driver
  change was v1 patch 3/6 and v2 patch 2/4. Both revisions have the same
  patch ID, `e56ea26f6f125bd77e547e932617046275f8a29c`. V2 was the
  latest driver revision found. Dmitry Baryshkov and Neil Armstrong each
  sent a `Reviewed-by`. The retrieved driver replies contained no NAK or
  stable nomination. Krzysztof Kozlowski disputed a trailer on the
  companion binding patch. [Driver review](https://lore.kernel.org/all/p
  34hqt4x5pthm5ailvwvde4le3ubhcsxsiixi4y4f3mae2qehrr@54mthvv3carp/) ·
  [Neil Armstrong’s review](https://lore.kernel.org/all/6b9cdfd7-9f01-
  4ed9-a4d7-6b2949452b6c@linaro.org/) · [Binding objection](https://lore
  .kernel.org/all/9a2f4dd8-c300-4ec7-b45c-a9f7df4d0bd3@kernel.org/)
- **4.2 Record:** `b4 dig -w` identified all three listed bridge
  maintainers among the recipients, Andrzej Hajda, Neil Armstrong, and
  Robert Foss, along with `dri-devel`, `devicetree`, and `linux-arm-
  msm`. Neil’s reply provides direct bridge-maintainer review.
- **4.3 Record:** The commit links to the submission. Daniele Briguglio
  supplied `Tested-by` in a reply to the v1 series cover letter. The
  reply gives no HDMI test procedure or results for individual modes. No
  separate bug report or affected-user count was identified. [Tester’s r
  eply](https://lore.kernel.org/all/20260903110024.2385113-1-
  hello@superkali.me/)
- **4.4 Record:** The v2 board DTS connects the Qualcomm DP output to a
  node whose sole compatible is `chrontel,ch7218a`, then connects that
  node to an HDMI Type-A connector. The cover letter assigns the
  separate PCI boot dependency to the board DTS and explicitly allows
  the display patches to proceed independently. [Board DTS](https://lore
  .kernel.org/all/20261009-q8b-dts-v2-4-eda11e5dea8b@radxa.com/) ·
  [Series cover letter](https://lore.kernel.org/all/20261009-q8b-dts-v2-
  0-eda11e5dea8b@radxa.com/)
- **4.5 Record:** Stable-specific discussion remains **unverified**.
  Direct stable-archive access returned HTTP 403, list-scoped b4 queries
  returned server errors, and a web search returned no results. This did
  not affect the recommendation.

### Phase 5 — Code semantics

- **5.1 Record:** The only modified symbol is `simple_bridge_match[]`.
  No function was added or modified.
- **5.2 Record:** `simple_bridge_driver.driver.of_match_table` points to
  the table, and `MODULE_DEVICE_TABLE` exports it for module matching.
  The platform bus checks OF matches and invokes `simple_bridge_probe()`
  through the driver’s probe callback. [Driver
  registration](/home/sasha/linux-cve/drivers/gpu/drm/bridge/simple-
  bridge.c:318) · [Platform matching](/home/sasha/linux-
  cve/drivers/base/platform.c:1436)
- **5.3 Record:** Probe reads `of_device_get_match_data()`, resolves the
  downstream bridge, obtains optional regulator and GPIO resources, and
  calls `devm_drm_bridge_add()`. During attach, the driver passes the
  selected type to `drm_connector_init_with_ddc()` when it is
  responsible for creating the connector. [Probe](/home/sasha/linux-
  cve/drivers/gpu/drm/bridge/simple-bridge.c:170) ·
  [Attach](/home/sasha/linux-cve/drivers/gpu/drm/bridge/simple-
  bridge.c:104)
- **5.4 Record:** The user-visible consequence is traceable on the
  submitted board topology. The Qualcomm DP probe looks up its
  downstream bridge. With a described endpoint and no registered panel
  or bridge, the lookup returns `-EPROBE_DEFER`, which the DP probe
  propagates. Matching the CH7218A lets the simple driver register that
  link once its own downstream bridge is ready. This is a device-probe
  path. [Qualcomm DP probe](/home/sasha/linux-
  cve/drivers/gpu/drm/msm/dp/dp_display.c:1069) · [DRM
  lookup](/home/sasha/linux-cve/drivers/gpu/drm/drm_of.c:285)
- **5.5 Record:** The neighboring `algoltek,ag6311`, `asl-tek,cs5263`,
  and `mstar,tsumu88adt3-lf-1` entries use exactly the same HDMI-A
  match-data pattern. [Sibling entries](/home/sasha/linux-
  cve/drivers/gpu/drm/bridge/simple-bridge.c:269)

### Phase 6 — Local-tree applicability

- **6.1 Record:** `HEAD` is exactly `v7.3.6`, commit `1a0388846138`. The
  driver and the HDMI match infrastructure exist. Searches found no
  CH7218A entry in the local driver, display binding, or in-tree board
  device trees.
- **6.2 Record:** **Clean apply.** Both `HEAD` and the candidate’s
  parent resolve this driver file to blob
  `3fba7002322e95262f6fd454abe13dafdcc78bbe`. The working copy matched
  `HEAD`, and `git apply --check --verbose` accepted the upstream patch
  without adjustments.
- **6.3 Record:** The path-limited history and source search found no
  equivalent local match or alternate fix. The companion binding commit
  is also absent. Its absence affects schema recognition, while the
  compiled driver uses the C table.

### Phase 7 — Subsystem

- **7.1 Record:** **PERIPHERAL** for this change. It affects one chip
  handled by the DRM display bridge driver. The Kconfig entry for
  `CONFIG_DRM_SIMPLE_BRIDGE` depends on OF. [Kconfig](/home/sasha/linux-
  cve/drivers/gpu/drm/bridge/Kconfig:341)
- **7.2 Record:** The bridge subsystem is active. The latest 20 local
  commits under `drivers/gpu/drm/bridge/` include probe, resource-
  lifetime, DT-property, and hardware-specific fixes. The exact target
  file nevertheless matches the candidate’s parent.

### Phase 8 — Impact and risk

- **8.1 Record:** The affected population is systems with a CH7218A, an
  appropriate DT graph, and the simple bridge driver enabled. The
  submitted Dragon Q8B description establishes a concrete consumer. The
  checkout ships no such board DTS.
- **8.2 Record:** The trigger is enumeration of that compatible during
  device probe. It is deterministic for the described configuration. No
  unprivileged userspace trigger was identified.
- **8.3 Record:** **MEDIUM**, as a functional limitation. Without a
  driver match, the described HDMI display chain cannot complete through
  this bridge. The code supports that conclusion. There is no reported
  system crash, data loss, or security impact attributable to the
  missing ID.
- **8.4 Record:** The benefit is substantial for a matching display path
  and narrow across the overall stable population. The regression risk
  is very low because the five-line entry selects existing behavior for
  one newly recognized ID.

### Phase 9 — Decision

- **9.1 Record:** The evidence for backporting is the explicit device-ID
  rule, a concrete board consumer, independent test and review trailers,
  an established driver pattern, and an exact preimage match. The
  principal limitation is the absence of a bundled board DTS. Deployment
  count, individual HDMI test results, and stable-list history remain
  unverified.
- **9.2 Record:** The six requested criteria evaluate as follows.

| Criterion | Result | Evidence |
|---|---|---|
| Obviously correct and tested | PASS | Identical sibling pattern,
series-level `Tested-by`, and two driver reviews |
| Fixes a real bug affecting existing support | FAIL as an ordinary bug
fix | This introduces recognition of a device. The local rule expressly
accepts a device ID as an independent ground for inclusion. |
| Fixes a serious stability or security issue | FAIL | The demonstrated
impact is loss of the affected display path. |
| Small and contained | PASS | Five additions, one table, one file |
| No new feature or API beyond the permitted ID | PASS | Uses the
existing driver and HDMI-A connector type |
| Applies to this checkout | PASS | Identical preimage and successful
apply check |

- **9.3 Record:** The applicable exception is **a new device ID in an
  existing driver**. An OF compatible is the identifier used by this
  driver’s device-match table. [Local stable rules](/home/sasha/linux-
  cve/Documentation/process/stable-kernel-rules.rst:15)
- **9.4 Record:** The device-ID exception applies directly to v7.3.6.
  The driver change can be backported independently of the board series.

### Verification

| Phase | Actions and results |
|---|---|
| 1 | Checked the repository root, Makefile, `HEAD`, and exact release
tag. Located the candidate with a file-scoped history search and read
its full Git message. Initial sandbox commands failed during temporary-
mount setup and were rerun successfully. The matching project had no
memory index. |
| 2 | Used `git show --numstat` and inspected the full hunk and
surrounding table. Confirmed `+5/-0` and a single new initializer. |
| 3 | Ran line-limited blame, file and author histories, a symbol-scoped
history search, commit inspection, and `merge-base --is-ancestor`
checks. Verified driver provenance, comparable IDs, and the YAML-only
companion change. |
| 4 | Ran `b4 dig`, `b4 dig -a`, and `b4 dig -w`. Read both threads with
`b4 mbox` after direct web access failed. Compared the mailed diffs with
`git patch-id --stable`, read the review and testing replies, and
inspected the board graph. Retried the stable-list query through b4
after initializing its configuration. The stable-specific archive result
remained unverified. |
| 5 | Semcode was unavailable. Used `git grep`, `rg`, and source reads
to trace platform matching, probe, bridge registration, connector
creation, Qualcomm DP lookup, and the deferred-probe return. |
| 6 | Compared Git blob IDs, checked the working copy against `HEAD`,
dry-ran the patch, searched local DTS and binding files, and inspected
path-limited history and ancestry. Confirmed a clean apply and no
equivalent local ID. |
| 7 | Read `MAINTAINERS`, Kconfig, the bridge Makefile, and the latest
20 bridge-subsystem commits. Verified ownership, configuration scope,
and activity. |
| 8 | Cross-checked the submitted board wiring against the local probe
paths. The checkout’s build configuration has `CONFIG_OF` disabled. No
local build or hardware test was performed. |
| 9 | Read the checked-out stable rules and applied their device-ID
alternative to the verified diff and local preimage. |

**YES**

 drivers/gpu/drm/bridge/simple-bridge.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/drivers/gpu/drm/bridge/simple-bridge.c b/drivers/gpu/drm/bridge/simple-bridge.c
index 3fba7002322e9..fab793fb12b5a 100644
--- a/drivers/gpu/drm/bridge/simple-bridge.c
+++ b/drivers/gpu/drm/bridge/simple-bridge.c
@@ -275,6 +275,11 @@ static const struct of_device_id simple_bridge_match[] = {
 		.data = &(const struct simple_bridge_info) {
 			.connector_type = DRM_MODE_CONNECTOR_HDMIA,
 		},
+	}, {
+		.compatible = "chrontel,ch7218a",
+		.data = &(const struct simple_bridge_info) {
+			.connector_type = DRM_MODE_CONNECTOR_HDMIA,
+		},
 	}, {
 		.compatible = "mstar,tsumu88adt3-lf-1",
 		.data = &(const struct simple_bridge_info) {
-- 
2.53.0

