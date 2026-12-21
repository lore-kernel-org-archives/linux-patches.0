Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797875437;
	b=lQvOLVeCLJuWJfRLpv89cnrg9uI6YgjYNTv17NSt3WCXw6riau/bQzzuGofGiocNLt1W
	 7o+8/su6BL5QD2Dt2cMoPMx+f48Hdrx4n2f+KgcFl8BdRZJxZ3z0ZrpEk/Tg5N3YsPjN4
	 C8hiDd+UuiEhh/m1eYnsK1GGQ+T3LKa14+8e215WfrYL7yECpOjo0YfkCSzBcq8yypVmB
	 BT606RCrsT7zTyNSeiSZMCh99eyh0PHFDHV1pvBwFpz7lfFvJARwjlzVvYul+dkAMjbmH
	 efRcy6K2h75PIYONL4iUMNW8lbS48bQm7evDnHgW1edXEHnoxZGAYJBIrp0/QWixHWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797875437;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:X-stable:
	 X-Patchwork-Hint:X-stable-base:Content-Transfer-Encoding;
	bh=wNaqlQCT7mcNxbMQ8PBxqCEDGorY1hsEmVl3T2NFWuc=;
	b=oVzohwQ53aCuil9M33IvVL9Kb/VjuTiuRdknEoAh1/hHhslr8GijGRlxunSqSUv8Ip5J
	 K6QNfLlCi5MB0rf23UVdLGTzP4+YWtrkKbNOzpUBdG2jhdB4DJzzsLodIcZxCQjXfdmGr
	 /vt/wxHK+a6TGrKAix1xJUi3kOFNu53Lk0gHddVWE3ThEyFqBuwEsdRodmLwV9kxpL9sG
	 wan2Hbc8aj1I1T60SDNgjTIlmIXgob13LHcTWMTKkcG9ZwGH+n7w+Xt8KSu+bt2VAqj6j
	 upWUAGN8G77RaacWDJDgfVVAA/ZKqLLGA2cu/zDpIGJsWm4UJ76MoNMGPqWOhhEIhog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Mke/RhiI";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F39960DBC49;
	Mon, 21 Dec 2026 17:50:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Mke/RhiI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 036871F000DD;
	Mon, 21 Dec 2026 17:50:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797875437;
	bh=wNaqlQCT7mcNxbMQ8PBxqCEDGorY1hsEmVl3T2NFWuc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Mke/RhiIUJ6XaXk1rnzcawEnBc41RgQq7qv7DRnQtALRtV54GpvSO2MBHR+lQE/5f
	 udl1dT0J67ByHAdb2FJ4KZxOsuQ87pJoNwj0HFC+zdkEoH9fQXjEYyoaykGRCyxnoR
	 t0DeU1hg8jJpE59lK/pFlGYtNrwoeEIX9ymgxYXkC0c6F6T1PhUQjJ2qqEyFeyOA0m
	 lbbDD9eulS8937mUUsmjoS0cAq2PaVCkkqHcKrUa6IV6rqVKR2jWKzq8ATOEHlZ5kx
	 +rye7kQFXeIrzevWwnWLetNohL3HZHSr72EvGSH//2pIrVXr+bgdIJoxD3kS0CAzXk
	 kCK4PkJx/FORA==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Jeff Johnson <jeff.johnson@oss.qualcomm.com>,
	Guenter Roeck <linux@roeck-us.net>,
	Thomas Bogendoerfer <tsbogend@alpha.franken.de>,
	Sasha Levin <sashal@kernel.org>,
	paulburton@kernel.org,
	linux-mips@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.1] MIPS: generic: Remove undefined image 'ramdisk'
Date: Mon, 21 Dec 2026 12:08:55 -0500
Message-ID: <20261221171316.1184659-1220-sashal@kernel.org>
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

From: Jeff Johnson <jeff.johnson@oss.qualcomm.com>

[ Upstream commit a799df8824dd0cb850b0775a6b8e0177d1c95fc2 ]

As originally reported by Guenter Roeck [1] and subsequently confirmed by
me [2], a MIPS allmodconfig build can fail with:

