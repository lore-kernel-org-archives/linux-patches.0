Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874271;
	b=fU9IRZWMDXUfnG5v/iSwP9O+ZsoLlxgzrxTpOXlsUXCtj7msQNwM9xnNQngIoFyUy4pR
	 HA2Vj2MHcRyP3HtSO7vEz0TJSSQs+ReQv+bvW46NIRiudiGHD3780VfMPoVvCZsTJYeDH
	 fIzy9GdErdFpyiGtc35UeqcPz3bvfOPm1LOH70JZHJ+NDtf+zocjJfKeUelGoV1a27IjZ
	 RS+ee9jJWyRDB2MZR20AWNm3VVo5Q6zWxJRVYQFdz/Xg1GGKh9lCaZlVsz0w3aSSofD2Q
	 KhZ6vnAtGA7Yl6i7BG8jRu/9T9D3ThUOi+M4+GlhkyX+Asdqt4H72A8pcy2uI8Z5dZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874271;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=ExAnNggNHSPTVusP6VOP1Jvq3eovHDk6EOeQ+5e2N50=;
	b=FRepYxQ2RjDFZDKAoBzQ0Z7s5YEmXHGCsJpp4zioNP2elwymqgEKKZOw1jgVDA2GG5Eu
	 61fwpiri8zIlfZdpNo7ozyBieTSCNycpDnZRK15XkzgHHa+BSYh7QaIm0YT/TOQ74b6AD
	 zFfpAXjwECNoHWoV7dgHSN6SLC4IxasuPO+nLll4isblnpEtUita9fwdXeBXm+w4lAzS4
	 VDpefc3gymQdzjTiy0BNs+3jgY78bVRVzEqVvYVlefI8FWYTqOzLXQgbNuRc2MhQpBEdD
	 r/B4pfjtCJHjKVYdP2E0Wg6qQswXNNgpb5zO5wtoT8fXO4poy7LWz2Tio+f9LBvrn/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="YBK/LlFC";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AAE25606AF75;
	Mon, 21 Dec 2026 17:31:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YBK/LlFC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 88DC11F000DC;
	Mon, 21 Dec 2026 17:31:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874271;
	bh=ExAnNggNHSPTVusP6VOP1Jvq3eovHDk6EOeQ+5e2N50=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=YBK/LlFCpODf91mxNFvhL+eRgfiSkAz16wbqFeUffhplJEW9tXAy1paOorxbUXc1n
	 emIdI2e5xz6sWe5bdaLJ7HuSXQzjWE0sqjWg2X5/09CVuXdr330lLMhLZKwJC1dTwv
	 kgrRoJOUJXaPa2WA0ernUAXMrkjq47OOCZp7/5GIlsHznuPtiXatCgSyOvGK9s/Hfm
	 USKKpe0UKJXNA25jL6VSLMUkg1OlbrStzkubbGoX/qpu2d1vlfYK9HfQL7WUHD3D+Z
	 uw5BoLlNhFcwVayW2Jli+OIjqBo3A7MGhii/CAYLeXttuuoREmm/fw1sV97UnpWGvQ
	 srHQDhLRGRpmg==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Sakari Ailus <sakari.ailus@linux.intel.com>,
	Antti Laakso <antti.laakso@linux.intel.com>,
	Mehdi Djait <mehdi.djait@linux.intel.com>,
	Sasha Levin <sashal@kernel.org>,
	mchehab@kernel.org,
	linux-media@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3] media: cvs: Default selection to VIDEO_INTEL_IPU6
Date: Mon, 21 Dec 2026 11:58:08 -0500
Message-ID: <20261221171316.1184659-573-sashal@kernel.org>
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

From: Sakari Ailus <sakari.ailus@linux.intel.com>

[ Upstream commit 3b266ee2a63b5b71c44c7550261e172a3ff5703e ]

The cvs driver is only usable with the Intel ipu6 driver (as well as the
ipu7 staging driver, as long as it exists in the staging tree) and is
commonly required for the ipu6 (or ipu7 staging) driver to function. Make
the default of the cvs driver the same as what was selected for the ipu6
driver.

