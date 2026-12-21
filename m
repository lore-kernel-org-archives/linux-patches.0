Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797875095;
	b=pDFwZ9ip+F6LnfNnZCmPZwzyLq7JjA79QgOeqeKP3jnoSKfG01pOgaJy0ZzEu3CVCTqR
	 keelOYQhcS4E1SWAe+xVujdp4831pqGnLaCyCiLRaiM9uQWZ7u9rUqo/ih7KB5u5vWsks
	 wj7rptBk+7IyVOvwdP3CDt8uorN+bhEv/LD+xHNFEXjUCm9ShF8t6ELlzRcd++Io1AG8l
	 +GZv+BR4dwOsnplVkr1LJEcBVHi4gAfVmDgwc0kj8kobYbZ/iv8xsJ17U5hPBNdsJy17Z
	 HW02OuMaxmZ8mIoeU13yn5irDYem22jVsn3uvzTI9MOSo3bZ3jVFUOcHxTud6SlmUMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797875095;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=rZBuy8qk8Mhd2O+DMKPj3xgXKFInBilZ/DMmwkpakws=;
	b=5SPVl2dgQrKxLU1HgavjMbkgxRIZTqEgUG+u0XqdLGYBMXpeIVk09w2HDMH0x26+DQy/
	 eM5c6wM/fTj3hDfAv/TmSHXEMsHuLrQfcZtx0UhXbigtzbeVwZLa3XvMVYprMmi16GvKL
	 u+AcfStim5JsYKlsxr5wD4wo6ibU4cFlQLGHP/t5w4GEr5ooKjB0hiFoT9PjWppWnPTU1
	 fOITt8HZDQ0uVlrl6sWLLItkV6k6XddoBc+o4KYfjzcpk+TXfHGFxB4YeUWi6fDbzLxnJ
	 Kh9cymK2/k5aHwsdVVDNYo9Ly5OiOuw7rkT1ZUqkMqBw2UOJ9bVIdjoRP8t9KU1VnzQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WQ+40YeJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5BFB66073B75;
	Mon, 21 Dec 2026 17:44:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WQ+40YeJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4E6471F000E8;
	Mon, 21 Dec 2026 17:44:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797875095;
	bh=rZBuy8qk8Mhd2O+DMKPj3xgXKFInBilZ/DMmwkpakws=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=WQ+40YeJcQu2zOCLQQAP7cHky5vDB6R7jkN6oySam/6NV0WE1LLZMQB9x3U/CyVOn
	 MwszjhJdOOmQsuogLb+LzAuVIRgMeNuHQlYfiVlYmsCnyrccI4FbaZ69rc5DozRSvS
	 y5LLBj47uM21LQ0Ytd9BGKqYr6jY/WEkw+7TFpYnCyceShLBZXflNWNzrMchhWkHXf
	 zfeyBSWi5Bg3MB75GwBApalp0mrQU30TEtpkBpOtsk7ZGKdP0SZ/Q14mHcXGLCw+Jt
	 ewvzrW4R81K5iGsyOweKjavBZTTcYssFlNZZyweu1J24rhVMe6XoCG/lz4p2Nou2Hb
	 EQDfWH35+vATw==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Jarkko Sakkinen <jarkko@kernel.org>,
	Sumit Garg <sumit.garg@oss.qualcomm.com>,
	Sasha Levin <sashal@kernel.org>,
	sumit.garg@linaro.org,
	jejb@linux.ibm.com,
	zohar@linux.ibm.com,
	dhowells@redhat.com,
	paul@paul-moore.com,
	jmorris@namei.org,
	serge@hallyn.com,
	linux-integrity@vger.kernel.org,
	keyrings@vger.kernel.org,
	linux-security-module@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3] KEYS: trusted: TEE: Disable sysfs bind attributes
Date: Mon, 21 Dec 2026 12:05:53 -0500
Message-ID: <20261221171316.1184659-1038-sashal@kernel.org>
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

From: Jarkko Sakkinen <jarkko@kernel.org>

[ Upstream commit a361f81c2db79f92e5af145d7728ab757d81f55d ]

