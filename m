Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873850;
	b=R5Zx3IIQqL9TELjJXH1clyNZdaEOMQe27su6HETPS2lCdR7oMm2fQWsDnF4ZdUDGhTF5
	 xm9FI/2rV01ATnOm9dq2LEOKbVhcGJ+IPiMusO69K9PCaF2Z6T5O3QFhhqYvEb1+xIcSA
	 HA6FjZBYTxeHMs/MSGhAr+lS9EDHO+otTPN+UREA0+YRkqEhorEnO+uNBXM5xP81WlX/a
	 oEDq0U6nwQeHDqv04QREnaa3KFUSh6C9GSNddtnuwSUFme1vdwozSO+20xhde21zHwxsw
	 kYirKV7ZRFOnQukH8x2mpXaZy0agMwnJYXq0uf2BRiKpZ5NJpmioYhBiBkJfzjTeDWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873850;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:X-stable:
	 X-Patchwork-Hint:X-stable-base:Content-Transfer-Encoding;
	bh=W5xFN+iL11cGacORWcjdQ21KQ54e5PKYy65c+H76h6I=;
	b=1pZbcyDxT1rtPUYHM8KfqkKxkcYnNYGt7WDAG6mE+QF8pdn451TnFQG0LvIoNfzWEYuM
	 AOdBW0ZSWAXMXONnBxNFlB0WchTaSJJ9YYlxfhT8eGp6cJ6BL9HEv+kr6rYOAVKLRIt0r
	 19TP7rMd1qHLp3FRTIuJApJ5ldEOSD1oeKODy4F/ZgdqNdr2Vapdyr4iNFWGVuXOFMrpk
	 jOdpN6BVtwJrpqtYK/zNdmz2bcjcQ6nrDRr4N1YxY8GF1gSFS/dLRDxCugbKmu8gJkpCa
	 cWXFkDUuG/Tu4vkRFr8n3Uf51r4NFXli3phecUp35zauuOej75R7hAMVp5jeP/LVIcw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ErLPRZeT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94DC26085577;
	Mon, 21 Dec 2026 17:24:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ErLPRZeT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3FCA61F000DC;
	Mon, 21 Dec 2026 17:24:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797873850;
	bh=W5xFN+iL11cGacORWcjdQ21KQ54e5PKYy65c+H76h6I=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ErLPRZeT49/9He6Yv71zfPCVb+5HYmLvjh0hKeJvw9aHREWJdl3ON82hI9pMaDklS
	 +gZApyG8bxKWxnEJJm9YWrlDfQ363nd4yV0bzsK6kodKT6jjA2FRzLBBwMwBr7ZN13
	 JYFNwrGEjO+a80lJTLUTAqXq0kIzhN+k9vfvnM87tJ0lcEk9kCYQPKql2GhNCn9P3A
	 xh0RJ/MyGQPrvAZ/cyPWIDUkK7BNQFxOV0GtS8MqMeWSdzM4v+Y0o3EkAr6WTXQg+s
	 kWBhs+ZMiA/1w0MsDZXtt+fThjKHoSEmH0+0QpIDC2Xj9QUZwxHNHPgh9iKIyTptYZ
	 mPYHGPNN1C/aA==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: =?UTF-8?q?Asbj=C3=B8rn=20Sloth=20T=C3=B8nnesen?= <ast@fiberby.net>,
	Andrew Lunn <andrew@lunn.ch>,
	Oleksij Rempel <o.rempel@pengutronix.de>,
	Jakub Kicinski <kuba@kernel.org>,
	Hangbin Liu <liuhangbin@kylinos.cn>,
	Paolo Abeni <pabeni@redhat.com>,
	Sasha Levin <sashal@kernel.org>,
	corbet@lwn.net,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.18] netlink: specs: ethtool: re-align module-fw-flash-status
Date: Mon, 21 Dec 2026 11:54:32 -0500
Message-ID: <20261221171316.1184659-357-sashal@kernel.org>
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

From: Asbjørn Sloth Tønnesen <ast@fiberby.net>

[ Upstream commit a9a98457342a8a353671bf09dee4bc226d84f209 ]

Correct the values for enum ethtool_module_fw_flash_status:

- ETHTOOL_MODULE_FW_FLASH_STATUS_STARTED is 1, not 0.
- ETHTOOL_MODULE_FW_FLASH_STATUS_IN_PROGRESS is 2, not 1.
- ETHTOOL_MODULE_FW_FLASH_STATUS_COMPLETED is 3, not 2.
- ETHTOOL_MODULE_FW_FLASH_STATUS_ERROR is 4, not 3.

Re-align the YNL spec by explicitly setting the first value to 1.

CC: Andrew Lunn <andrew@lunn.ch>
CC: Oleksij Rempel <o.rempel@pengutronix.de>
Reviewed-by: Jakub Kicinski <kuba@kernel.org>
Signed-off-by: Asbjørn Sloth Tønnesen <ast@fiberby.net>
Reviewed-by: Hangbin Liu <liuhangbin@kylinos.cn>
Link: https://patch.msgid.link/20260925213918.204767-7-ast@fiberby.net
Signed-off-by: Paolo Abeni <pabeni@redhat.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

