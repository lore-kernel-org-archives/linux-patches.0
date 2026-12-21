Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797875214;
	b=oUM2iV3U7jvNeFWI7Lft7wpMSoPncZeEGQ+B8pkjHsn53Z0Efkm66S4YTK2qoIJQqNCM
	 Dnt61KgU0BEvl8TZj5AtGysCFj7Yo/rqBaLX7LYgvzwW0W0A7sRsAnV6W224CxrnU1l90
	 yyNXWMXwtCwawoNHyD6v7FPu5kbKbZAnA0yu0iLAxaWmTKkh1Ipy24D9MV8yvw1BYXrVG
	 wpDNePFcEcx6Qju6UnVpZOZirRvOCOR4mIgtxOCLIZMuLD/14qabUcioewEU7PF9srpvh
	 WyeoDuzCkYp5MJBUlYLcAtE0gl/foB+x37oIpuMb1heZjwk69D1/jRqPQ8o4z8gKs+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797875214;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=x4gZ5IFDqOGrF8r2OBk1aqwAAx5673++0y80R7rXd8g=;
	b=ixjBSpdzgqzKsyRptoeaYWD+4nstoRVp3tE+w+siDEJvjxiRv7E2MbfOl7WjcfDaEBUv
	 m5yZjQI4dXdZ6OCgRUit9QOOI6Lcmm/1P73JtgRSb1CWbHcQ8tgQrWK1Te6HSBy/d6zS7
	 1VUoZkJrsMh4SWbVQkvh6TWn+6PgLrF488F7j3QJENFDcggrnPRKXjTE2NXUTrHLzb6g4
	 dFt0p+hvDhmevDd9If6PQ+koZO264Uqhl7ytQhpyZ632BVTofiRUuxmEUFSADYp63Jj9d
	 Xn0pEaFrXbKemJSmGgJZSJgvMnXo8OW/VENsJ+K/0DibuC9D0Z5AHdURLumAQtPYtdg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g57tkgkh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED198608B3FB;
	Mon, 21 Dec 2026 17:46:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g57tkgkh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6940F1F000DA;
	Mon, 21 Dec 2026 17:46:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797875213;
	bh=x4gZ5IFDqOGrF8r2OBk1aqwAAx5673++0y80R7rXd8g=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=g57tkgkh6Fi7CroENQlaPasA6KMSG8TWi+fU9bkiDmEU57ycmKE6oPAwP5tA0AprV
	 3YG5C7jh97qzIzA2Mu/76zbEfn6XhuvLxdsg9JttiKpwfPVaYi2TzVZbblBliJAGZX
	 TJ8nkKSlkOFoqjvSdvS2SDMRmrW6FeZACTb/gRxGwpeNagugjd7rLmO89/1rs8ZFKC
	 +vhURi7H3lGGazOsn6Cu3TLeF+dmxT3AFaykHfzYVXn7YZcjpqeW9m7GFq/w+QcIp8
	 ae32lo0xOGV2EDvu7plZmOdkP+NBy92RkUsrqRNBJTIQJxeTIv1AwFtZROmzhhXGlR
	 7Fp6JW1q2W6Kw==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Karl Mehltretter <kmehltretter@gmail.com>,
	Daniel Machon <daniel.machon@microchip.com>,
	David Gow <david@davidgow.net>,
	Jakub Kicinski <kuba@kernel.org>,
	Sasha Levin <sashal@kernel.org>,
	davem@davemloft.net,
	edumazet@google.com,
	pabeni@redhat.com,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.6] net: microchip: vcap: Stop selecting DEBUG_FS for KUnit tests
Date: Mon, 21 Dec 2026 12:06:56 -0500
Message-ID: <20261221171316.1184659-1101-sashal@kernel.org>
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

From: Karl Mehltretter <kmehltretter@gmail.com>

[ Upstream commit 2fba9318087216665e7b7e3a0f66fa6b2a312e94 ]