Signed-off-by: Sakari Ailus <sakari.ailus@linux.intel.com>
Reviewed-by: Antti Laakso <antti.laakso@linux.intel.com>
Reviewed-by: Mehdi Djait <mehdi.djait@linux.intel.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Backport `3b266ee2a63b` to the checked-out v7.3.6 tree
(`1a0388846138e`).** I ran `make olddefconfig` on v7.3.6 using the Arch
Linux configuration identified in the regression discussion. Before the
patch, the generated configuration omitted the CVS camera bridge. After
the patch, the **only** difference was `CONFIG_VIDEO_INTEL_CVS=m`. This
matters because a Dell XPS 16 user confirmed that loading the in-tree
CVS driver restored the missing sensor and camera frames. [Arch configur
ation](https://gitlab.archlinux.org/archlinux/packaging/packages/linux/-
/raw/7.2.4.arch1-1/config.x86_64) · [Hardware
confirmation](https://lore.kernel.org/linux-
media/20260914074130.24756-1-manuel.knitza@googlemail.com/)

### Phase 1 — Commit message

- **1.1 Record:** Subsystem `media: cvs`. Action `Default`. The patch
  makes the Intel CVS bridge driver inherit the IPU6 driver's
  configuration value by default.
- **1.2 Record:** The complete trailers are `Signed-off-by: Sakari Ailus
  <sakari.ailus@linux.intel.com>`, `Reviewed-by: Antti Laakso
  <antti.laakso@linux.intel.com>`, and `Reviewed-by: Mehdi Djait
  <mehdi.djait@linux.intel.com>`. The commit carries no `Fixes`,
  `Reported-by`, `Tested-by`, `Acked-by`, `Link`, or `Cc` trailer.
- **1.3 Record:** The author says CVS is commonly required for an Intel
  IPU camera to function and identifies both the IPU6 driver and the
  staging IPU7 driver as consumers. The message gives no affected
  version, failing machine, or diagnostic. Those details come from the
  regression discussion. [Committed revision on linux-
  media](https://lore.kernel.org/linux-
  media/20260923211449.904157-1-sakari.ailus@linux.intel.com/)
- **1.4 Record:** This is a configuration bug fix. A distribution could
  enable the camera controller, accept the kernel defaults, and ship a
  kernel missing the bridge that its camera needs. The local
  configuration test reproduced that omission.

### Phase 2 — Diff

- **2.1 Record:** One file, one insertion, zero deletions, one hunk, no
  functions. The addition is `default VIDEO_INTEL_IPU6` in `config
  VIDEO_INTEL_CVS`. [Local CVS Kconfig](/home/sasha/linux-
  cve/drivers/media/i2c/cvs/Kconfig:3)
- **2.2 Record:** Before the change, CVS had no enabled default.
  Afterward, it defaults to the IPU6 tristate value within its existing
  dependency limits. The affected path is kernel configuration
  generation. The hunk changes neither probe nor streaming code.
- **2.3 Record:** The mechanism is a missing Kconfig default. The local
  media menu can hide the CVS prompt while allowing IPU6 to be enabled.
  The patch supplies a value even in that hidden-menu case. [Menu
  placement](/home/sasha/linux-cve/drivers/media/i2c/Kconfig:1680) ·
  [Visibility condition](/home/sasha/linux-
  cve/drivers/media/Kconfig:248)
- **2.4 Record:** The fix is surgical. A visible, explicit CVS opt-out
  remained effective in testing. When the prompt was hidden, Kconfig
  used the new default even with `CVS=n` in the input. That is the main
  behavioral trade-off for builders who want IPU6 without CVS.

### Phase 3 — Git history

- **3.1 Record:** `git blame` attributes the stanza to Miguel Vadillo’s
  `8e2b43d2c10b`, which added the CVS driver. Ancestry checks place it
  after v7.1, in v7.2-rc1, and in the checked-out tree. The omitted
  default dates to the driver's introduction.
- **3.2 Record:** There is no `Fixes` target in the candidate.
  Independently, both commits identified in the regression report are
  ancestors of local `HEAD` — `c28527ce5d06`, which made ACPI honor CVS
  dependencies, and `c6b1b34b5090`, which added CVS to the IPU bridge.
- **3.3 Record:** Local CVS history includes `706f6ad40abe` for sensor-
  node registration and `fe3dcbd26122` for the wake IRQ. The CVS Kconfig
  itself has only the original driver commit in local history. The
  submission was a standalone `1/1` patch.
