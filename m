Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874813;
	b=cFLe3210JFqaW6sx3BQyhemXywfyVuWiFRBbr+aqic+o4dgTEaeIzgea+zfZkdR60h/U
	 g1htJM0bEuqv6Yp6yy4n4pxATq54YNuRN66umFWVleskBrEQ+0YZlI3k/5GFBzllmA//T
	 ERfh9Rpemk2zkGysOHpQuvx0W+QZFTc4wMY3E7MpfOJd0kWNqVQ6j01YViCO3qW0gckwt
	 JOVEyOemfl0/4gb9yvRpGCskBGT32XUN438TV+hanKJN7jkYn1kl6a86bAp79OqYXSvn3
	 Np4HdTLVV6ZJqQwT7ryh2dy4OC1ZX+Jz97kfwOS6yfHPqElKhmJJell53Hw5CZballw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874813;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=BBhiI6HG/EVgbrnlxWbVqekeU7Y7NBmb3nNjQxLllwI=;
	b=04ZLI7MudGcBTeoFkohBhi0EfRMsE2bYqiw6g1xMih5HWN3nOCXK/VRZ3o/mjXz6UjWJ
	 cjAtRBItl4b1UG/HEG1j4Wv7r0MAeg7zKtMRA9Ri++0cRVjD6FvJLYSm+UMB/IXKd93Zj
	 +9Ztsr4ZwwbsEz91Z8apTyRlXmRDitlnhp5y/byiP3BQp7/9v/BWKrlN8UWdZUEBBbtq1
	 PM9d3bBfHn7RmH09BaSuSjUNnbiQEVxsShruf0zweCW1pimdh84d10p680EwfgTyEVQpT
	 VEn3XpYa5KnI1Z/epGxp99G/K1k0fDbJpegUuw/DKip54F9k5zPseJ2mMQoLPTj/4QQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Y20/isBU";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 064DB60839C8;
	Mon, 21 Dec 2026 17:40:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Y20/isBU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8C1F01F000DA;
	Mon, 21 Dec 2026 17:40:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874812;
	bh=BBhiI6HG/EVgbrnlxWbVqekeU7Y7NBmb3nNjQxLllwI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Y20/isBUvgtjHjVANtxU9JnyZBdcIja7dk81gltRli/dMlGmaxrnuPmfEp5mQnjT8
	 K3RP6SYq/w+MgUbT4se1YQmrrLVhU82REsTvNuq+7N3C6lTEkTV9zy8ItFA027Jqp9
	 JmEsCQMkyQbgQkkkst4dk78PVRz3XjhSs2ipYLDz1uIZn8E0YNLmU5RFV5mYn2+3cO
	 NsePvE32k163D0JmDkVia7gtOLPXottOv4W7zYTAAHnC5yGKvltFAfWOQstHXcJDAC
	 syoeMxlYJFCtFezZZNh6V7pQlZG1VGNljLvwkEW89Uo3Gx8N5nGCG7QwzP5Tn4Z0k7
	 bvh1VR9Q6opOQ==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Thorsten Blum <blum@kernel.org>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	Sasha Levin <sashal@kernel.org>,
	tudor.ambarus@microchip.com,
	davem@davemloft.net,
	nicolas.ferre@microchip.com,
	alexandre.belloni@bootlin.com,
	claudiu.beznea@microchip.com,
	linux-crypto@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3] crypto: atmel-ecc - add support for atecc608a
Date: Mon, 21 Dec 2026 12:03:09 -0500
Message-ID: <20261221171316.1184659-874-sashal@kernel.org>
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

From: Thorsten Blum <blum@kernel.org>

[ Upstream commit 9e06d371730b841ad8fe79ebfccf0def9470201f ]

The driver already supports the ATECC508A and ATECC608B and uses only
commands shared by these devices.

Microchip documents the ATECC608B as a backwards-compatible, functional
drop-in replacement for the ATECC608A, with the same device structure
and command interface [1]. Therefore, add support for the ATECC608A.

ATECC608A hardware was not available for testing.

Signed-off-by: Thorsten Blum <blum@kernel.org>
Link: https://ww1.microchip.com/downloads/en/Appnotes/Migrating-from-the-ATECC608A-to-the-ATECC608B-DS40002237A.pdf [1]
Signed-off-by: Herbert Xu <herbert@gondor.apana.org.au>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

Backport `9e06d371730b` to the checked-out **Linux v7.3.6** tree. The
patch adds the two identifiers needed for an ATECC608A to match the
existing driver. It applies cleanly, and a before-and-after build
verified that it adds only the expected module aliases. The remaining
uncertainty is whether probe and ECDH succeed on physical ATECC608A
hardware.