VCAP_KUNIT_TEST enables DEBUG_FS even when the kernel configuration
leaves it disabled. Remove the selection, following the dependency rule
in Documentation/dev-tools/kunit/style.rst.

The debugfs implementation and its tests are already built only with
DEBUG_FS. The other VCAP tests can run without it.

Signed-off-by: Karl Mehltretter <kmehltretter@gmail.com>
Reviewed-by: Daniel Machon <daniel.machon@microchip.com>
Acked-by: David Gow <david@davidgow.net>
Link: https://patch.msgid.link/20260917064736.77354-1-kmehltretter@gmail.com
Signed-off-by: Jakub Kicinski <kuba@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Backport `2fba93180872` to the checked-out Linux v7.3.6 tree
(`1a0388846138e`).** I reproduced the configuration bug locally. With
VCAP KUnit tests enabled, an explicit `CONFIG_DEBUG_FS=n` produced
`CONFIG_DEBUG_FS=y`. After the one-line fix, the same input kept debugfs
disabled and all eight general VCAP test suites still compiled. Enabling
debugfs explicitly also compiled the ninth, debugfs-specific suite.

### Phase 1 — Commit message forensics

| Record: step | Finding |
|---|---|
| 1.1 Subject | Subsystem `net: microchip: vcap`. The action is “Stop
selecting.” The intent is to let the kernel builder choose whether VCAP
tests include debugfs support. |
| 1.2 Tags | `Signed-off-by: Karl Mehltretter <kmehltretter@gmail.com>`
· `Reviewed-by: Daniel Machon <daniel.machon@microchip.com>` · `Acked-
by: David Gow <david@davidgow.net>` · `Link:
https://patch.msgid.link/20260917064736.77354-1-kmehltretter@gmail.com`
· `Signed-off-by: Jakub Kicinski <kuba@kernel.org>`. The committed
message has no `Fixes`, `Reported-by`, `Tested-by`, or stable `Cc`
trailer. The original submission supplies the introducing commit and
test results. |
| 1.3 Body | The symptom is an unwanted change to the generated kernel
configuration. The author attributes it to `VCAP_KUNIT_TEST` selecting a
global option that only part of the test code needs. The message names
no affected release and describes no crash or compiler error. |
| 1.4 Hidden fix | This is an explicit configuration correctness fix.
The KUnit style rule explains the intended behavior, and the before-and-
after configuration test demonstrates the defect independently. [Local
KUnit dependency rule](/home/sasha/linux-cve/Documentation/dev-
tools/kunit/style.rst:167) |

### Phase 2 — Diff analysis

| Record: step | Finding |
|---|---|
| 2.1 Inventory | One file, one hunk, zero insertions, one deletion. The
patch removes `select DEBUG_FS` from `config VCAP_KUNIT_TEST`. It
changes no C function. [Local Kconfig](/home/sasha/linux-
cve/drivers/net/ethernet/microchip/vcap/Kconfig:39) |
| 2.2 Before and after | Before the patch, enabling the test forces
`DEBUG_FS=y`. Afterward, VCAP permits `DEBUG_FS=n`. An explicit `y` or
another option selecting debugfs can still enable it. The test’s
prerequisites and `KUNIT_ALL_TESTS` default are preserved. |
| 2.3 Mechanism | Kconfig `select` sets a lower bound on the selected
symbol. For this boolean, the enabled test overrides the builder’s `n`.
That affects the kernel-wide `fs/debugfs/` build, beyond the VCAP test
itself. [Kconfig semantics](/home/sasha/linux-
cve/Documentation/kbuild/kconfig-language.rst:147) · [Filesystem build
rule](/home/sasha/linux-cve/fs/Makefile:117) |
| 2.4 Quality | The deletion is sufficient because Kbuild already guards
the debugfs object. The coverage change is specific and intentional. A
test configuration that relied on the implicit selection must enable
`DEBUG_FS` explicitly to retain the debugfs suite. [VCAP
Makefile](/home/sasha/linux-
cve/drivers/net/ethernet/microchip/vcap/Makefile:6) |

