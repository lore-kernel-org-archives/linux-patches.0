Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873397;
	b=RCVsytHrySbNQht+O/GFqPQASD46Wc5hJi6o7rcBxLV2GNCojdMcjDbzkb+JxuKuDMIN
	 PHbEaP7DSi+v+klNdt38H9BUj2AJ9+mA4LsY54NpveHABTAxTeG5XAILreuOFDOijJx3u
	 gasn9V2KWO2ddbQqQ02B2CFga2IvRNlzW/whZ0W9hhiMCpjdMLXW/HNVn3dD/op2sO64S
	 0oM6SZ2uso24YfV7KHKxY2e7o/nj3T17n34Y0iN87VrwN6cbY2/qOrgva+/WAWnqJfj4+
	 jkeBvrtjBRNqsFbElvgyqrkntfSO+YtozMLVte1hFxz35AYTo1l4VcuKfQ3hiaqMEVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873397;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=X31cmGInE6NE1+cncavSvAMviYN9wiezp4M8PRH8O2U=;
	b=LodkxQOpAI1wCVlh/cRB1OwJgNQTzObrGryxgvbxNOZQrlw49P9ZYgFYG/qNkdeB24EV
	 VaZVBYl2P03kanvpRYWk32yioruV+iSuwN/dvRG+ig10JLF0G27T70GNRWHU2SFQfBL34
	 jOwp1Wez3qm2dlzxPpOn2SBCli0BgHHZGTL4JFFSBGEOkRDpFpn/9rc2hh1kWStjkWbkd
	 OeyZQxXbhtSXMbZxqiWrwRMErypXtBO5ysxMdftoElJhQy3soo1rQa5K8fTqZ+crGjynw
	 yyLHpyhQeVjB+9HOEEYDiMel+U7UsPzG99oeF51xR79X9DrfSE94hXItvUor4A6rWrw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Fib2mRPh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D1DC606A653;
	Mon, 21 Dec 2026 17:16:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Fib2mRPh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A3F1C1F000D9;
	Mon, 21 Dec 2026 17:16:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797873397;
	bh=X31cmGInE6NE1+cncavSvAMviYN9wiezp4M8PRH8O2U=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Fib2mRPhiK2OoT4lyxwpslqbnshEBRSPZ1C7Nc8oBV5HkL8Ty/ynJ0R9/kAcPP8RZ
	 jDW5RN+cRXVKz05glJD/q/5Fl+nM+bOzxeO6sIwMY4RmE8E6PhCJ465enNzV144x33
	 ANcK0y7saymN9LgxKIjmE+MQiFv+cMn0nWf1tfmR9IgqbDPVf1muTA5MdbFBEJDLNd
	 IMkucqfQDpyO8heljjldy61z9BEEPImc/nFoJ9z/GDCsZd0SKnL746nITublnyRXOy
	 tvyXOmVuRy4WJ0310v8xyaYPE4h83iLmOIWx19zhDyYKaTI9y1x0NB14ILvvEvmLT1
	 nV8MHrx9xOybA==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Jiale Yao <yaojiale02@163.com>,
	Linus Walleij <linusw@kernel.org>,
	Sasha Levin <sashal@kernel.org>,
	linus.walleij@linaro.org,
	thierry.reding@gmail.com,
	jonathanh@nvidia.com,
	linux-gpio@vger.kernel.org,
	linux-tegra@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.12] pinctrl: tegra: xusb: free maps on DT map failure
Date: Mon, 21 Dec 2026 11:50:23 -0500
Message-ID: <20261221171316.1184659-108-sashal@kernel.org>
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

From: Jiale Yao <yaojiale02@163.com>

[ Upstream commit efd9330bb69732868a0ecc83df0a00553096bc8f ]

tegra_xusb_padctl_parse_subnode() can append mappings before a later
child or configuration operation fails.  The top-level callback currently
returns the error while retaining all mappings allocated for earlier
children.

Free the accumulated map on failure.  The caller ignores the output
parameters when the mapping callback returns an error, so they do not need
to be reset after freeing the map.

Signed-off-by: Jiale Yao <yaojiale02@163.com>
Signed-off-by: Linus Walleij <linusw@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Backport `efd9330bb6973` to the checked-out Linux v7.3.6 tree.** The
legacy Tegra XUSB driver loses the map array and any configuration
arrays it owns when device-tree parsing fails partway through. The
pinctrl core returns before recording that map, so its later cleanup
cannot recover it. The patch applies cleanly, preserves the original
error, and passed an ARM driver build and six focused ownership tests.