# Backport analysis: "netlink: specs: ethtool: re-align module-fw-flash-
status" for 7.3.6

My verdict for this tree (v7.3.6) is YES. The patch changes only the YNL
spec file, so the kernel binary does not change at all. It fixes a bug I
reproduced here: in-tree YNL tooling gives the wrong name for every
module firmware flash status, and the Python tool fails on an actual
error status. The patch adds one line and applies cleanly.

## Phase 1: Commit message

- **1.1 Subject.** Subsystem `netlink: specs: ethtool:`. The verb is
  "re-align", which means a correction. Intent: make the spec's enum
  values match the uapi header.
- **1.2 Tags.** Reviewed-by from Jakub Kicinski (netdev maintainer) and
  Hangbin Liu. Signed-off-by from the author (Asbjørn Sloth Tønnesen)
  and Paolo Abeni (netdev maintainer, who applied it). Andrew Lunn and
  Oleksij Rempel are on CC. There is a Link: to the v2 submission. There
  is no Reported-by, Tested-by, Fixes: or Cc: stable.
- **1.3 Body.** The spec numbers `module-fw-flash-status` from 0
  (started=0 … error=3). The uapi header numbers it from 1 (STARTED=1 …
  ERROR=4). The patch sets `value: 1` on the first entry.
- **1.4 Hidden fix?** No, it is an open correction. Anything that
  decodes using the spec is off by one.

## Phase 2: Diff

- **2.1** One file, `Documentation/netlink/specs/ethtool.yaml`, +1/-0,
  in the `module-fw-flash-status` definition.
- **2.2** Before: the entries take implicit values 0..3. After: they are
  1..4, the same as `include/uapi/linux/ethtool.h:1089-1092`.
- **2.3** This is a logic/value fix (off by one). It falls in the
  documentation exception: a machine-readable spec that was wrong.
- **2.4** It is plainly correct when compared with the uapi enum. The
  kernel binary does not change, so it has no runtime risk.

## Phase 3: Git history

- **3.1** `git blame` shows the uapi enum (`STARTED = 1`) came from
  46fb3ba95b93d1 (Danielle Ratson, v6.11 cycle). The spec entries came
  from 0187e602c03c87 ("ynl: add missing pieces to ethtool spec…", v6.14
  cycle), which left out `value: 1`. The mismatch has existed since
  v6.14 and is present in this tree.
- **3.2** No Fixes: tag. The bug was introduced by 0187e602c03c8, which
  is in this tree.
- **3.3** In mainline this is a9a98457342a8, patch 6 of a 9-patch v2
  series (merge 62d7b9186cad0, "netlink: specs: enum alignment fixes").
  Its siblings fix other enums in other specs, plus `c33-pse-ext-state`
  in the same file. They are independent, and none is needed for this
  patch.
- **3.4** The author regularly contributes YNL/spec work. Netdev
  maintainers reviewed and applied the patch.
- **3.5** No dependencies.

## Phase 4: Mailing list

- **4.1** `b4 dig -a` found v1 as "[PATCH net-next 07/10]" (2026-09-11)
  and v2 as "[PATCH net-next v2 6/9]" (2026-09-25, the version applied).
  Jakub reviewed the whole series on v1 and his only request was to drop
  the netkit patch. Hangbin Liu reviewed v2. No NAKs or concerns.
- **4.2** The netdev maintainers and the relevant ethtool people were
  included.
- **4.3** No bug report. The author found the problem by auditing the
  spec against uapi.
- **4.4** The series patches are independent.
- **4.5** There was no stable discussion. The series went to net-next,
  not net, so the maintainers did not treat it as urgent.

## Phase 5: Impact

- **5.1** No C functions change. The consumers are YNL's spec loader and
  code generator.
- **5.2 Kernel side.** `net/ethtool/module.c:513` sends the status with
  `nla_put_u32(…, status)` using the uapi values 1..4. Only the
  attribute IDs are in `ethtool_netlink_generated.h`; the enum values
  are not. The kernel build does not use this enum from the spec.