- **3.4 Record:** Sakari Ailus is the listed IPU6 and IPU7 maintainer.
  Miguel Vadillo is the listed CVS maintainer. Ailus also authored
  `3bf8c26a085c`, the related media-menu visibility change. [IPU
  maintainer entries](/home/sasha/linux-cve/MAINTAINERS:13238) · [CVS
  maintainer entry](/home/sasha/linux-cve/MAINTAINERS:13030)
- **3.5 Record:** The broader menu change and `2f4ffd14b6c0`, which
  added IPU7 hardware support to the IPU6 driver, are absent from local
  `HEAD`. The candidate works standalone here. The before-and-after test
  succeeded with the local hidden menu and the separate staging IPU7
  driver.

### Phase 4 — Mailing lists and reports

- **4.1 Record:** `b4 dig` matched v1 by patch ID. Its `-a` output
  listed only v1, but a subject search found v2. Reading both threads
  confirmed the same code hunk. V2 clarified staging IPU7 use after
  Djait described his Dell setup and Vadillo asked about the IPU
  drivers. Laakso reviewed v1, Djait reviewed v2, and neither thread
  contained a NAK or an explicit stable nomination for this candidate.
  [V1 discussion](https://lore.kernel.org/linux-
  media/20260922064017.371437-1-sakari.ailus@linux.intel.com/) · [V2
  discussion](https://lore.kernel.org/linux-
  media/20260923211449.904157-1-sakari.ailus@linux.intel.com/)
- **4.2 Record:** `b4 dig -w` identified Ailus, linux-media, CVS
  maintainer Vadillo, Mauro Carvalho Chehab, reviewers Laakso and Djait,
  Junjie Cao, reporter Manuel Knitza, Thorsten Leemhuis, and the
  regressions list.