Error: configuration 'pcb110' references undefined image 'ramdisk' in property 'ramdisk'
make[3]: *** [../arch/mips/boot/Makefile:173: arch/mips/boot/vmlinux.gz.itb] Error 1
make[2]: *** [../arch/mips/Makefile:403: vmlinux.gz.itb] Error 2

Or with:

Error: configuration 'pcb105' references undefined image 'ramdisk' in property 'ramdisk'
make[3]: *** [../arch/mips/boot/Makefile:173: arch/mips/boot/vmlinux.gz.itb] Error 1
make[2]: *** [../arch/mips/Makefile:403: vmlinux.gz.itb] Error 2

Guenter's original report made the observation that this was triggered by
an operating system update since he saw the same errors appear on
previously working kernels after the update.

I prompted an LLM with the information available and it provided the
following additional information:

This is not a kernel bug — it's a mkimage behavior change in u-boot-tools.
Your system recently received an upgrade from u-boot-tools 2024.01 =>
2025.10 (Ubuntu 24.04 noble-security), which included two upstream commits
from June 2025:

- tools: mkimage: validate image references in FIT configurations (commit 7a8b25a)
- tools: mkimage: propagate error codes from fit_handle_file() (commit 21705d3)

These commits made mkimage strictly validate that every image name
referenced in a configurations node actually exists in the images section.
Previously it silently ignored undefined references, now it errors out.

The offending files in the kernel are arch/mips/generic/board-jaguar2.its.S
and arch/mips/generic/board-serval.its.S — their configurations reference
ramdisk = "ramdisk" but no ramdisk image node is ever defined anywhere in the
FIT source. This was always technically wrong; the new u-boot-tools 2025.10
just enforces it.

To fix the issue, remove the stale ramdisk references from both ITS files.

Assisted-by: LLM
Reported-by: Guenter Roeck <linux@roeck-us.net>
Link: https://lore.kernel.org/all/f817c158-412b-4fd1-9941-9c2ff421b91a@roeck-us.net/ # [1]
Reported-by: Jeff Johnson <jeff.johnson@oss.qualcomm.com>
Link: https://lore.kernel.org/all/7eca1c7f-52d5-43bc-afcb-1f6ac198e391@oss.qualcomm.com/ # [2]
Signed-off-by: Jeff Johnson <jeff.johnson@oss.qualcomm.com>
Tested-by: Guenter Roeck <linux@roeck-us.net>
Signed-off-by: Thomas Bogendoerfer <tsbogend@alpha.franken.de>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

Backport `a799df8824dd` to the checked-out **Linux v7.3.6** tree. With
this tree’s MIPS `allmodconfig` board selections, Ubuntu’s `mkimage
2025.10` rejected the FIT before the patch and generated it after the
patch. The test used all ten board device trees compiled from this
checkout and a stand-in compressed kernel payload. The upstream patch
applies without adjustment.

### Phase 1 — Commit message

| Step | Record: |
|---|---|
| 1.1 Subject | `MIPS: generic:` is the subsystem prefix. The verb is
`Remove`. The stated intent is to remove references to an undefined
ramdisk image. |
| 1.2 Tags | `Assisted-by: LLM`. `Reported-by:` Guenter Roeck
`<linux@roeck-us.net>` and Jeff Johnson
`<jeff.johnson@oss.qualcomm.com>`. `Tested-by:` Guenter Roeck. `Signed-
off-by:` Jeff Johnson and Thomas Bogendoerfer
`<tsbogend@alpha.franken.de>`. The two `Link:` trailers point to
[Roeck’s report](https://lore.kernel.org/all/f817c158-412b-4fd1-9941-
9c2ff421b91a@roeck-us.net/) and [Johnson’s
confirmation](https://lore.kernel.org/all/7eca1c7f-52d5-43bc-
afcb-1f6ac198e391@oss.qualcomm.com/). There are no `Fixes:`, `Cc:
stable`, `Reviewed-by:`, or `Acked-by:` trailers. |
| 1.3 Body | The reported symptom is a failed `vmlinux.gz.itb` build.
`mkimage` identifies either `pcb110` or `pcb105` as referencing an
undefined `ramdisk`. Roeck observed the failure after an Ubuntu update
on previously working kernel sources. The body attributes it to stricter
host-tool validation. |
| 1.4 Hidden fix | This is an explicit build fix. Removing a property
lets the image-packaging command complete, as the before-and-after test
confirmed. |