### Phase 3 — Git history

| Record: step | Finding |
|---|---|
| 3.1 Blame | `git blame` attributes the selector to Steen Hegelund’s
`552b7d131aa0`, “net: microchip: sparx5: Add VCAP debugfs KUNIT test.”
Ancestry checks place its introduction in the v6.2 development cycle and
confirm it is in local `HEAD`. |
| 3.2 Introducing commit | The committed candidate has no `Fixes`
trailer. The original submission names `552b7d131aa0`, and `git show`
confirms that exact commit added the selector. A path-limited log from
that commit to `HEAD` returned no intervening change to the Kconfig
file. |
| 3.3 Related history | `67d637516fa9` introduced the general VCAP KUnit
option before `552b7d131aa0` added the debugfs tests. Subsequent VCAP
test fixes touched implementation code. The candidate is standalone. |
| 3.4 Author | A path-limited author search through the candidate found
only this Microchip Ethernet commit by Karl Mehltretter. The local
`MAINTAINERS` file identifies reviewer Daniel Machon as a maintainer for
the VCAP path and acknowledger David Gow as a KUnit maintainer. [VCAP
maintainers](/home/sasha/linux-cve/MAINTAINERS:3210) · [KUnit
maintainers](/home/sasha/linux-cve/MAINTAINERS:14249) |
| 3.5 Prerequisites | The required build guards are present locally. The
upstream patch’s preimage and the local Kconfig file have the same Git
blob ID, `97f43fd4473f4fdfe288d30560cf5039f0c41273`. No prerequisite
patch or adaptation is needed. |

### Phase 4 — Mailing list investigation

| Record: step | Finding |
|---|---|
| 4.1 Submission and revisions | `b4 dig` matched the exact patch ID.
Its revision search returned one standalone v1. The four-message thread
contains the submission, Machon’s review, Gow’s acknowledgment, and the
networking patchwork notification. Neither reviewer requested changes,
objected, or nominated it for stable in that thread. [Original discussio
n](https://lore.kernel.org/all/20260917064736.77354-1-
kmehltretter@gmail.com/) |
| 4.2 Review | `b4 dig -w` confirmed that VCAP maintainers Steen
Hegelund and Daniel Machon, KUnit maintainers Brendan Higgins and David
Gow, networking maintainers, and the netdev, KUnit, and kselftest lists
received the patch. Machon and Gow replied with the endorsements
recorded in the commit. [Machon’s
review](https://lore.kernel.org/all/20260918065037.bs2mcha2laf5efg7@DEN-
DL-M70577.microsemi.net/) · [Gow’s acknowledgment](https://lore.kernel.o
rg/all/daa639e5-a5d8-47c5-9739-69d721052366@davidgow.net/) |
| 4.3 Report and testing | The submission also carried `Fixes:
552b7d131aa0` and `Assisted-by: LLM`. The author reported x86-64 LLVM
builds and QEMU runs on base `c9151088f167`. The general suites passed
with debugfs off and on. All four debugfs cases passed when enabled. The
archive search found no separate user bug report. The affected-user
count is unknown. [Author’s validation](https://lore.kernel.org/all/2026
0917064736.77354-1-kmehltretter@gmail.com/) |
| 4.4 Series | The author-and-subject archive search returned this
submission alone. The older eight-patch series in the symbol search
introduced the original tests in 2022. It is separate from this fix. |
| 4.5 Stable discussion | Searches of the stable archive by subject and
by both configuration symbols returned no matches. The verdict rests on
local behavior and patch applicability. |

### Phase 5 — Code semantics