Suppress sysfs bind and unbind attributes on trusted_key_driver so that
userspace cannot unbind the driver and unregister key_type_trusted while
the trusted module remains loaded.

Reviewed-by: Sumit Garg <sumit.garg@oss.qualcomm.com>
Signed-off-by: Jarkko Sakkinen <jarkko@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

I recommend backporting `a361f81c2db7` to the checked-out **v7.3.6**
tree. A privileged sysfs unbind of one TEE client unregisters the global
`trusted` key type while the module remains loaded. On this tree,
unregistration marks existing keys of that type dead and destroys their
payloads. Rebinding can restore the type for new keys, but it cannot
restore those live key instances. The patch closes that administrative
path with one driver flag and applies cleanly. [TEE
driver](/home/sasha/linux-cve/security/keys/trusted-
keys/trusted_tee.c:247) · [Key-type unregistration](/home/sasha/linux-
cve/security/keys/key.c:1263) · [Payload destruction](/home/sasha/linux-
cve/security/keys/gc.c:366)

### Phase 1 — Commit message

- **1.1 Record:** Subsystem `KEYS: trusted: TEE`. Action `Disable`. The
  stated intent is to prevent userspace from manually detaching the
  trusted-key driver through sysfs.
- **1.2 Record:** The complete trailers are `Reviewed-by: Sumit Garg
  <sumit.garg@oss.qualcomm.com>` and `Signed-off-by: Jarkko Sakkinen
  <jarkko@kernel.org>`. There is no `Fixes`, `Reported-by`, `Tested-by`,
  `Acked-by`, `Link`, or `Cc` trailer.
- **1.3 Record:** The author identifies a lifetime mismatch. Userspace
  can trigger device removal and key-type unregistration independently
  of module unload. The message gives no affected version, crash trace,
  or incident report.
- **1.4 Record:** This is an explicit behavioral fix. The important
  consequence established from the local code is that unregistering the
  type also invalidates existing keys. [Submitted patch](https://lore.ke
  rnel.org/keyrings/20261112040242.247168-9-jarkko@kernel.org/) · [Local
  key garbage collector](/home/sasha/linux-cve/security/keys/gc.c:226)

### Phase 2 — Diff

- **2.1 Record:** One file, `security/keys/trusted-keys/trusted_tee.c`,
  with two lines added and one removed. The sole hunk modifies the
  static `trusted_key_driver` initializer. No function body changes.
- **2.2 Record:** Previously the zero-initialized `suppress_bind_attrs`
  field allowed the driver core to publish `bind` and `unbind`. Setting
  it to `true` skips publication of both files at registration. The
  `.name` edit changes alignment only.
- **2.3 Record:** The bug category is object lifetime and availability.
  A device-level control can tear down a system-wide key type. The fix
  prevents that specific teardown path.
- **2.4 Record:** The implementation is surgical. Automatic attachment
  has a separate condition in `bus_add_driver()`. The compatibility cost
  is that administrators lose both manual controls for this driver.
  [Driver registration and attribute creation](/home/sasha/linux-
  cve/drivers/base/bus.c:775) · [Flag definition](/home/sasha/linux-
  cve/include/linux/device/driver.h:107)

### Phase 3 — Git history

- **3.1 Record:** Blame attributes the registration, unregistration, and
  original driver initializer to Sumit Garg’s `0a95ebc91305a`, *KEYS:
  trusted: Introduce TEE based Trusted Keys*. It is an ancestor of
  `HEAD`. The file is absent at `v5.12` and present at `v5.13-rc1`,
  making v5.13 its first final release.
- **3.2 Record:** The candidate has no `Fixes` target. I verified the
  introducing commit independently through blame, its diff, release
  tags, and ancestry.
- **3.3 Record:** Local commits `7b7e532b58e89` and `c6ef3e90575b7`
  migrated the driver to TEE-specific registration and bus callbacks.
  Both are present. Upstream, the candidate follows `f8b462c497549` for
  static-call initialization and `b8d381d5ed798` for session lifetime.