- **5.3 Python ynl.** `tools/net/ynl/pyynl/lib/ynl.py:918-926`,
  `_get_enum_or_unknown()`, maps raw values through `entries_by_val`.
  For a value it doesn't know, it raises `KeyError` unless `--process-
  unknown` is given.
- **5.4 C ynl.** `ynl_gen_c.py` `put_enum_to_str()` builds
  `[entry.value] = "name"` from the spec. As a result,
  `ethtool_module_fw_flash_status_str(COMPLETED=3)` returns "error", and
  `ERROR=4` returns NULL.
- **5.5 Reproduced here.** I loaded the 7.3.6 spec with `SpecFamily`. It
  gives `{'started': 0, 'in-progress': 1, 'completed': 2, 'error': 3}`,
  and kernel value 4 maps to None.
  - Effect: `ynl --family ethtool` monitoring of a module firmware flash
    shows a successful flash as "error".
  - Without `--process-unknown`, a real error crashes the tool with
    `KeyError`.
- **5.6** The same kind of misalignment exists elsewhere (`c33-pse-ext-
  state` and others in the series).

## Phase 6: This tree

- **6.1** v7.3.6. The spec has no `value:` on `started` (lines 41-58),
  and the uapi header has `STARTED = 1`. The bug is present.
- **6.2** `git apply --check` succeeds; the patch applies cleanly.
- **6.3** The spec commits after v7.3 here are two devlink spec fixes,
  one of them carrying Fixes:. That shows 7.3.y already takes spec-only
  fixes. Nothing here already fixes this enum.

## Phase 7: Subsystem

- **7.1** Networking/ethtool YNL spec and in-tree tooling. Peripheral:
  it matters to YNL users who flash module firmware.
- **7.2** The spec is actively maintained.

## Phase 8: Risk and benefit

- **8.1 Who is affected.** Users of the in-tree YNL tools (Python CLI or
  C library built from this tree) who watch ethtool module firmware
  flash notifications.
- **8.2 Trigger.** Every flash notification is decoded wrong. Flashing
  needs CAP_NET_ADMIN.
- **8.3 Severity.** Low to medium: a userspace tool shows the wrong
  status, and an exception on the error status. No kernel crash or data
  corruption.
- **8.4 Benefit and risk.** The benefit is small but real: correct
  status decoding. The risk is essentially none: one YAML line, no
  kernel object changes, and the new values are the ones the kernel
  actually sends.

## Phase 9: Synthesis

**For backporting:**
- The bug is real and I reproduced it in this tree.
- The fix is obviously correct when checked against the uapi header.
- It is one line, applies cleanly, and does not change kernel runtime
  behaviour.
- The netdev maintainer reviewed it.
- Spec-only fixes already go into 7.3.y.

**Against:**
- It affects only userspace tooling, not the kernel.
- It has no Fixes: tag and went through net-next, so the maintainers saw
  it as low priority.

**Stable rules checklist:**
1. Correct: PASS (matches the uapi enum; reviewed by the maintainer).
2. Real bug: PASS (wrong YNL decoding, reproduced).
3. Important: borderline FAIL (wrong tool output and a Python exception,
   not a kernel crash), but covered by the documentation/spec exception.
4. Small: PASS (+1 line).
5. No new features: PASS.
6. Applies: PASS (clean).

**Exception category:** documentation fix (machine-readable spec) with
no runtime risk.

**Decision:** The importance is low, but the bug is real and present in
this tree. The patch carries no risk to the kernel, and spec corrections
are already accepted into 7.3.y. Benefit outweighs risk.

## Verification

- [Phase 1] Read a9a98457342a8 (found via `git log an/linus-next --grep
  -- ethtool.yaml`). Tags are as listed above, with no Fixes:, Cc:
  stable or Reported-by.
- [Phase 2] `git show --stat`: 1 file, +1 line.
- [Phase 3] `git blame` of uapi `ethtool.h:1089`: 46fb3ba95b93d1. `git
  blame` of spec lines 44-49: 0187e602c03c87. `git describe --contains
  0187e602c03c87`: acpi-6.14-rc1-2, so the 6.14 cycle.
- [Phase 3] `git log 62d7b9186cad0^1..62d7b9186cad0^2`: 9 independent
  series patches, none carrying Fixes:.
- [Phase 4] `b4 dig -c a9a98457342a8 -a`: v1 (2026-09-11) and v2
  (2026-09-25), v2 applied. Read the v1 cover letter and Jakub's reply:
  Reviewed-by, no concerns, no stable mention.
- [Phase 5] `net/ethtool/module.c:513/538-564`: the kernel sends uapi
  values 1..4. `ethtool_netlink_generated.h` has only the attribute IDs,
  not the enum values.
- [Phase 5] Loaded the 7.3.6 spec with
  `tools/net/ynl/pyynl/lib/nlspec.SpecFamily`: values 0..3, and 4 maps
  to None. `ynl.py:918-926`: unknown values raise `KeyError` without
  `process_unknown`.
- [Phase 5] Read `ynl_gen_c.py:2031-2084`: the C strmap is indexed by
  spec values, so the generated `_str()` helpers return wrong names or
  NULL.
- [Phase 6] `git describe HEAD` = v7.3.6. `git apply --check` on the
  patch: clean. `git log v7.3..HEAD -- Documentation/netlink/specs/`:
  two devlink spec fixes (496a3e469fe0f with Fixes:, d9a8d1dc40a65 as a
  Stable-dep-of).
- UNVERIFIED: how many distributions ship the YNL tools or specs built
  from stable kernel sources.

**YES**

 Documentation/netlink/specs/ethtool.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/netlink/specs/ethtool.yaml b/Documentation/netlink/specs/ethtool.yaml
index 5dd4d1b5d94bb..ba34d853a5f5c 100644
--- a/Documentation/netlink/specs/ethtool.yaml
+++ b/Documentation/netlink/specs/ethtool.yaml
@@ -47,6 +47,7 @@ definitions:
       -
         name: started
         doc: The firmware flashing process has started.
+        value: 1
       -
         name: in-progress
         doc: The firmware flashing process is in progress.
-- 
2.53.0