| Record: step | Finding |
|---|---|
| 5.1 Functions | No function is added or modified. The changed entity
is the `VCAP_KUNIT_TEST` Kconfig symbol. |
| 5.2 Callers | The relevant consumers are Kbuild and two compile-time
includes. The test option builds `vcap_model_kunit.o` and includes the
general suites from `vcap_api.c`. The debugfs translation unit includes
its own tests under the same test option. [General test
include](/home/sasha/linux-
cve/drivers/net/ethernet/microchip/vcap/vcap_api.c:3622) · [Debugfs test
include](/home/sasha/linux-
cve/drivers/net/ethernet/microchip/vcap/vcap_api_debugfs.c:487) |
| 5.3 Callees | There are no changed runtime callees. Kbuild includes
`vcap_api.o` in the VCAP library and adds `vcap_api_debugfs.o` only for
`CONFIG_DEBUG_FS`. Local object inspection confirmed eight general suite
registrations and one separate debugfs suite. |
| 5.4 Reachability | The path starts at kernel configuration. With
built-in KUnit and VCAP, the builder can select the test directly or
obtain it through `KUNIT_ALL_TESTS`. The selector takes effect during
configuration, without a device probe, syscall, or packet. |
| 5.5 Similar patterns | The nearby Sparx5 and LAN966x Makefiles also
gate their VCAP debugfs objects on `CONFIG_DEBUG_FS`. KUnit’s own
debugfs reporting option already depends on `DEBUG_FS`. [KUnit debugfs
option](/home/sasha/linux-cve/lib/kunit/Kconfig:18) |

### Phase 6 — Applicability to the local tree

| Record: step | Finding |
|---|---|
| 6.1 Presence | `git describe --exact-match HEAD` returned `v7.3.6`,
consistent with the Makefile. The offending selector is at line 43 in
this checkout. [Local selector](/home/sasha/linux-
cve/drivers/net/ethernet/microchip/vcap/Kconfig:43) |
| 6.2 Backport difficulty | Clean apply. `git apply --check` succeeded
against the checkout. I then applied the exact diff to a temporary copy
of the local source and built the VCAP directory with debugfs disabled
and enabled. Both builds succeeded. |
| 6.3 Equivalent fix | The local Kconfig history contains no intervening
correction. The unpatched configuration test directly confirmed the
unwanted selection is still effective. |

### Phase 7 — Subsystem context

| Record: step | Finding |
|---|---|
| 7.1 Criticality | **PERIPHERAL** for this change. It originates in the
Microchip Ethernet VCAP test configuration. Its effect reaches the
global debugfs build option in kernels that enable those tests. |
| 7.2 Activity | The 20-entry VCAP directory history shows active
maintenance, including 2026 changes to rule handling and debugfs. The
specific Kconfig selector dates to 2022. |

### Phase 8 — Impact and risk

| Record: step | Finding |
|---|---|
| 8.1 Population | Configuration-specific. Affected builders want built-
in VCAP KUnit tests while omitting debugfs, with no other option
independently forcing it on. |
| 8.2 Trigger | Deterministic when that configuration is resolved. There
is no timing window or unprivileged runtime trigger for this Kconfig
change. |
| 8.3 Severity | **LOW** operational severity. The verified failure is
that the resulting kernel configuration includes a global facility the
builder explicitly disabled. The evidence establishes no crash,
corruption, security incident, or compiler failure. |
| 8.4 Risk and benefit | The benefit is concrete for that configuration.
A builder can omit debugfs and retain the eight general suites.
Regression risk is low. The only VCAP suite omitted in the tested off
configuration is the suite for the disabled feature. |

### Phase 9 — Stable decision