### Phase 1 — Commit message

| Step | Record: |
|---|---|
| 1.1 | Subsystem `pinctrl: tegra: xusb`. Action `free`. The stated
intent is to release mappings accumulated before a DT parsing error. |
| 1.2 | The complete trailer list is `Signed-off-by: Jiale Yao
<yaojiale02@163.com>` and `Signed-off-by: Linus Walleij
<linusw@kernel.org>`. |
| 1.3 | The author describes a child or configuration operation failing
after earlier entries have been appended. The callback returns the error
and loses the allocations. The message gives no affected version, crash
trace, field report, or test result. |
| 1.4 | This is an explicit memory-leak fix. The commit identifies both
the lost allocation and the caller behavior that makes cleanup the
driver's responsibility. |

### Phase 2 — Diff and ownership

| Step | Record: |
|---|---|
| 2.1 | One file, `drivers/pinctrl/tegra/pinctrl-tegra-xusb.c`, with **5
insertions and 1 deletion**. Only `tegra_xusb_padctl_dt_node_to_map()`
changes. |
| 2.2 | The single hunk redirects the negative parser return to a
cleanup label. That label calls `pinctrl_utils_free_map(pinctrl, *maps,
*num_maps)` and returns the original `err`. Successful parsing still
returns zero and hands the map to the caller. |
| 2.3 | `pinctrl_utils_reserve_map()` allocates the outer array.
`pinctrl_utils_add_map_configs()` duplicates each configuration array
and increments `num_maps` only after storing a complete entry. The child
parser frees its temporary `configs` buffer. The outer array and its
completed entries belong to the callback until it succeeds. |
| 2.4 | The driver already uses this destructor as `.dt_free_map`. It
frees configuration arrays in completed entries, then frees the outer
allocation, including when capacity was reserved but the entry count is
zero. An initial `NULL` map with count zero is also safe. The scoped
child iterator releases its node reference on the jump. |

### Phase 3 — Git history

| Step | Record: |
|---|---|
| 3.1 | Blame and the original source trace the leaking return to
`dc0a393866870`, which introduced the driver. Ancestry checks place it
after v3.16 and in v3.17-rc1, v3.17, and local `HEAD`. The first
released kernel containing it was v3.17. |
| 3.2 | The candidate has no `Fixes:` trailer to follow. Inspection of
`dc0a393866870` independently confirmed that the original implementation
reserved maps and returned directly on a later error. |
| 3.3 | `11eefc0ac884b` changed child-node reference cleanup.
`160d686fbf8f9` simplified locking elsewhere in the driver. The map
ownership error survived both. The candidate was submitted in a four-
driver series. |
| 3.4 | Jiale Yao also authored the analogous Spreadtrum fix,
`e873c665e503e`. `MAINTAINERS` identifies Linus Walleij, the candidate's
committer and second signatory, as the pinctrl maintainer. |
| 3.5 | The existing helper, its signature, the map count, and the
callback registration are all present locally. The Tegra patch has no
prerequisite from the series. |

### Phase 4 — Mailing-list review

| Step | Record: |
|---|---|
| 4.1 | `b4 dig` matched the committed patch by patch ID to **v2, patch
3/4**. It found v1 on September 24 and v2 on October 3. Geert
Uytterhoeven questioned the output resets on the Renesas sibling.
Thierry Reding explained that the same reasoning applied across the
series. V2 dropped the resets. Linus described the first series as
nonurgent and later confirmed applying the v2 Tegra patch upstream. No
objection to the v2 Tegra cleanup or stable nomination appeared in the
retrieved threads. [V1 discussion](https://lore.kernel.org/all/202609241
11856.622898-1-yaojiale02@163.com/) · [Tegra v2 discussion](https://lore
.kernel.org/all/20261003083200.459705-4-yaojiale02@163.com/) |
| 4.2 | `b4 dig -w` listed Jiale Yao, Linus Walleij, Tegra maintainers
Thierry Reding and Jonathan Hunter, Krzysztof Kozlowski, and the `linux-
gpio`, `linux-tegra`, and `linux-kernel` lists. The Tegra commit carries
no formal `Reviewed-by` or `Tested-by` trailer. |
| 4.3 | The commit contains no `Link:` or `Reported-by:` trailer.
Neither revision's thread supplied a field incident, sanitizer report,
or affected-user count. |
| 4.4 | The other patches address Spreadtrum, Renesas RZ/N1, and Samsung
callbacks in separate files. The cover letter identifies the generic
mapping fix `17007cd70060` as precedent. [V2 cover letter](https://lore.
kernel.org/all/20261003083200.459705-1-yaojiale02@163.com/) |
| 4.5 | Stable archive searches by patch subject and parser name both
returned “No results found.” No stable-specific nomination or objection
was verified. |