- **3.4 Record:** Jarkko Sakkinen is a listed trusted-keys maintainer
  and a recurring contributor to this directory. Sumit Garg is the
  listed trusted-keys TEE maintainer and wrote the original backend.
  [Maintainer entries](/home/sasha/linux-cve/MAINTAINERS:14457) · [TEE
  maintainer entry](/home/sasha/linux-cve/MAINTAINERS:14496)
- **3.5 Record:** Neither neighboring upstream change is an ancestor of
  local `HEAD`. Neither is required for this flag. The local driver
  already embeds `struct device_driver`, and the local driver core
  already honors the field. Parent-device teardown remains a separate
  issue.

### Phase 4 — Mailing-list investigation

- **4.1 Record:** `b4 dig -c` matched RFC v3, and `-a` found v1 through
  v3. A subject search found v4 through v6 as well. The v6 posting,
  patch 8 of 13, has the **same Git patch ID** as the candidate. The
  later v7 series omitted this hunk and proposed a separate change to
  key-type unregistration. [Initial
  submission](https://lore.kernel.org/linux-
  integrity/20261102121518.1197453-2-jarkko@kernel.org/) · [b4 match](ht
  tps://lore.kernel.org/keyrings/20261105005311.804098-7-
  jarkko@kernel.org/) · [v6 patch](https://lore.kernel.org/keyrings/2026
  1112040242.247168-9-jarkko@kernel.org/) · [v7 follow-up](https://lore.
  kernel.org/keyrings/20261129170543.2915157-13-jarkko@kernel.org/)
- **4.2 Record:** `b4 dig -w` confirmed that the recipients included
  Sumit Garg, David Howells, James Bottomley, Mimi Zohar, `keyrings`,
  and `linux-integrity`. Garg explicitly reviewed v5, and v6 carries his
  trailer. I found no patch-specific NAK or request for a change in the
  reviewed replies. [Garg’s
  review](https://lore.kernel.org/keyrings/avF19RckYZWu_3FD@sumit-
  xelite/)
- **4.3 Record:** The commit provides no reporter or bug link. I found
  no user incident, affected-user count, or hardware test report for
  this hunk in the retrieved discussion.