| Record: step | Finding |
|---|---|
| 9.1 Evidence | **For** — locally reproduced defect, exact preimage
match, one-line fix, two successful local builds, author-reported
runtime tests, and review from both affected subsystems. **Against** —
narrow population, low severity, and loss of implicit debugfs test
coverage for configurations that relied on it. **Unresolved** —
deployment prevalence and runtime results on this exact checkout. |
| 9.2 Rules | **1. Correct and tested — PASS.** Local configuration and
build results agree with the author’s QEMU results. **2. Real bug —
PASS.** The requested `n` becomes `y` before the fix. **3. Serious
failure — FAIL.** The established impact is configuration correctness.
**4. Small and contained — PASS.** One deletion in one file. **5. No new
feature or API — PASS.** The patch removes one reverse dependency. **6.
Applies locally — PASS.** Clean apply and successful targeted builds.
[Local stable rules](/home/sasha/linux-cve/Documentation/process/stable-
kernel-rules.rst:9) |
| 9.3 Exception | The applicable exception is a **Kconfig dependency
fix**. It restores a valid build choice and preserves general test
coverage. |
| 9.4 Decision | Include it for v7.3.6. The decisive evidence is that
the same requested configuration produces the intended kernel options
after the deletion, and both resulting VCAP build configurations work. |

### Verification

- **Phase 1** — Located the candidate by subject with a path-limited Git
  search. Compared the full commit message and trailers with the
  supplied text and read the local KUnit dependency rule.
- **Phase 2** — Inspected the complete upstream diff, Kconfig `select`
  semantics, and the `fs/debugfs/` and VCAP build rules.
- **Phase 3** — Ran line-limited blame, inspected the introducing
  commit, checked ancestry against v6.1, v6.2-rc1, and `HEAD`, searched
  path-limited file and author history, compared blob IDs, and checked
  maintainer entries.
- **Phase 4** — Ran `b4 dig` in match, revision, recipient, and mbox
  modes. Read all four messages. Direct web retrieval failed and direct
  archive search requests returned HTTP 403. `b4` recovered the thread,
  and `lei q --no-save` completed the general and stable archive
  searches.
- **Phase 5** — Semcode was unavailable. Used `git grep`, Kbuild rules,
  the C include guards, suite registrations, sibling Makefiles, and
  KUnit Kconfig to trace the build paths.
- **Phase 6** — Verified the release tag, checked patch applicability,
  and compared unpatched and patched configurations. Initial targeted
  build attempts exposed missing files in the temporary source export.
  After restoring those files from the same `HEAD`, both VCAP directory
  builds completed successfully. The reviewed checkout had no VCAP diff
  afterward.
- **Phase 7** — Read the Microchip maintainer entry and inspected the 20
  most recent VCAP directory commits.
- **Phase 8** — Checked generated `.config` values, archive members with
  `ar`, suite symbols with `nm`, and registration sections with
  `readelf`. Both patched builds contained the eight general suites.
  Only the debugfs-enabled build contained `vcap_api_debugfs.o` and its
  suite.
- **Phase 9** — Compared the evidence with the local stable rules and
  the requested Kconfig exception. Local verification covered
  configuration and targeted compilation. Runtime results are the
  submitter’s reported QEMU results. No local full-kernel boot or
  affected-user count was verified.

**YES**

 drivers/net/ethernet/microchip/vcap/Kconfig | 1 -
 1 file changed, 1 deletion(-)

diff --git a/drivers/net/ethernet/microchip/vcap/Kconfig b/drivers/net/ethernet/microchip/vcap/Kconfig
index 97f43fd4473f4..1af30a358a156 100644
--- a/drivers/net/ethernet/microchip/vcap/Kconfig
+++ b/drivers/net/ethernet/microchip/vcap/Kconfig
@@ -40,7 +40,6 @@ config VCAP_KUNIT_TEST
 	bool "KUnit test for VCAP library" if !KUNIT_ALL_TESTS
 	depends on KUNIT
 	depends on KUNIT=y && VCAP=y && y
-	select DEBUG_FS
 	default KUNIT_ALL_TESTS
 	help
 	  This builds unit tests for the VCAP library.
-- 
2.53.0