### Phase 1 — Commit message

| Step | Record: |
|---|---|
| 1.1 | Subsystem `crypto: atmel-ecc`. Action `add`. The stated intent
is to recognize the ATECC608A in the existing ECC driver. |
| 1.2 | The complete trailers are `Signed-off-by: Thorsten Blum
<blum@kernel.org>`, `Link:
https://ww1.microchip.com/downloads/en/Appnotes/Migrating-from-the-
ATECC608A-to-the-ATECC608B-DS40002237A.pdf [1]`, and `Signed-off-by:
Herbert Xu <herbert@gondor.apana.org.au>`. There are no `Fixes`,
`Reported-by`, `Tested-by`, `Reviewed-by`, `Acked-by`, or `Cc` trailers.
|
| 1.3 | The author identifies a missing device match and cites the
shared command interface. The message gives no affected kernel version,
crash, or user report. It explicitly says ATECC608A hardware was
unavailable for testing. [Original
submission](https://lore.kernel.org/linux-
crypto/20260830220151.21469-4-blum@kernel.org/) |
| 1.4 | The subject describes the change accurately. Its standalone
value is enabling a device ID, an express category in the local stable
rules. [Stable rules](/home/sasha/linux-
cve/Documentation/process/stable-kernel-rules.rst:15) |

### Phase 2 — Diff

| Step | Record: |
|---|---|
| 2.1 | `drivers/crypto/atmel-ecc.c`, **+2/−0**. Two static tables
change. No function changes. `atmel_ecc_remove()` appears only as diff
context. |
| 2.2 | The OF table gains `atmel,atecc608a`, and the I²C ID table gains
`atecc608a`. Before the change, each table listed only the 508A and
608B. Afterward, an A-only device description can match during normal
driver binding. [Local match tables](/home/sasha/linux-
cve/drivers/crypto/atmel-ecc.c:349) |
| 2.3 | The mechanism is missing hardware identification. Neither new
entry supplies model-specific data. Both lead to the existing probe and
P-256 ECDH implementation. |
| 2.4 | The change is surgical. Comparing generated aliases before and
after confirmed that both existing models keep their aliases. The
residual risk is hardware behavior on the newly matched model. |

### Phase 3 — Git history

| Step | Record: |
|---|---|
| 3.1 | Blame and release-boundary checks trace the original 508A driver
and tables to `11105693fa05`, first released in v4.14. `b668edaf8dcc`
added the 608B in v7.2. Later commits `8e4e40b0d03a` and `59f61b242400`
explain the current table formatting. The missing 608A entry is a
longstanding support gap. |
| 3.2 | No `Fixes` target to follow. The related 608B commit is an
ancestor of local `HEAD`. Its message records successful hardware
binding, sanity checks, key generation, and shared-secret computation
**on the 608B**. |
| 3.3 | The recent file history includes ECDH error handling and
cleanup. The submitted series has two patches. Its companion,
`e619f9b99148`, changes only `Documentation/devicetree/bindings/trivial-
devices.yaml`. |
| 3.4 | The local `MAINTAINERS` file lists author Thorsten Blum as the
Microchip ECC driver maintainer. He also authored the 608B enablement
and subsequent changes to this driver. Herbert Xu is a listed Crypto API
maintainer. [ECC maintainership](/home/sasha/linux-
cve/MAINTAINERS:17733) · [Crypto API maintainership](/home/sasha/linux-
cve/MAINTAINERS:6961) |
| 3.5 | No runtime prerequisite is missing. The local driver blob,
`075f38a67935`, is identical to the candidate’s parent. The companion
schema entry documents the compatible for DT validation and is
independent of driver compilation and matching. |

### Phase 4 — Mailing list and vendor evidence

| Step | Record: |
|---|---|
| 4.1 | `b4 dig` matched patch 2/2 by exact patch ID. `b4 dig -a` found
v1 only. Herbert Xu acknowledged applying the upstream series. An
automated review raised a pre-existing removal-path concern. The diff
confirms that the candidate does not modify that path. The retrieved
thread contains no NAK or stable nomination. [Patch
thread](https://lore.kernel.org/linux-
crypto/20260830220151.21469-4-blum@kernel.org/) |
| 4.2 | `b4 dig -w` confirmed that Herbert Xu, David S. Miller, DT
maintainers, and the `linux-crypto`, `devicetree`, `linux-kernel`, and
`linux-arm-kernel` lists were included. Conor Dooley’s acknowledgement
applies specifically to the **binding** patch. [Binding
acknowledgement](https://lore.kernel.org/all/20260831-irritably-
bacteria-e3ddad58fd80@spud/) |
| 4.3 | The linked document is a Microchip migration note. It confirms
shared device structure, commands, and command modes. It also documents
a 608A-specific erratum involving an **idle** device on a shared I²C bus
at **300 kHz or below**. The driver sends **Sleep** after a successful
transaction. No 608A test result or affected-user count appeared in the
submission thread. [Microchip AN2237,
§§1–2](https://ww1.microchip.com/downloads/en/Appnotes/Migrating-from-
the-ATECC608A-to-the-ATECC608B-DS40002237A.pdf) · [Driver transaction
path](/home/sasha/linux-cve/drivers/crypto/atmel-i2c.c:240) |
| 4.4 | Patch 1/2 adds the 608A compatible to the schema. Patch 2/2 adds
the runtime matches. The driver change can be backported independently.
[Companion submission](https://lore.kernel.org/all/20260830220151.21469-
3-blum@kernel.org/) |
| 4.5 | Targeted stable-archive searches returned no matching 608A
discussion. No stable-specific endorsement or objection was verified. |

