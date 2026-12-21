Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873438;
	b=Bu0DwfbYT7TJuT131fwKLzCm+hYDzNK6HcyHp7c50dT7MCfECzobABIVKkIQjFDQ+iU1
	 ggcsCt7R5s51Rg93RFuZkCn73YIWq8tvdKTGmkgDJu82oA/JnbadJpDeZGPYspMV9JKjn
	 VVzqX7rP3ubP8G2MyJkqwfo0O5hlVoq18HnRt0l/BL1J7x4dmUlzJwd+wX5wPFpaFHYCN
	 9JZLx9kus/G51BV+FLxxY78bsuQmSXWObcWmaqnOpz+dVJWofxLmpG9B5TJ0g/59mYgSh
	 fNDpTjXo+TDB8q5wmR4JTyumOjuQ+JZsPP43L9xLK1jPAMiK28vRO+eoyeHhcXmkfkg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873438;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=jARK5BhyOk16WdbpPdjLbDu06z6VLLjQs/vCGLEyaJ4=;
	b=B+3oyPZJzVTbRHnYYa6rSbGX+FWmniWi5hSReNoHt9SC0Um2+bTJu7c4Qm5febqlvs8q
	 ysQlbeqblw2td35RGHvMrGapNwWKkWckC2+2WvWbLS4j03bNedG+X65T1XhoxqJCwjiNk
	 PDgmQNdPaZpt3YMLGEkn2ZGF8VQyEPPDAj+3fwfwX4sXKOLDEA+VsXgxLt0GRafM/4mi4
	 QC/s9G3j+OIzaCx22Cda479BI6PUHS55w/xpUN+8GwWytDeA+e4g0q6xVeIynBeU5KHvk
	 BFXAH9EeqCKvGUKjrYvlS0wj49cwjDuqDKyqDymoTKB5+uJKYnReAwJh2CVK/42tEkQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BDGxjaK9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B1A1606F9C1;
	Mon, 21 Dec 2026 17:17:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BDGxjaK9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E98C81F008B3;
	Mon, 21 Dec 2026 17:17:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797873437;
	bh=jARK5BhyOk16WdbpPdjLbDu06z6VLLjQs/vCGLEyaJ4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=BDGxjaK9NYnv1TIfu3wkTP6w6/dmw7ZM0OfHGyd1rDJzY/IuVUlZq12Y9H4rchcbS
	 9S+8e9nbu5Mghyaqd0ineFUTVTnCeR0KHCSQLLX7yFDoiyWwkA7lIejSIG0MMCKXkh
	 7Hyou0YDxVgMQjOlJqpOYXzhgOA6+H41ITn8fjYRVHRmWSTcra1Gjg/bD6l/RO4Kys
	 SJPh3qmcCkq5jObm2fiOkarnRb6wpL2Pcebu4XUDTxmvVoxQkCDMToIf3VHVtHqxxi
	 +Bz6K65bq7yCSMFud/7Cn9x6Ud8UD/VkfTsAei2ClFY39Jxyp9W76FByVJJWCrzFPg
	 FTtnAsxEhSeFw==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Jakub Kicinski <kuba@kernel.org>,
	Ivan Vecera <ivecera@redhat.com>,
	Sasha Levin <sashal@kernel.org>,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.12] dpll: do not truncate the requested pin frequency before checking it
Date: Mon, 21 Dec 2026 11:50:43 -0500
Message-ID: <20261221171316.1184659-128-sashal@kernel.org>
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

From: Jakub Kicinski <kuba@kernel.org>

[ Upstream commit 7f92b7f381ffa83800bba6d535ac36a764f3abeb ]

DPLL_A_PIN_FREQUENCY is a u64 on the wire and dpll_pin_freq_set() keeps it
as one, but dpll_pin_is_freq_supported() takes a u32 while the ranges it
compares against are u64. The supported-frequency check therefore only
looks at the low 32 bits, and the full value is what reaches the driver.

Nothing is hitting this today. Reaching it at all needs a pin-set above
U32_MAX, which no sane caller sends, and the outcome is mild: a pin
advertising 10 kHz accepts 0x1_0000_2710, ice narrows it straight back to
10 kHz in ice_dpll_pin_freq_set(), so the hardware still ends up on an
advertised frequency and only the "frequency is not supported by the
device" rejection goes missing. The other direction - a legitimate request
above U32_MAX wrapping out of the pin's range - needs a driver advertising
such a range, and none does; zl3073x_pin_check_freq() refuses one outright.

So this is types rather than a live bug. Widen the check to match the
attribute, the ranges and the driver callback instead of adding a U32_MAX
rejection, so that the second case stays right if such a driver appears.
dpll_pin_esync_set() already keeps u64 throughout its equivalent loop.