- **4.3 Record:** Knitza reported a missing camera on a Dell XPS 16
  DA16260 and subsequently confirmed sensor enumeration and frame
  capture with the in-tree CVS driver loaded. A separate Dell XPS 14
  DA14260 report documented the missing sensor. These establish two
  affected machines. The XPS 16 report also identified a same-named out-
  of-tree module that could displace the in-tree driver, a separate
  packaging issue. [XPS 16 confirmation](https://lore.kernel.org/linux-
  media/20260914074130.24756-1-manuel.knitza@googlemail.com/) · [XPS 14
  report](https://github.com/omacom/omarchy/issues/10948)
- **4.4 Record:** Cao proposed moving the option and implying it from
  both IPU drivers, then withdrew that proposal. Testing the subsequent
  menu-visibility patch with Arch’s configuration showed that
  `olddefconfig` still left CVS off. Ailus then proposed the exact
  default under review. [Earlier
  proposal](https://lore.kernel.org/linux-
  media/20260913125345.588586-1-junjie.cao@intel.com/) · [Configuration
  test](https://lore.kernel.org/linux-
  media/20260920020347.709849-1-junjie.cao@intel.com/) · [Ailus’s
  proposed default](https://lore.kernel.org/linux-
  media/arDUk1RugOuxI74d@kekkonen.localdomain/)
- **4.5 Record:** The stable-list search found discussion of the
  underlying regression and a stable nomination for Cao’s earlier
  proposal. Leemhuis separately endorsed the IPU6-based default. I found
  no stable-specific objection to this hunk. [Stable-list discussion](ht
  tps://lore.kernel.org/stable/20260913125345.588586-1-
  junjie.cao@intel.com/) · [Leemhuis’s
  assessment](https://lore.kernel.org/linux-
  media/2b067a4a-6da8-4948-ab50-46f1c6193ed1@leemhuis.info/)

### Phase 5 — Code semantics

- **5.1 Record:** No function is added or modified. The affected symbol
  is `VIDEO_INTEL_CVS`.
- **5.2 Record:** Its build consumers are the parent I²C Makefile, which
  enters `cvs/`, and the CVS Makefile, which builds `intel_cvs.o` from
  `core.o` and `v4l2.o`. [Parent Makefile](/home/sasha/linux-
  cve/drivers/media/i2c/Makefile:176) · [CVS
  Makefile](/home/sasha/linux-cve/drivers/media/i2c/cvs/Makefile:2)
- **5.3 Record:** Both `cvs_probe()` and `cvs_platform_probe()` call
  `cvs_core_probe()`. That function initializes the IPU bridge, calls
  `cvs_csi_init()` to register the V4L2 subdevice, and clears the ACPI
  dependencies after successful setup. [Shared probe](/home/sasha/linux-
  cve/drivers/media/i2c/cvs/core.c:657) · [Subdevice
  registration](/home/sasha/linux-cve/drivers/media/i2c/cvs/v4l2.c:587)
- **5.4 Record:** ACPI honors the reported Panther Lake CVS ID
  `INTC10E1` and withholds enumeration while an honored dependency is
  unmet. Omitting the driver removes the successful probe that clears
  it. The user-visible consequence is a camera sensor missing from the
  media graph. [ACPI ID table](/home/sasha/linux-
  cve/drivers/acpi/scan.c:863) · [Enumeration check](/home/sasha/linux-
  cve/drivers/acpi/scan.c:2542) · [Dependency
  release](/home/sasha/linux-cve/drivers/media/i2c/cvs/core.c:822)
- **5.5 Record:** A tree-wide Kconfig search found only the CVS symbol
  declaration and no other rule enabling it. The same defaulting pattern
  exists elsewhere in media, for example `VIDEO_EM28XX_RC` defaulting to
  `VIDEO_EM28XX`. [EM28xx Kconfig](/home/sasha/linux-
  cve/drivers/media/usb/em28xx/Kconfig:76)

### Phase 6 — Local applicability

- **6.1 Record:** `git describe HEAD` returned `v7.3.6`, and the
  Makefile independently confirmed 7.3.6. The CVS driver, both IPU
  symbols, hidden menu, and ACPI dependency handling all exist here. The
  local CVS Kconfig blob is identical to the candidate’s preimage.
- **6.2 Record:** `git apply --check --verbose` passed without
  adjustment. Using the published Arch configuration as input to
  `olddefconfig` on v7.3.6, the complete output diff was one added line,
  `CONFIG_VIDEO_INTEL_CVS=m`. The CVS directory also compiled
  successfully and produced `intel_cvs.o`. [Generated configuration
  before](/tmp/cvs-kconfig-review.EAqQGl/before-arch/.config) ·
  [Generated configuration after](/tmp/cvs-kconfig-review.EAqQGl/after-
  arch/.config:6919)
- **6.3 Record:** The local file history, Kconfig references, and
  unpatched configuration run agree that this checkout has no equivalent
  default. The existing sensor-node and wake-IRQ fixes operate once the
  driver is built.

### Phase 7 — Subsystem context

- **7.1 Record:** **PERIPHERAL**, platform-specific Intel camera support
  in the media I²C subsystem. On a camera wired behind CVS, the bridge
  is required for capture.
- **7.2 Record:** The subsystem is active. The last 20 local
  `drivers/media/i2c` history entries include probe, runtime-PM, and
  sensor fixes, including the two CVS fixes identified above.

### Phase 8 — Impact and risk

- **8.1 Record:** The affected population is users of CVS-equipped
  cameras whose kernel configuration enables IPU6 and would otherwise
  omit CVS. The tested Arch configuration enables **both** IPU drivers
  as modules, so the default also supplies CVS for the reported staging-
  IPU7 hardware.
- **8.2 Record:** The trigger is a kernel configuration and a matching
  hardware topology. A user encounters the failure during ordinary
  camera use. It requires no timing window. An unprivileged camera
  application can observe the missing device, but its actions do not
  cause the configuration omission. Population-wide frequency is
  unknown.
- **8.3 Record:** **HIGH for affected hardware.** The camera loses its
  capture function entirely. The reporter verified that frames returned
  when the in-tree bridge bound. [Camera
  result](https://lore.kernel.org/linux-
  media/20260914074130.24756-1-manuel.knitza@googlemail.com/)
- **8.4 Record:** **High benefit for affected users, low backport
  risk.** The tested distribution configuration gains one existing
  module. Other IPU6 configurations can gain a module or built-in code
  even without CVS hardware. An IPU7-only configuration still omits CVS,
  and module precedence can still matter where a vendor driver is
  installed.

### Phase 9 — Synthesis

- **9.1 Record:** The case for backporting rests on a reported loss of
  camera capture, hardware confirmation of the required driver, an exact
  reproduction of the configuration omission on v7.3.6, and a clean one-
  line fix. The limits are the IPU7-only case, hidden-prompt opt-out
  behavior, and vendor-module precedence. I verified the configuration
  change and driver-object build locally. A boot and capture test of
  this exact patched v7.3.6 kernel remains unverified.
- **9.2 Record:** The candidate is an ancestor of the locally recorded
  Torvalds `origin/master`. It meets the requested criteria under the
  [local stable rules](/home/sasha/linux-
  cve/Documentation/process/stable-kernel-rules.rst:9).

| Criterion | Result | Evidence |
|---|---|---|
| Obviously correct and tested | PASS | Before-and-after `olddefconfig`,
tristate and visibility tests, successful driver-object build, two
reviewers |
| Fixes a real user bug | PASS | Distribution config omitted CVS, and a
reporter confirmed the in-tree driver restored capture |
| Important issue | PASS | Complete loss of camera capture on affected
hardware |
| Small and contained | PASS | One Kconfig line in one driver |
| No new feature or API | PASS | Sets the default for an existing
tristate and driver |
| Applies to this tree | PASS | Identical preimage, clean apply check,
verified v7.3.6 configuration result |

- **9.3 Record:** No exception is needed. This qualifies as a user-
  visible hardware-function regression caused by configuration. The
  candidate adds no device ID or hardware quirk.
- **9.4 Record:** Backport the candidate as written to v7.3.6. The
  distribution configuration test demonstrates that the single hunk
  delivers the intended benefit independently of the broader media
  changes.

### Verification

| Phase | Actions and results |
|---|---|
| 1 | Read the full Git commit, compared its subject, body and trailers
with the submission, and identified the exact candidate on `media-next`.
|
| 2 | Inspected `git show`, `--numstat`, the dependency stanza, its
enclosing menu, and the Kconfig language rules. Confirmed one insertion
affecting the default. |
| 3 | Ran line-limited blame, path-limited history and author searches,
inspected the driver introduction and related commits, and checked
ancestry against release tags and `HEAD`. Read the CVS and IPU entries
in `MAINTAINERS`. |
| 4 | Ran `b4 dig -c`, `-a`, `-w`, and `-m`. Retrieved v2 separately,
read both revision threads and three related threads, and searched the
stable list. Direct lore web access failed, and an initial b4 helper
query required configuration initialization. The subsequent b4 archive
reads succeeded. Read the GitHub hardware reports. Kernel Bugzilla
denied access, so its contents were excluded. |
| 5 | Semcode was unavailable. Used `git grep` and source inspection to
trace the symbol through both Makefiles, both probe entry points, V4L2
registration, and ACPI enumeration. Searched other Kconfigs for
equivalent rules and comparable defaults. |
| 6 | Checked `git describe`, Makefile version fields, blob IDs, scoped
history, and `git apply --check`. Retrieved the tagged Arch config
directly after the web viewer failed. Ran isolated before-and-after
builds of its configuration. Plain `diff` confirmed the patch and the
one-line generated-config difference. The directory build produced
`core.o`, `v4l2.o`, and `intel_cvs.o`. |
| 7 | Read the last 20 path-limited media I²C history entries and the
CVS-specific history to establish subsystem activity. |
| 8 | Ran seven additional v7.3.6 `olddefconfig` cases. IPU6 `m` and `y`
produced CVS `m` and `y`. IPU7 alone and both IPUs disabled left CVS
absent. A visible explicit `n` held. A hidden input `n` yielded the
default. The unpatched modular baseline omitted CVS. |
| 9 | Read the checkout’s stable rules, verified mainline ancestry, and
weighed the observed camera failure against the tested configuration
effects. No local hardware boot or capture result, total affected-user
count, or independent Bugzilla finding was assumed. |

**YES**

 drivers/media/i2c/cvs/Kconfig | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/media/i2c/cvs/Kconfig b/drivers/media/i2c/cvs/Kconfig
index 4309d20dd7263..f482f1ccc38a8 100644
--- a/drivers/media/i2c/cvs/Kconfig
+++ b/drivers/media/i2c/cvs/Kconfig
@@ -4,6 +4,7 @@ config VIDEO_INTEL_CVS
 	tristate "Intel CVS CSI-2 bridge support"
 	depends on I2C && ACPI && VIDEO_DEV
 	depends on IPU_BRIDGE || !IPU_BRIDGE
+	default VIDEO_INTEL_IPU6
 	select MEDIA_CONTROLLER
 	select VIDEO_V4L2_SUBDEV_API
 	select V4L2_FWNODE
-- 
2.53.0