### Phase 5 — Code semantics

| Step | Record: |
|---|---|
| 5.1 | No functions are added or modified. The two changed objects are
`atmel_ecc_dt_ids` and `atmel_ecc_id`. |
| 5.2 | `atmel_ecc_driver` references them through `.of_match_table` and
`.id_table`. The I²C core consults those tables in `i2c_device_match()`
and dispatches a successful match through `i2c_device_probe()`. [Driver
registration](/home/sasha/linux-cve/drivers/crypto/atmel-ecc.c:363) ·
[I²C matching](/home/sasha/linux-cve/drivers/i2c/i2c-core-base.c:140) |
| 5.3 | `atmel_ecc_probe()` calls `atmel_i2c_probe()`, which checks the
adapter and reads the device configuration to verify the lock state. On
success the ECC driver registers its existing `ecdh-nist-p256`
implementation. The hardware paths use the existing GenKey and ECDH
commands. [ECC probe](/home/sasha/linux-cve/drivers/crypto/atmel-
ecc.c:293) · [Device sanity check](/home/sasha/linux-
cve/drivers/crypto/atmel-i2c.c:318) |
| 5.4 | The normal path is adapter enumeration → I²C client registration
→ bus match → driver probe. Administrative client creation through I²C
sysfs also reaches matching. Its `new_device` attribute is owner-write-
only by default. No unprivileged action is required for firmware-
enumerated hardware to encounter the missing match. [OF
enumeration](/home/sasha/linux-cve/drivers/i2c/i2c-core-of.c:64) ·
[Sysfs client creation](/home/sasha/linux-cve/drivers/i2c/i2c-core-
base.c:1265) |
| 5.5 | The 608B enablement used the same two-table change. The
neighboring `atmel-sha204a` driver also uses paired OF and I²C tables. |

### Phase 6 — Applicability to the checkout

| Step | Record: |
|---|---|
| 6.1 | `git describe HEAD` returned **v7.3.6**, commit `1a0388846138`.
The Makefile independently reports `7.3.6`. Both local match tables lack
the A identifier. |
| 6.2 | **Clean apply.** `git apply --check --index` succeeded. Applying
the patch to a temporary copy of the local driver produced blob
`0904bb47fd0a`, exactly matching the upstream result. |
| 6.3 | The local tables and path-limited history show no equivalent
runtime match. The companion schema entry is also absent from this
checkout. |

### Phase 7 — Subsystem context

| Step | Record: |
|---|---|
| 7.1 | **PERIPHERAL** by impact scope. This is the Microchip I²C ECC
accelerator under `drivers/crypto`. `CONFIG_CRYPTO_DEV_ATMEL_ECC`
depends on I²C and selects ECDH and the Atmel I²C helper. [Driver
Kconfig](/home/sasha/linux-cve/drivers/crypto/Kconfig:468) |
| 7.2 | The path-limited 20-commit logs show active maintenance in both
`drivers/crypto` and this driver, including registration, error-
handling, and ECDH fixes. |

### Phase 8 — Impact and risk

| Step | Record: |
|---|---|
| 8.1 | The beneficiaries are systems with the driver enabled and an I²C
ATECC608A identified by its own compatible or device name. |
| 8.2 | The omission is deterministic. An A-only description misses both
existing tables whenever matching runs. The trigger requires neither a
race nor unusual load. Deployment frequency is unverified. |
| 8.3 | **MEDIUM** for affected hardware. The missing match prevents the
named device from reaching this driver’s probe and supplying its
hardware ECDH implementation. The candidate makes no crash, corruption,
or security-fix claim. |
| 8.4 | The benefit is direct for those systems. Regression risk is low
because the change adds exact IDs and preserves the existing aliases and
command paths. Physical 608A operation remains the material testing gap.
|