Reviewed-by: Ivan Vecera <ivecera@redhat.com>
Link: https://patch.msgid.link/20260924231211.568213-2-kuba@kernel.org
Signed-off-by: Jakub Kicinski <kuba@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

I recommend backporting `7f92b7f381ff` to the checked-out **Linux
v7.3.6** tree. An unsupported frequency can pass validation and change a
physical clock output. On ZL3073x, it can also leave embedded sync
enabled at a carrier frequency where the driver can no longer disable it
through DPLL. The one-line fix rejects the request before either change
occurs. [DPLL validation](/home/sasha/linux-
cve/drivers/dpll/dpll_netlink.c:1106) · [ZL3073x output
setter](/home/sasha/linux-cve/drivers/dpll/zl3073x/dpll.c:1040)

### Phase 1 — Commit message

| Step | Record: |
|---|---|
| 1.1 | Subsystem `dpll`. Action “do not truncate.” The stated intent is
to validate the entire requested pin frequency. |
| 1.2 | The complete trailers are `Reviewed-by: Ivan Vecera
<ivecera@redhat.com>`, `Link:` to the original submission, and `Signed-
off-by: Jakub Kicinski <kuba@kernel.org>`. [Original submission](https:/
/patch.msgid.link/20260924231211.568213-2-kuba@kernel.org) |
| 1.3 | The author describes a `u64` request narrowed to `u32` for
validation, followed by dispatch of the original `u64` to the driver.
The stated symptom is a missing rejection. The message gives an
arithmetic example, identifies no affected release, and reports no
observed failure. |
| 1.4 | This is a functional fix despite the message characterizing it
as type consistency. The local setter can reach a hardware write after
validating a different value from the one requested. |

### Phase 2 — Diff

| Step | Record: |
|---|---|
| 2.1 | One file, `drivers/dpll/dpll_netlink.c`, with one insertion and
one deletion. The only function changed is
`dpll_pin_is_freq_supported()`. |
| 2.2 | Before the change, the helper compares the low 32 bits with the
advertised minimum and maximum. Afterward, it compares the full request
against the same inclusive bounds. On failure, the existing setter
returns `-EINVAL` before calling the driver. |
| 2.3 | Integer narrowing causes incorrect range validation. A request
above `U32_MAX` can alias an advertised frequency. It can also cause a
false rejection in a hypothetical range above `U32_MAX`, although I
found no such range on a writable local pin. |
| 2.4 | Widening the private parameter matches the Netlink attribute,
both bounds, and the driver callback. Requests representable in `u32`
compare identically. The change introduces no lock, allocation, or
public interface. [Helper](/home/sasha/linux-
cve/drivers/dpll/dpll_netlink.c:611) · [Range type](/home/sasha/linux-
cve/include/linux/dpll.h:163) |

### Phase 3 — Git history

| Step | Record: |
|---|---|
| 3.1 | Blame identifies `9d71b54b65b1f`, “dpll: netlink: Add DPLL
framework base functions.” Its original source already paired a `u64`
caller with the `u32` helper. It first appeared in the v6.7 development
cycle and is an ancestor of this checkout. |
| 3.2 | There is no `Fixes:` trailer to follow. I verified the
introducing commit directly. |
| 3.3 | `20f6677234d81` changed frequency-setting behavior,
`830ead5fb0c58` changed pin-property access, and `84e85c325e5ed` changed
owner lookup. The narrow parameter survived all three. |
| 3.4 | Jakub Kicinski is a listed networking maintainer and previously
authored DPLL changes, including `d798162eb364d` on reference-sync
validation. Ivan Vecera is a listed DPLL reviewer and ZL3073x
maintainer. [DPLL maintainers](/home/sasha/linux-cve/MAINTAINERS:7914) ·
[ZL3073x maintainers](/home/sasha/linux-cve/MAINTAINERS:18030) |
| 3.5 | The patch references no prerequisite. The existing caller and
range fields already use `u64`, and the candidate’s pre-change file is
byte-for-byte identical to the file at `HEAD`. |

### Phase 4 — Mailing lists