### Phase 5 — Call paths

| Step | Record: |
|---|---|
| 5.1 | The sole modified function is
`tegra_xusb_padctl_dt_node_to_map()`. |
| 5.2 | The legacy probe installs it in `tegra_xusb_padctl_pinctrl_ops`.
The core dispatches to it from `dt_to_map_one_config()`. On a negative
return, the core immediately propagates the error. Only a successful
nonempty map reaches `dt_remember_or_free_map()`. |
| 5.3 | The callback calls `tegra_xusb_padctl_parse_subnode()` for each
child. Relevant callees reserve the map, append mux entries, and
duplicate configuration entries. The new error branch calls the existing
destructor. |
| 5.4 | A consumer probe reaches the callback through
`pinctrl_bind_pins()` → `devm_pinctrl_get()` → `pinctrl_get()` →
`create_pinctrl()` → `pinctrl_dt_to_map()` → `dt_to_map_one_config()`.
Controller registration can also reach it through `pinctrl_claim_hogs()`
for the controller's own DT state. An owner-writable driver bind
interface can initiate probing. Unprivileged triggerability is
unverified. |
| 5.5 | The sibling Tegra pinctrl driver already frees accumulated maps
when a child fails, as does `pinconf_generic_dt_node_to_map()`. The
generic fix does not cover this driver's private callback. |

### Phase 6 — Local applicability

| Step | Record: |
|---|---|
| 6.1 | `git describe HEAD` returned **v7.3.6**, at `1a0388846138e`. The
unchecked cleanup obligation is visible at the direct error return in
the [local callback](/home/sasha/linux-
cve/drivers/pinctrl/tegra/pinctrl-tegra-xusb.c:246). |
| 6.2 | The local file's blob is `c6a51bb212152`, exactly the
candidate's preimage. `git apply --check` succeeded. Applying the diff
in a temporary source tree produced the expected `fb70f8aee56ba` blob.
No backport adjustment is needed. |
| 6.3 | File history, the local callback, and the core dispatch confirm
that no equivalent XUSB cleanup is present. The core's general error
cleanup walks previously recorded maps and cannot reach this unrecorded
allocation. |

### Phase 7 — Subsystem context

| Step | Record: |
|---|---|
| 7.1 | **PERIPHERAL** by exposure. The changed code is the legacy Tegra
XUSB pinctrl implementation. The PHY probe selects it for the old DT
layout without a `pads` child. |
| 7.2 | Tegra pinctrl is actively maintained. Its local directory
history includes 2026 pin-assignment, register-bank, and Kconfig
changes. The latest local change to this particular file was the January
2026 locking cleanup. |

### Phase 8 — Impact and risk

| Step | Record: |
|---|---|
| 8.1 | Affected systems use `CONFIG_PINCTRL_TEGRA_XUSB` and the legacy
Tegra124-compatible pad-controller binding. The binding documents a
default state with multiple child configurations. |
| 8.2 | The trigger is DT mapping failure after map storage has been
allocated. Examples verified in code are a later child with an invalid
lane list or a configuration-copy allocation failure. A new failed
parsing attempt can lose another allocation. Field frequency is unknown.
|
| 8.3 | **MEDIUM severity.** The demonstrated consequence is unreclaimed
kernel memory per affected mapping attempt. Parsing already returns an
error. A crash, system-wide exhaustion, or security impact was not
demonstrated. |
| 8.4 | **Narrow, concrete benefit and very low regression risk.** The
patch releases driver-owned memory on one error branch. The first-child,
partially populated, and successful ownership cases all passed focused
tests. |

### Phase 9 — Stable decision

| Step | Record: |
|---|---|
| 9.1 | **For:** a longstanding, demonstrable leak, exact preimage
match, existing destructor, reviewed ownership semantics, successful ARM
compilation, and passing focused tests. **Against:** exposure is
confined to a deprecated binding and a failed setup operation.
**Unverified:** field incidence, unprivileged triggerability, and
behavior on physical Tegra hardware. |
| 9.2 | The six requested stable checks are recorded below. |
| 9.3 | No exception category is needed. This is an ordinary resource-
leak fix. |
| 9.4 | Take the upstream change as written for the checked-out tree. |