### Phase 2 — Diff analysis

| Step | Record: |
|---|---|
| 2.1 Inventory | [board-jaguar2.its.S](/home/sasha/linux-
cve/arch/mips/generic/board-jaguar2.its.S:31) has two deletions. [board-
serval.its.S](/home/sasha/linux-cve/arch/mips/generic/board-
serval.its.S:21) has one. There are no additions or modified functions.
|
| 2.2 Hunks | The Jaguar2 hunk removes `ramdisk = "ramdisk"` from PCB110
and PCB111. The Serval hunk removes it from PCB105. Each configuration
retains its kernel and board-specific device-tree reference. Both hunks
affect normal image generation. |
| 2.3 Mechanism | The three properties name `/images/ramdisk`, which
does not exist. `mkimage` validates the configurations while packaging
the FIT, so one dangling reference can prevent generation of the entire
multi-board image. |
| 2.4 Quality | The deletions match the image contents exactly.
Inspection of the resulting FIT confirmed that the kernel and device-
tree references resolve for all three configurations. Regression risk is
very low. |

### Phase 3 — Git history

| Step | Record: |
|---|---|
| 3.1 Blame | Gregory Clement introduced the Jaguar2 references in
`f84778f7d8c3` and the Serval reference in `fe0052018a84`. Both commits
entered mainline in the v5.11 merge window and are ancestors of local
`HEAD`. |
| 3.2 Introducing commits | There is no `Fixes:` target. Inspection of
the two commits identified by blame confirmed that each added the
dangling reference with the original board description. |
| 3.3 File history | The only subsequent change to these files in local
history was `e607ff630c60`, which renamed FIT nodes to avoid unit
addresses. It updated the kernel and FDT references and left all three
ramdisk references in place. |
| 3.4 Author | Johnson has prior MIPS contributions, including
`2c716cf17ede` and `f5e9d56199f7`. The local `MAINTAINERS` entry names
Thomas Bogendoerfer as MIPS maintainer. He signed the commit and
acknowledged applying it in the thread. |
| 3.5 Dependencies | The patch is standalone. It only deletes
properties, and both local files are byte-identical to the upstream
patch’s preimages. The cited U-Boot commits explain the host behavior.
They are not kernel backport prerequisites. |

### Phase 4 — Mailing lists and external evidence

| Step | Record: |
|---|---|
| 4.1 Submission and review | `b4 dig` matched the exact patch ID. It
found one revision, v1, dated September 22, 2026. Roeck replied with his
test result, and Bogendoerfer applied the patch to `mips-next`. The
retrieved thread contains no objection, change request, or stable
nomination. [Original thread](https://lore.kernel.org/all/20260922-mips-
ramdisk-fix-v1-1-959d163c2445@oss.qualcomm.com/) |
| 4.2 Recipients | `b4 dig -w` identified Johnson, Paul Burton,
Bogendoerfer, Roeck, `linux-mips`, and `linux-kernel`. Roeck’s reply
supplies the independent test evidence. [Test reply](https://lore.kernel
.org/all/7ca39d09-3fda-4a13-b3b6-34a88cd3d8b8@roeck-us.net/) |
| 4.3 Reports | Roeck logged the PCB110 diagnostic and later said he had
stopped building MIPS `allmodconfig` because of it. Johnson
independently confirmed the build failure after an Ubuntu update. These
establish two affected builders. The exact package transition on their
machines is unverified. [Original report](https://lore.kernel.org/all/f8
17c158-412b-4fd1-9941-9c2ff421b91a@roeck-us.net/) ·
[Confirmation](https://lore.kernel.org/all/7eca1c7f-52d5-43bc-
afcb-1f6ac198e391@oss.qualcomm.com/) |
| 4.4 Series | The kernel submission was a single patch. The two cited
U-Boot diffs independently confirm that `mkimage` gained a lookup of
referenced image names and that `fit_handle_file()` propagates its
error. [U-Boot validation change](https://github.com/u-boot/u-
boot/commit/7a8b25a771f069819eab6134fd1c4df520ebc9ca) · [Error
propagation change](https://github.com/u-boot/u-
boot/commit/21705d39144a51a50c0206c74588c6e9e4018e7a) |
| 4.5 Stable discussion | Focused stable-list searches found the older
node-renaming discussion. They did not turn up a nomination or technical
objection for this fix. The archive search was not exhaustive. |