| Step | Record: |
|---|---|
| 4.1 | `b4 dig` matched the patch by patch ID. It found v1, submitted
September 24, 2026, as patch 1/3 for `net-next`. Vecera replied with his
review. The retrieved thread contained no objection, revision request,
or stable nomination. [Review reply](https://lore.kernel.org/netdev/702b
7b8a-d9a2-4ceb-9013-b94aeaf85ee8@redhat.com/) |
| 4.2 | Original recipients included `netdev`, the three listed DPLL
maintainers Vadim Fedorenko, Arkadiusz Kubalewski, and Jiri Pirko, and
reviewer Ivan Vecera. Vecera supplied the recorded review. |
| 4.3 | The link leads to the patch submission. The cover letter
attributes discovery to a Netlink specification scan. I found no field
report, affected-user count, or hardware test of this particular fix in
the thread. [Cover letter](https://lore.kernel.org/netdev/20260924231211
.568213-1-kuba@kernel.org/) |
| 4.4 | Patches 2 and 3 concern Netlink specification padding and a
reference to an undefined DPLL mode. Neither supplies code used by patch
1. |
| 4.5 | I found no stable-specific discussion of this defect. A broader
archive query returned two July release messages predating the
submission. Direct archive access was incomplete, so this is a search
result rather than an exhaustive finding. |

### Phase 5 — Code semantics

| Step | Record: |
|---|---|
| 5.1 | The modified function is the private range predicate
`dpll_pin_is_freq_supported()`. |
| 5.2 | Its sole caller is `dpll_pin_freq_set()`, in the Netlink pin-
configuration path. |
| 5.3 | The helper calls no functions. It reads the pin’s range array.
After a successful check, the caller resolves the owning DPLL, reads the
current frequency, and can invoke `ops->frequency_set()` with the
original request. |
| 5.4 | The userspace path is `DPLL_CMD_PIN_SET` →
`dpll_nl_pin_set_doit()` → `dpll_pin_set_from_nlattr()` →
`dpll_pin_freq_set()`. The pre-handler checks pin availability. Generic
Netlink requires `CAP_NET_ADMIN` in the initial user namespace.
[Operation](/home/sasha/linux-cve/drivers/dpll/dpll_nl.c:151) ·
[Permission check](/home/sasha/linux-cve/net/netlink/genetlink.c:1182) ·
[Namespace check](/home/sasha/linux-cve/net/netlink/af_netlink.c:883) |
| 5.5 | The sibling `dpll_pin_esync_set()` already compares at full
width. I found writable frequency callbacks in ICE, PTP OCP, and
ZL3073x. ICE narrows before programming hardware. PTP OCP independently
compares the full request with its selector table. ZL3073x filters
oversized values when constructing its advertised list, but its output
setter relies on the core to validate each request.
[ICE](/home/sasha/linux-
cve/drivers/net/ethernet/intel/ice/ice_dpll.c:210) · [PTP
OCP](/home/sasha/linux-cve/drivers/ptp/ptp_ocp.c:4982) · [ZL3073x
property filter](/home/sasha/linux-cve/drivers/dpll/zl3073x/prop.c:331)
|

### Phase 6 — Local applicability

| Step | Record: |
|---|---|
| 6.1 | `git describe HEAD` returned `v7.3.6`, at `1a0388846138e`. The
narrow helper is present at line 611 and its full-width caller at line
1100. |
| 6.2 | `git apply --check --verbose` passed without adjustment. The
patched translation unit also compiled against this checkout’s headers
with DPLL enabled for the build. |
| 6.3 | I found no equivalent core fix. Local commit `9a247ad49dd20`
excludes zero from ZL3073x’s advertised list. `63f66c8d5ef0c` makes
embedded sync follow carrier changes. Both address distinct issues. The
latter is directly relevant to the consequence below. |

### Phase 7 — Subsystem context

| Step | Record: |
|---|---|
| 7.1 | **IMPORTANT**, scoped to the DPLL hardware clock-management
subsystem. The affected operation configures a registered pin. |
| 7.2 | The local 20-commit subsystem history shows active work on
reference-sync validation, pin ownership, output divisors, and embedded
sync. The narrow helper predates those changes. |

### Phase 8 — Impact and risk

| Step | Record: |
|---|---|
| 8.1 | Exposure is hardware- and configuration-specific. It concerns
administrators or management software configuring writable DPLL pins. |
| 8.2 | The verified false acceptance requires a request above `U32_MAX`
whose low bits match an advertised range. It is independent of timing.
An unprivileged caller cannot issue the operation, and I found no
evidence establishing how often management software sends such values. |
| 8.3 | **MEDIUM severity, functional hardware misconfiguration.** On a
non-N-divided ZL3073x output with embedded sync enabled, an oversized
request that aliases 1 Hz can select the 1 Hz carrier. The driver
computes the divider from `(u32)frequency` but tests the full `frequency
== 1` to disable embedded sync. It therefore keeps embedded sync enabled
and can commit that state. At 1 Hz the driver’s eSync getter returns
`-EOPNOTSUPP`, which also blocks the ordinary DPLL eSync setter. The
local binding documents an output with eSync control and advertised
rates of 1 Hz and 10 kHz. This is a source-verified consequence, without
a hardware reproduction. [Binding example](/home/sasha/linux-
cve/Documentation/devicetree/bindings/dpll/microchip,zl30731.yaml:82) ·
[Output setter](/home/sasha/linux-cve/drivers/dpll/zl3073x/dpll.c:1037)
· [Hardware commit](/home/sasha/linux-
cve/drivers/dpll/zl3073x/out.c:137) · [eSync getter](/home/sasha/linux-
cve/drivers/dpll/zl3073x/dpll.c:903) |
| 8.4 | The benefit is narrow but concrete: an invalid management
request fails before it can retune an output or leave its sync
configuration inconsistent. Regression risk is very low because all
currently advertised writable rates fit in `u32` and retain their
existing comparison results. |