### Phase 9 — Synthesis

| Step | Record: |
|---|---|
| 9.1 | **For backporting:** both IDs are missing locally, the patch
applies exactly, the aliases were verified, and Microchip documents
command compatibility. **Against:** there is no physical 608A test, and
the vendor documents a model-specific I²C erratum. **Unresolved:**
actual probe and ECDH results on the A, including on boards subject to
that erratum. |
| 9.2 | The six stable criteria are assessed below. |
| 9.3 | **Exception applies:** new device IDs in an existing driver. The
local rules expressly allow this as an independent ground for inclusion.
[Stable rules](/home/sasha/linux-cve/Documentation/process/stable-
kernel-rules.rst:15) |
| 9.4 | The two-line match-table change qualifies for this checkout. The
software test directly covers the changed behavior, and the hardware
limitation remains explicit. |

| Stable criterion | Assessment |
|---|---|
| 1. Obviously correct and tested | **PASS for device matching.** The
patched object compiled, and before-and-after alias tests distinguished
the 608A correctly. Hardware probe and ECDH remain unverified. |
| 2. Real user-facing bug or device ID | **PASS.** A correctly named
device gains a match under the explicit device-ID rule. |
| 3. Important crash, security, corruption, or deadlock fix | **FAIL.**
The demonstrated impact is hardware availability. The device-ID
exception applies independently. |
| 4. Small and contained | **PASS.** One file, two insertions, no
executable code changed. |
| 5. No new feature or API beyond the allowed ID addition | **PASS.**
The new entries select the existing driver and algorithm. |
| 6. Applies to the local tree | **PASS.** The apply check succeeded and
the patched file matched the upstream blob. |

### Verification

- **Phase 1.** Located the exact subject in path-limited upstream
  history and read the complete commit body and trailers with `git
  show`.
- **Phase 2.** Inspected the patch, numstat, hunk context, local table
  declarations, and driver registration. Confirmed two insertions and no
  function changes.
- **Phase 3.** Ran line-limited blame, path-limited file and author
  histories, targeted commit searches, `git show` on the driver and 608B
  introductions, release-boundary ancestry checks, and a `MAINTAINERS`
  lookup. Compared the local and upstream preimage hashes.
- **Phase 4.** Ran `b4 dig -c` and its `-a`, `-w`, and `-m` forms. Read
  all five messages in the retrieved mailbox and the vendor PDF. Direct
  Lore HTML retrieval was blocked, but `b4` recovered the thread. The
  stable-list 608A queries returned no-match responses. Archive coverage
  beyond those searches is unverified.
- **Phase 5.** Semcode was unavailable. Used source searches and
  function-body inspection to trace enumeration, both matching paths,
  probe, lock checks, crypto registration, command construction, and
  Sleep. Checked the sysfs attribute mode and sibling driver tables.
- **Phase 6.** Verified the tag, SHA, Makefile version, exact preimage,
  clean indexed apply check, patched blob, and absence of an equivalent
  local change.
- **Phase 7.** Checked Kconfig, the driver Makefile, maintainership
  entries, and the latest 20 path-limited history entries.
- **Phase 8.** Compiled baseline and patched driver objects in temporary
  directories against the prepared v7.3.6 tree. `modpost` generated
  exactly one additional I²C alias and two OF alias forms. Matching
  checks passed for the 608A, both existing IDs, and an unrelated
  negative control. The checkout lacks `Module.symvers`, so this
  verified object compilation and alias generation only. No module load
  or hardware test was performed.
- **Phase 9.** Compared those results with the checked-out stable rules,
  including the explicit device-ID provision. The decision is limited to
  v7.3.6.

**YES**

 drivers/crypto/atmel-ecc.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/crypto/atmel-ecc.c b/drivers/crypto/atmel-ecc.c
index 075f38a67935c..0904bb47fd0a9 100644
--- a/drivers/crypto/atmel-ecc.c
+++ b/drivers/crypto/atmel-ecc.c
@@ -348,6 +348,7 @@ static void atmel_ecc_remove(struct i2c_client *client)
 
 static const struct of_device_id atmel_ecc_dt_ids[] = {
 	{ .compatible = "atmel,atecc508a", },
+	{ .compatible = "atmel,atecc608a", },
 	{ .compatible = "atmel,atecc608b", },
 	{ }
 };
@@ -355,6 +356,7 @@ MODULE_DEVICE_TABLE(of, atmel_ecc_dt_ids);
 
 static const struct i2c_device_id atmel_ecc_id[] = {
 	{ .name = "atecc508a" },
+	{ .name = "atecc608a" },
 	{ .name = "atecc608b" },
 	{ }
 };
-- 
2.53.0