| Stable criterion | Result | Evidence |
|---|---|---|
| 1. Obviously correct and tested | **PASS** | Ownership traced through
caller and destructor. Patched ARM objects built. Six isolated
functional cases passed. |
| 2. Fixes a real bug | **PASS** | The core discards the failed
callback's outputs before map registration. |
| 3. Important issue | **PASS** | A failed setup permanently loses
kernel allocations. The consequence is concrete even though exposure is
limited. |
| 4. Small and contained | **PASS** | One function, one error branch,
+5/−1 lines. |
| 5. No new feature or API | **PASS** | The patch calls the driver's
existing map destructor. |
| 6. Applies to this tree | **PASS** | Exact preimage, clean
application, expected postimage, successful build. |

### Verification

- **Phase 1.** Located the exact subject in path-limited mainline
  history, read the full commit and trailers with `git show`, and
  verified mainline ancestry.
- **Phase 2.** Checked the hunk and `--numstat`. Read the parser, the
  reserve/append/free implementations, the scoped iterator definition,
  and `kfree()`'s null handling. [Map helpers](/home/sasha/linux-
  cve/drivers/pinctrl/pinctrl-utils.c:20) · [Scoped
  iterator](/home/sasha/linux-cve/include/linux/of.h:1556)
- **Phase 3.** Ran line-range blame, inspected the introducing commit
  and iterator conversion, checked release ancestry with `merge-base
  --is-ancestor`, and searched file, function-name, and author history
  with path limits.
- **Phase 4.** Ran `b4 dig -c`, `-a`, `-w`, and `-m`; read both revision
  mailboxes and searched by author and subject. Direct web opens and
  initial archive GET searches failed. The thread mailboxes and archive
  POST searches succeeded and supplied the reported results.
- **Phase 5.** Semcode was unavailable. Used `git grep`, `rg`, and
  direct source reads to trace registration, both probe paths, core
  error handling, and sibling destructors. [Core callback
  dispatch](/home/sasha/linux-cve/drivers/pinctrl/devicetree.c:172) ·
  [Recorded-map cleanup](/home/sasha/linux-
  cve/drivers/pinctrl/devicetree.c:50) · [Sibling Tegra
  cleanup](/home/sasha/linux-cve/drivers/pinctrl/tegra/pinctrl-
  tegra.c:200)
- **Phase 6.** Checked the release tag and Makefile, compared preimage
  and postimage hashes, ran `git apply --check`, and searched local
  history for an equivalent fix. The checkout's driver file remained
  unchanged.
- **Phase 7.** Checked `MAINTAINERS`, the latest 20 Tegra pinctrl
  directory commits, the driver's match table, and the PHY probe's
  legacy selection. [Legacy selection](/home/sasha/linux-
  cve/drivers/phy/tegra/xusb.c:1183)
- **Phase 8.** Checked Kconfig, the legacy DT example, and the driver-
  bind path and permissions. Built the patched driver and pinctrl
  utility objects using ARM `tegra_defconfig`. Ran the actual patched
  callback, parser, and map helpers in a host harness with DT and
  allocation stubs under AddressSanitizer and
  UndefinedBehaviorSanitizer. All six cases passed with balanced
  allocations: empty success, populated success, failure before
  allocation, failure with reserved storage and zero entries, failure
  after a mux entry, and failure after a completed child. This was an
  isolated test, with no physical-board run. [Test harness](/tmp/tegra-
  map-review.r6OiKnZ7/check.c)
- **Phase 9.** Compared the verified scope, resource ownership, test
  coverage, and local applicability against the [checked-out stable
  rules](/home/sasha/linux-cve/Documentation/process/stable-kernel-
  rules.rst:11).

**YES**

 drivers/pinctrl/tegra/pinctrl-tegra-xusb.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/drivers/pinctrl/tegra/pinctrl-tegra-xusb.c b/drivers/pinctrl/tegra/pinctrl-tegra-xusb.c
index c6a51bb212152..fb70f8aee56ba 100644
--- a/drivers/pinctrl/tegra/pinctrl-tegra-xusb.c
+++ b/drivers/pinctrl/tegra/pinctrl-tegra-xusb.c
@@ -248,10 +248,14 @@ static int tegra_xusb_padctl_dt_node_to_map(struct pinctrl_dev *pinctrl,
 						      &reserved_maps,
 						      num_maps);
 		if (err < 0)
-			return err;
+			goto err_free_map;
 	}
 
 	return 0;
+
+err_free_map:
+	pinctrl_utils_free_map(pinctrl, *maps, *num_maps);
+	return err;
 }
 
 static const struct pinctrl_ops tegra_xusb_padctl_pinctrl_ops = {
-- 
2.53.0