### Phase 9 — Synthesis

**9.1 Record:** The strongest evidence for backporting is the reachable
hardware write, the ZL3073x mixed-width decision, and the exact one-line
correction. The strongest evidence against is the unusual privileged
input and the absence of a reported incident. Field incidence and
physical behavior under this particular request remain unverified. The
decision rests on the local control flow and register-write path.

**9.2 Record:**

| Stable criterion | Result | Evidence |
|---|---|---|
| Obviously correct and tested | PASS | Patched object compiled. Twelve
isolated before/after range cases passed, including inclusive bounds and
values on both sides of `U32_MAX`. |
| Fixes a real user-visible bug | PASS | An unsupported request can
succeed and program a different carrier. |
| Important issue | PASS | The local driver can commit an inconsistent
clock-output configuration. |
| Small and contained | PASS | One parameter type in one private helper,
`+1/−1`. |
| No new feature or API | PASS | The existing `u64` request and range
contract is preserved. |
| Applies to this tree | PASS | Exact source preimage and clean
application check. |

**9.3 Record:** No exception category is needed. This is an input-
validation fix.

**9.4 Record:** The hardware configuration consequence justifies the
backport to v7.3.6 even without relying on a future driver or an
unverified field incident.

### Verification

- **Phase 1.** Located the subject with path-limited history and read
  the complete commit with `git show`. Checked the subject, author,
  body, and every trailer against the submission.
- **Phase 2.** Inspected the commit diff, blob diff, line counts,
  Netlink policy, range definitions, and callback signature. `git show
  --check` reported no errors.
- **Phase 3.** Blamed the helper and caller, read the introducing
  source, checked ancestry with `git merge-base --is-ancestor`, and
  searched path-limited file, function, and author histories. Checked
  author and reviewer roles in `MAINTAINERS`.
- **Phase 4.** Ran `b4 dig` in default, `-a`, `-w`, and `-m` modes and
  read the eight-message thread. Direct web fetches failed and direct
  archive queries returned HTTP 403. The `b4` retrieval succeeded. List-
  filtered archive searches returned unrelated July messages or no
  match, with some archive requests also returning HTTP 503.
- **Phase 5.** Semcode was unavailable. Source searches identified the
  caller, dispatch and capability checks, sibling validation loop,
  driver registrations, frequency tables, and callback implementations.
- **Phase 6.** Checked the version, `HEAD` blob identity, relevant
  working files, and local fix history. Ran the clean application check
  and compiled the patched `dpll_netlink.o` in a temporary directory.
- **Phase 7.** Read the DPLL Kconfig, Makefile, maintainer entry, and 20
  most recent path-limited subsystem commits.
- **Phase 8.** Traced ZL3073x from advertised properties through divisor
  and eSync selection to the register write. Checked the getter, core
  eSync setter, and binding example. Compiled and ran the 12-case
  comparison test using the actual old and new helper bodies. Physical
  hardware behavior and field frequency were not measured.
- **Phase 9.** Compared the verified impact, test results, scope, and
  clean application against the checked-out [stable kernel
  rules](/home/sasha/linux-cve/Documentation/process/stable-kernel-
  rules.rst:10).

**YES**

 drivers/dpll/dpll_netlink.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/dpll/dpll_netlink.c b/drivers/dpll/dpll_netlink.c
index fb24fd53f2e19..e5380d95f238b 100644
--- a/drivers/dpll/dpll_netlink.c
+++ b/drivers/dpll/dpll_netlink.c
@@ -608,7 +608,7 @@ dpll_msg_add_pin_ref_sync(struct sk_buff *msg, struct dpll_pin *pin,
 	return -EMSGSIZE;
 }
 
-static bool dpll_pin_is_freq_supported(struct dpll_pin *pin, u32 freq)
+static bool dpll_pin_is_freq_supported(struct dpll_pin *pin, u64 freq)
 {
 	int fs;
 
-- 
2.53.0