- **4.4 Record:** The series covered key garbage collection and module
  pinning. Its cover letter distinguishes the static-call ordering fix,
  TEE session synchronization, and suppression of the sysfs attributes.
  Only the last behavior is under consideration here. [Series cover
  letter](https://lists.openwall.net/linux-kernel/2026/11/12/569)
- **4.5 Record:** I found no explicit stable nomination or objection for
  this hunk in the retrieved replies. Direct queries to the stable
  archive returned HTTP 403, including on retry, so a separate stable-
  list discussion remains unverified.

### Phase 5 — Code semantics

- **5.1 Record:** The changed object is `trusted_key_driver`. Its
  relevant callbacks are `trusted_key_probe()` and
  `trusted_key_remove()`. The patch changes neither body.
- **5.2 Record:** `init_trusted()` selects the backend and calls its
  initializer. `trusted_tee_init()` registers `trusted_key_driver`. The
  TEE bus dispatches probe and remove through that driver’s callback
  table. [Backend selection](/home/sasha/linux-
  cve/security/keys/trusted-keys/trusted_core.c:376) · [TEE bus
  callbacks](/home/sasha/linux-cve/drivers/tee/tee_core.c:1445)
- **5.3 Record:** Probe opens the TEE context and session, then
  registers `key_type_trusted`. Remove unregisters the type before
  closing the session and context. The key core removes the type from
  its lookup list and runs garbage collection. [Probe and
  remove](/home/sasha/linux-cve/security/keys/trusted-
  keys/trusted_tee.c:205) · [Unregistration](/home/sasha/linux-
  cve/security/keys/key.c:1267)
- **5.4 Record:** The verified path is `unbind_store()` → device detach
  → `device_remove()` → TEE bus remove → `trusted_key_remove()`.
  Existing trusted keys are marked dead. A subsequent `add_key()` for
  `"trusted"` reaches a failed type lookup, which the creation path maps
  to `-ENODEV` while the type is absent. [Sysfs
  handler](/home/sasha/linux-cve/drivers/base/bus.c:235) · [Driver-core
  removal](/home/sasha/linux-cve/drivers/base/dd.c:1357) · [Key
  creation](/home/sasha/linux-cve/security/keys/key.c:835)
- **5.5 Record:** The DCP and CAAM trusted-key backends unregister the
  type in their backend exit paths. Other drivers also use
  `suppress_bind_attrs` to opt out of manual binding. [DCP
  exit](/home/sasha/linux-cve/security/keys/trusted-
  keys/trusted_dcp.c:354) · [CAAM exit](/home/sasha/linux-
  cve/security/keys/trusted-keys/trusted_caam.c:181) · [Another driver
  using the flag](/home/sasha/linux-
  cve/drivers/firmware/qcom/qcom_scm.c:2986)

### Phase 6 — Local applicability

- **6.1 Record:** `git describe HEAD` returned `v7.3.6` at
  `1a0388846138`. The local Makefile agrees. The initializer omits the
  flag, and the remove callback unregisters the type. [Local
  initializer](/home/sasha/linux-cve/security/keys/trusted-
  keys/trusted_tee.c:261)
- **6.2 Record:** `git apply --check --verbose` succeeded at a 44-line
  offset. I applied the unmodified commit diff to a temporary copy and
  compiled both original and patched driver objects against this
  checkout. GDB read the field as `false` before and `true` after. The
  compiled `.text` was identical, and `.data` differed by exactly one
  byte.
- **6.3 Record:** The local file history, initializer, and driver-core
  gate show no equivalent suppression. The checkout’s own `.config`
  disables trusted keys and TEE. The object builds were targeted compile
  checks, and I did not run a live OP-TEE test.

### Phase 7 — Subsystem context

- **7.1 Record:** **IMPORTANT**, with platform-specific exposure. The
  changed code implements the TEE backend of kernel trusted keys. Its
  build is gated by `CONFIG_TRUSTED_KEYS_TEE`, and its context match
  requires OP-TEE with registered-memory support.
  [Kconfig](/home/sasha/linux-cve/security/keys/trusted-keys/Kconfig:41)
  · [Context match](/home/sasha/linux-cve/security/keys/trusted-
  keys/trusted_tee.c:196)
- **7.2 Record:** The latest 20 local trusted-keys directory commits
  include active maintenance of several backends. The TEE file itself
  has only six commits in the checked-out history, beginning with its
  introduction.

### Phase 8 — Impact and risk

- **8.1 Record:** Affected systems have the TEE trusted-key backend
  enabled, selected, and bound to a matching device. Consumers of
  existing TEE-backed trusted keys can lose their live keys even though
  the trusted module remains loaded.
- **8.2 Record:** The trigger is an explicit administrative detach of
  the bound client. Both sysfs attributes have mode `0200` and default
  root ownership. No timing race is needed for the verified availability
  failure. Its frequency in deployments is unknown. [Attribute
  permissions](/home/sasha/linux-cve/drivers/base/bus.c:251) · [Default
  ownership](/home/sasha/linux-cve/lib/kobject.c:50)
- **8.3 Record:** **HIGH for affected workloads with live keys.**
  Unregistration destroys existing payloads, and re-registering the type
  does not recreate them. The evidence establishes loss of in-memory
  keys and temporary loss of key creation. It does not establish a
  kernel crash, privilege escalation, or loss of a separately saved
  sealed blob. [Garbage collection](/home/sasha/linux-
  cve/security/keys/gc.c:366) · [Trusted payload
  destructor](/home/sasha/linux-cve/security/keys/trusted-
  keys/trusted_core.c:323)
- **8.4 Record:** The benefit outweighs the low implementation risk. A
  device-level administrative operation currently invalidates every live
  key of the type. The cost is concrete and narrow: workflows using this
  driver’s manual sysfs bind or unbind files lose those operations.
  Parent-device removal still follows its own path. [OP-TEE device
  teardown](/home/sasha/linux-cve/drivers/tee/optee/device.c:183)

### Phase 9 — Synthesis

- **9.1 Record:** Evidence for backporting includes the verified
  destruction of live keys, the TEE maintainer’s review, the existing
  driver-core flag, the clean application, and the before-and-after
  object check. Evidence against is the loss of an administrative
  interface for a privileged trigger. Deployment frequency, independent
  hardware testing, and any separate stable-list discussion remain
  unverified.
- **9.2 Record:** Applying the requested criteria against the [local
  stable rules](/home/sasha/linux-cve/Documentation/process/stable-
  kernel-rules.rst:9):

  | Criterion | Result | Evidence |
  |---|---|---|
  | Obviously correct and tested | PASS | The driver-core gate is
  explicit. Both objects compiled, and the field change was verified
  directly. Testing was at object level. |
  | Fixes a real user-visible bug | PASS | Manual detachment unregisters
  the global type and invalidates existing trusted keys. |
  | Important issue | PASS | Loss of live key payloads affects every
  consumer holding those keys on the affected system. |
  | Small and contained | PASS | One initializer, +2/−1, one functional
  assignment. |
  | No new feature or API | PASS | Uses an existing driver-core flag to
  suppress two existing controls. |
  | Applies to this tree | PASS | The original diff applies without
  edits and the patched object compiles. |

- **9.3 Record:** No exception category applies. The technical basis is
  a driver and key-type lifetime bug.
- **9.4 Record:** Backport the candidate to the checked-out tree. Its
  standalone benefit is preventing manual TEE client detachment from
  destroying live trusted keys.

### Verification

| Phase | Actions and results |
|---|---|
| 1 | Matched the supplied subject in path-limited Git history. `git
show` confirmed the body, author, and two trailers. |
| 2 | Inspected the patch, numstat, driver flag declaration, and both
driver-core attribute gates. Confirmed one functional initializer
change. |
| 3 | Used line-limited blame, scoped file and author logs, commit
inspection, release-tag file checks, and `merge-base --is-ancestor`.
Established introduction, maintainer roles, and the status of the two
neighboring changes. |
| 4 | Ran `b4 dig` with `-c`, `-a`, `-w`, and `-m`. Read archived
submissions and replies, checked later revisions, and compared the v6
and commit patch IDs. Both were
`c2da93870719160faeb9228bc9b080ecf487ed6d`. General archive searches
succeeded. Direct stable-list searches failed as recorded above. |
| 5 | Semcode was unavailable. Used source searches and call-site reads
in the driver core, TEE bus, trusted-key backends, key syscalls, and
garbage collector to trace registration, removal, and user-visible
effects. |
| 6 | Verified `HEAD`, Makefile version, local configuration, file
history, clean patch application, and both object builds. Checked the
compiled field with GDB and compared the `.text` and `.data` sections.
The tracked checkout was clean afterward. |
| 7 | Read Kconfig, Kbuild, `MAINTAINERS`, the OP-TEE matching code, and
subsystem-scoped history to establish exposure and activity. |
| 8 | Checked sysfs mode and ownership, dead-key marking, the payload
destructor, failed type lookup, and the independent parent-removal path.
Severity and risk are judgments based on those effects. |
| 9 | Compared the verified behavior and test scope with
`Documentation/process/stable-kernel-rules.rst`. The decision relies on
the local key-loss path. |

**YES**

 security/keys/trusted-keys/trusted_tee.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/security/keys/trusted-keys/trusted_tee.c b/security/keys/trusted-keys/trusted_tee.c
index ad9c7baddcef4..87ea549f7f0b9 100644
--- a/security/keys/trusted-keys/trusted_tee.c
+++ b/security/keys/trusted-keys/trusted_tee.c
@@ -307,7 +307,8 @@ static struct tee_client_driver trusted_key_driver = {
 	.remove		= trusted_key_remove,
 	.id_table	= trusted_key_id_table,
 	.driver		= {
-		.name		= DRIVER_NAME,
+		.name			= DRIVER_NAME,
+		.suppress_bind_attrs	= true,
 	},
 };
 
-- 
2.53.0