### Phase 5 — Code semantics and reachability

| Step | Record: |
|---|---|
| 5.1 Functions | No function changes. The affected objects are three
declarative FIT configuration nodes. |
| 5.2 Callers | The MIPS platform rules select each board fragment
through `CONFIG_FIT_IMAGE_FDT_JAGUAR2` or `CONFIG_FIT_IMAGE_FDT_SERVAL`.
The generated local `allmodconfig` enables both. [Platform
rules](/home/sasha/linux-cve/arch/mips/generic/Platform:16) |
| 5.3 Callees | The MIPS boot Makefile concatenates the selected
fragments, preprocesses them, and invokes `scripts/mkuboot.sh`, which
runs the host `mkimage`. [FIT build rules](/home/sasha/linux-
cve/arch/mips/boot/Makefile:115) · [Host-tool
wrapper](/home/sasha/linux-cve/scripts/mkuboot.sh:8) |
| 5.4 Reachability | The generic MIPS default build requests
`vmlinux.gz.itb`. A user running that build reaches the failure during
packaging, before any board boots. [Default target](/home/sasha/linux-
cve/arch/mips/generic/Platform:16) · [Target
dispatch](/home/sasha/linux-cve/arch/mips/Makefile:401) |
| 5.5 Siblings | Searching every generic MIPS `.its.S` file found
exactly these three `ramdisk` occurrences. Ocelot and Luton already
describe kernel-and-FDT configurations without that property. |

### Phase 6 — Applicability to the checkout

| Step | Record: |
|---|---|
| 6.1 Local defect | `git describe HEAD` returned `v7.3.6`, at
`1a0388846138`. The offending properties are at Jaguar2 lines 31 and 37
and Serval line 21. All three are present in `HEAD`. |
| 6.2 Backport difficulty | **Clean apply.** `git apply --check
--verbose` accepted both hunks. The local blobs match the candidate’s
parent, and the exact diff was applied to scratch copies for testing. |
| 6.3 Equivalent fix | The path-limited history showed no equivalent
correction. The pre-patch packaging failure independently confirmed that
the defect remains observable in this checkout. |

### Phase 7 — Subsystem context

| Step | Record: |
|---|---|
| 7.1 Criticality | **PERIPHERAL**, architecture- and configuration-
specific. The impact extends to anyone building a generic MIPS FIT
containing either board fragment, including builders without the
hardware. |
| 7.2 Activity | The recent `arch/mips` history contains active fixes.
The two affected descriptions have had no local changes since the 2021
node rename. |

### Phase 8 — Impact and risk

| Step | Record: |
|---|---|
| 8.1 Population | Generic MIPS image builders selecting Jaguar2 or
Serval, including MIPS `allmodconfig` builders. |
| 8.2 Trigger | An ordinary user can trigger the failure by packaging
either fragment with a validating `mkimage`. In the local test it
occurred with Jaguar2 alone, Serval alone, and both together. |
| 8.3 Severity | **HIGH for affected builds.** The requested boot-image
target fails, and one reporter dropped that build from testing. The
demonstrated failure is at build time. |
| 8.4 Benefit versus risk | High benefit for affected builders and very
low regression risk. The strict tool produced the patched image with all
eight selected board fragments. The older tool also accepted the patched
Jaguar2 and Serval descriptions. |

### Phase 9 — Synthesis and stable rules

**9.1 Record:** The evidence for backporting is a locally reproduced
build failure, two reporters, independent testing, a three-line
correction, and a clean application to v7.3.6. The limiting factor is
the configuration-specific reach. The local test exercised FIT packaging
with a stand-in kernel payload. A full kernel build, hardware boot, and
the reporters’ individual package histories remain unverified.

**9.2 Record:** The checkout’s stable rules explicitly include real
build errors. [Stable kernel rules](/home/sasha/linux-
cve/Documentation/process/stable-kernel-rules.rst:8)

| Criterion | Result | Evidence |
|---|---|---|
| Correct and tested | PASS | Reporter’s `Tested-by`, local before-and-
after packaging, and inspection of the resulting FIT. |
| Real user-affecting bug | PASS | Two builder reports and a matching
local failure. |
| Important issue | PASS | The affected build cannot generate its
requested boot image. |
| Small and contained | PASS | Three deletions across two board
descriptions. |
| No new feature or API | PASS | The diff removes three references to an
absent image. |
| Applies to this tree | PASS | Identical preimages and successful `git
apply --check`. |

**9.3 Record:** The build-fix exception applies.

**9.4 Record:** The exact upstream change restores FIT generation for
the checked-out tree without prerequisites or backport adjustments.

### Verification

| Phase | Actions and results |
|---|---|
| 1 | Read the upstream Git object, full message, and trailers. Matched
the subject, two reports, two links, test attribution, and sign-offs to
the supplied candidate. |
| 2 | Inspected `git show`, `--numstat`, both board files, and the
common FIT template. Counted zero additions and three deletions. `git
diff --check` passed. |
| 3 | Blamed all three lines, opened both introducing diffs, and checked
ancestry against v5.10, v5.11-rc1, v5.11, and `HEAD`. Examined path-
limited file and author history and the MIPS `MAINTAINERS` entry. |
| 4 | Ran `b4 dig` in default, `-a`, `-w`, and `-m` modes. Read the
patch thread and both linked reports through `b4` and `lei` after direct
web fetches failed. A broad stable search timed out. Narrower subject
and diagnostic searches completed. Checked both U-Boot diffs through the
upstream repository API and Ubuntu publication records through
Launchpad. |
| 5 | Traced Kconfig, the platform fragment list, MIPS target dispatch,
FIT recipes, and the host-tool wrapper. Searched all generic MIPS FIT
templates for sibling references. |
| 6 | Checked the release and commit ID, compared both `HEAD` blobs with
the upstream parent, inspected local history, and dry-ran the exact
patch. Both files applied cleanly. |
| 7 | Examined the last 20 path-limited commits for `arch/mips` and
`arch/mips/generic`, plus the separate history of the two board files. |
| 8 | The out-of-tree configuration command encountered existing build
artifacts in the checkout. Running the checkout’s Kconfig frontend in
scratch with the MIPS Clang assembler flags generated `allmodconfig`
successfully. Compiled all ten selected DTBs. With all eight board
fragments, `mkimage 2025.10` exited **1 before** and **0 after**.
Separate Jaguar2 and Serval runs reproduced PCB110 and PCB105
respectively. `mkimage 2025.01` accepted the individual and combined
board cases before and after. `fdtget` confirmed that all three patched
configurations resolve their kernel and FDT references. |
| 9 | Compared those results with the local stable rules. The test
establishes the packaging fix directly. Full-kernel compilation,
hardware boot, and the reporters’ exact upgrade paths were outside the
verified result. |

**YES**

 arch/mips/generic/board-jaguar2.its.S | 2 --
 arch/mips/generic/board-serval.its.S  | 1 -
 2 files changed, 3 deletions(-)

diff --git a/arch/mips/generic/board-jaguar2.its.S b/arch/mips/generic/board-jaguar2.its.S
index c2b8d479b26cd..a91a06f1254fa 100644
--- a/arch/mips/generic/board-jaguar2.its.S
+++ b/arch/mips/generic/board-jaguar2.its.S
@@ -28,13 +28,11 @@
 			description = "Jaguar2 Linux kernel";
 			kernel = "kernel";
 			fdt = "fdt-jaguar2_pcb110";
-			ramdisk = "ramdisk";
 		};
 		pcb111 {
 			description = "Jaguar2 Linux kernel";
 			kernel = "kernel";
 			fdt = "fdt-jaguar2_pcb111";
-			ramdisk = "ramdisk";
 		};
 	};
 };
diff --git a/arch/mips/generic/board-serval.its.S b/arch/mips/generic/board-serval.its.S
index dde833efe980a..3b89e208d29aa 100644
--- a/arch/mips/generic/board-serval.its.S
+++ b/arch/mips/generic/board-serval.its.S
@@ -18,7 +18,6 @@
 			description = "Serval Linux kernel";
 			kernel = "kernel";
 			fdt = "fdt-serval_pcb105";
-			ramdisk = "ramdisk";
 		};
 	};
 };
-- 
2.53.0

