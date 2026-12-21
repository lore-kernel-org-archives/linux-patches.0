Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797875353;
	b=BOccVUc/vSbz7YR6VIUgf035jBB1TAjAcgwe6vko7herI6LCnpM9JGoeITUF7xZU7iTo
	 d9ETyJm3zY9W5nMwEhC9FEj1sHQMabaTITEvk5qJlLZ5VM+noaNALo40Gg8JjtwQPpAsH
	 j7FsD2iFwkhkMFnOPWV4F/xpKMfmTyDuHGv9iAZDyQ7virxenh9U+Cn1cINHiWTBNtR+k
	 068uzTMht0JUqqNR33UuyvlARSglGHRLA+1Hm+gM6EWdGFmjUPl116/9PSNrHNHaMucXn
	 HxcMlOeZKjFD1HAkcidgt39FDNPf5738LqlKU2CY39WjdXwH0LT3vmtxLyrh5vAW6ew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797875353;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=3/U3LaCHIa9wFb+7Y2ZkCxOpiA13tCiGeW5rpcjDWdA=;
	b=H4chw2waQzWCJ4PbgW8DsEFa3HQ3GDBAZm3VZ19MtzRkGFCOkRS6Mt1W4W/YbRkhQFxX
	 LFwEJJtiNkWL6OOxTdHLOytjoru46HlVNazeaa2gR/KWePc7kkju/zxkuEO0L5tCL8iTe
	 twoIoP5k5fyqw5gYF6coVx4/3MfWJYmQfCUzayjX2IhxUPLjVYPWuURrsQQ3qoDTFfhHQ
	 holqoRSB0TwPp2McewssCumKH/18j0i5B5iXS7I7NK+oBY/81TchypDfNgx2T0oSko9pB
	 lBVRI3IoSb8tBmvvFYVlzEthH/9WF0JZ/9sWaNmdkGlnGq64B/oP6JvKECXTuTDSWbw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=otBRQ4SU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49334606BA67;
	Mon, 21 Dec 2026 17:49:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=otBRQ4SU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 455921F000DD;
	Mon, 21 Dec 2026 17:49:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797875353;
	bh=3/U3LaCHIa9wFb+7Y2ZkCxOpiA13tCiGeW5rpcjDWdA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=otBRQ4SU7stiyjxMpu91VRQj/RAP3YZXYD9Jec54eKZipIMPpBd2hMpupo2+Ys1TX
	 EcGaxh0URFgkPhtMBWUbeeo55JOR0/Yh0XMB853cjpsVXUSYV521B+97C+vk+ebDGU
	 ZHyxMO/kBtILgb0GyvpphSp8K+kqBDyMIzfcnt/HrdT6dqKFQdeVuTjqTlF9CRNmxW
	 8jJ1PQnrLFRNiw/HPI+9THuesScFxM4fNtothP+DQve/yV3Ejh++fc2RdVRbi33I2a
	 yo6no1cFN1HW38ayrxvFSJ7R6bzmNQ+nW4sgrV7Rg47XM9tWR1OswnOjY3a8qyBjxf
	 K45OcgaSj+5xA==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Xiaochun Li <lixiaochun@open-hieco.net>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Sasha Levin <sashal@kernel.org>,
	jirislaby@kernel.org,
	linux-serial@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.1] serial: core: Fix a potential NULL pointer dereference in uart_parse_earlycon()
Date: Mon, 21 Dec 2026 12:08:09 -0500
Message-ID: <20261221171316.1184659-1174-sashal@kernel.org>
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

From: Xiaochun Li <lixiaochun@open-hieco.net>

[ Upstream commit 9d3aedc075ebbf35f33cdc4221e02341760c0b9e ]

console=uart and console=pl011 can reach the preferred console matching
path without an options field when a comma is absent from the command
line. In that case uart_parse_earlycon() receives a NULL pointer and
immediately passes it to strncmp(), which triggers a NULL pointer
dereference during console matching.

Address this by returning -EINVAL when the options pointer is missing,
ensuring incomplete console arguments are cleanly rejected while
preserving the behavior of all valid earlycon-style command lines.

As this is a trusted string, this is not a real security issue at all as
it can not normally happen.

Signed-off-by: Xiaochun Li <lixiaochun@open-hieco.net>
Link: https://patch.msgid.link/20260806084827.16239-1-lixiaochun@open-hieco.net
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Backport `9d3aedc075eb` to the checked-out Linux v7.3.6 tree.** The
8250 console registration path can pass `NULL` to
`uart_parse_earlycon()`. The author documented a boot panic on that
path, and the same unchecked call is present locally. Both patch hunks
apply cleanly. The commit’s second example, bare `console=pl011`, does
not reach the parser through this checkout’s command-line matching path.
The verified 8250 case is sufficient. [Author’s panic report](https://lo
re.kernel.org/all/2d73c05e-8e5c-43bd-b6f1-a9a97b8631bd@open-hieco.net/)
· [Local 8250 matcher](/home/sasha/linux-
cve/drivers/tty/serial/8250/8250_core.c:495)

## Verification

### Phase 1 — Commit message

- **1.1 Record:** A path-limited history search located
  `9d3aedc075ebbf35f33cdc4221e02341760c0b9e`. `git show` identifies the
  subsystem as `serial: core`, the action as **Fix**, and the intent as
  preventing a NULL dereference in `uart_parse_earlycon()`.
- **1.2 Record:** The committed message has exactly three trailers, in
  order: `Signed-off-by: Xiaochun Li <lixiaochun@open-hieco.net>`,
  `Link:` to the v2 submission, and `Signed-off-by: Greg Kroah-Hartman
  <gregkh@linuxfoundation.org>`. It carries no `Fixes`, `Reported-by`,
  `Tested-by`, `Reviewed-by`, `Acked-by`, or stable `Cc` trailer. The
  submitted email has different trailers, recorded in Phase 4. [Linked s
  ubmission](https://patch.msgid.link/20260806084827.16239-1-
  lixiaochun@open-hieco.net)
- **1.3 Record:** The body says a missing comma can leave the options
  pointer NULL during preferred-console matching. The first `strncmp()`
  then reads through that pointer. The body identifies trusted boot
  input and claims no security impact. It gives neither a kernel version
  nor a crash trace. The mailing-list reply supplies both.
- **1.4 Record:** This is an explicit crash fix. The changed branch
  rejects a missing input before the first read.

### Phase 2 — Diff and fix quality

- **2.1 Record:** `git show --numstat -p` reports **one file, five
  insertions, one deletion** in `drivers/tty/serial/serial_core.c`. Only
  `uart_parse_earlycon()` and its kernel-doc change.
- **2.2 Record:** The first hunk documents that input `p` may be NULL
  when the entire options field is absent. The second returns `-EINVAL`
  in that case. Previously the first operation was `strncmp(p, "mmio,",
  5)`. The guard runs before any output parameter is written. [Local
  parser](/home/sasha/linux-cve/drivers/tty/serial/serial_core.c:2158)
- **2.3 Record:** The bug is a NULL read during console initialization.
  The local generic `strncmp()` reads the first byte of its argument
  when the count is nonzero. The author’s trace independently locates
  the fault in `strncmp()` with `uart_parse_earlycon()` as its caller.
  [String implementation](/home/sasha/linux-cve/lib/string.c:284) ·
  [Panic report](https://lore.kernel.org/all/2d73c05e-8e5c-43bd-b6f1-
  a9a97b8631bd@open-hieco.net/)
- **2.4 Record:** I applied the patch to a temporary copy of the local
  source and compiled the extracted parser in a host test harness. All
  **11 patched cases** passed with each setting of the parser’s
  endianness branch. They covered NULL input, empty and invalid strings,
  every accepted I/O prefix, and optional trailing fields. The same ten
  non-NULL cases passed against the original local function. On NULL
  input, the patched function returned `-EINVAL` and preserved all three
  output values. This was a function-level test with host library
  substitutes.

### Phase 3 — Git history

- **3.1 Record:** `git blame` attributes the unchecked first comparison
  to Peter Hurley’s `73abaf87f01b`. `git show` confirms it extracted the
  shared parser. `c7cef0a84912` then added the 8250 matcher that passes
  its options to that parser. Ancestry checks place both commits after
  v4.0 and in v4.1-rc1, v4.1, and local `HEAD`. The first released
  kernel with the verified path was **v4.1**.
- **3.2 Record:** The committed message has no `Fixes:` trailer. Both
  mailed revisions identify `73abaf87f01b`. Inspecting that commit
  confirmed the attribution. A path-limited search of subsequent changes
  found address-width and I/O-type updates. The local parser still
  contains the original unchecked comparison.
- **3.3 Record:** The last 20 local changes to `serial_core.c` include
  port removal, ioctl, registration, and I/O-type fixes. In particular,
  `499485a67fba` fixes a separate NULL dereference in
  `serial_core_unregister_port()`. The candidate is a standalone patch.
- **3.4 Record:** Path-limited author searches found no Xiaochun Li
  commit under `drivers/tty/serial/` on local `HEAD` and only this
  candidate on the inspected upstream branch. Local `MAINTAINERS` lists
  Greg Kroah-Hartman and Jiri Slaby for TTY and serial drivers. Greg is
  the candidate’s committer and final signatory. [Maintainer
  entry](/home/sasha/linux-cve/MAINTAINERS:27828)
- **3.5 Record:** The function-name history search, caller inspection,
  and application check found no prerequisite. The local parser already
  returns `-EINVAL` for unrecognized input, and its callers already
  handle a parse error.

### Phase 4 — Mailing-list investigation

- **4.1 Record:** `b4 dig -c` matched v2 by patch ID. `b4 dig -a` listed
  v1. Fetching both threads resolved that discrepancy: v1 and v2 exist,
  and both have the same patch ID as the commit. The author’s revision
  search found no later version. Greg asked how it was tested, and the
  author supplied a QEMU panic trace. Greg remarked on the issue’s long
  lifetime. Neither retrieved thread contained a technical NAK. Direct
  web fetches were blocked, but `b4` and its public-inbox client
  retrieved the messages. [v1 discussion](https://lore.kernel.org/all/20
  260806061011.9007-1-lixiaochun@open-hieco.net/) · [v2 submission](http
  s://lore.kernel.org/all/20260806084827.16239-1-lixiaochun@open-
  hieco.net/)
- **4.2 Record:** `b4 dig -w` identified Greg Kroah-Hartman, Jiri Slaby,
  John Ogness, `linux-kernel`, and `linux-serial` among the original
  recipients. Greg and Jiri replied. Neither supplied a formal review or
  testing trailer. [Review thread](https://lore.kernel.org/all/202608060
  61011.9007-1-lixiaochun@open-hieco.net/)
- **4.3 Record:** Xiaochun Li reported an x86-64 QEMU boot panic on
  v7.2-rc6. The trace runs from 8250 console initialization through
  preferred-console matching to the faulting string comparison, and ends
  in an idle-task panic. I found one first-hand reporter. Production
  incidence is **unverified**. [Author’s report and trace](https://lore.
  kernel.org/all/2d73c05e-8e5c-43bd-b6f1-a9a97b8631bd@open-hieco.net/)
- **4.4 Record:** Both revisions were single-patch submissions.
  Comparing their patch IDs confirmed identical code. The stated v2
  change was adding the stable `Cc`. [Revision notes](https://lore.kerne
  l.org/all/20260806084827.16239-1-lixiaochun@open-hieco.net/)
- **4.5 Record:** A public-inbox search scoped to the stable list
  returned v2 and the author’s follow-up. Greg’s automated reply to v1
  had flagged the missing stable trailer. I found no separate technical
  objection or personal maintainer recommendation for stable in those
  messages. [Automated
  reply](https://lore.kernel.org/all/2026080605-ambulance-
  cathedral-b39f@gregkh/) · [Follow-up](https://lore.kernel.org/stable/5
  3ba6f3e-9cf5-4af5-86de-9739709534f4@open-hieco.net/)

### Phase 5 — Callers and reachability

- **5.1 Record:** Diff inspection identified one modified function,
  `uart_parse_earlycon()`. No semcode tool was available. I used `git
  grep`, a source-tree search, and direct inspection.
- **5.2 Record:** There are three direct callers:
  `univ8250_console_match()` during 8250 console registration,
  `pl011_console_match()` during PL011 console matching, and
  `parse_options()` during early-console setup. Both matchers return
  `-ENODEV` on parser failure. [8250](/home/sasha/linux-
  cve/drivers/tty/serial/8250/8250_core.c:495) ·
  [PL011](/home/sasha/linux-cve/drivers/tty/serial/amba-pl011.c:2643) ·
  [Earlycon](/home/sasha/linux-cve/drivers/tty/serial/earlycon.c:86)
- **5.3 Record:** The parser uses `strncmp()` to select the I/O type,
  `simple_strtoull()` to decode the address, and `strchr()` to locate
  trailing options. The new guard precedes all three. There is no
  allocation, locking, or hardware access in the changed function.
  [Parser body](/home/sasha/linux-
  cve/drivers/tty/serial/serial_core.c:2161)
- **5.4 Record:** For the 8250 case, `console_setup()` obtains NULL from
  its comma search and stores it in the preferred-console entry. During
  `console_init()`, `univ8250_console_init()` calls
  `register_console()`. `try_enable_preferred_console()` forwards the
  stored pointer to the 8250 matcher, which accepts the `uart` name and
  calls the parser before looking up a port. This establishes boot-time
  reachability in this checkout. No ordinary unprivileged runtime path
  was identified. [Command-line parsing](/home/sasha/linux-
  cve/kernel/printk/printk.c:2663) · [Callback
  dispatch](/home/sasha/linux-cve/kernel/printk/printk.c:3915) · [8250
  registration](/home/sasha/linux-
  cve/drivers/tty/serial/8250/8250_core.c:534)
- **5.5 Record:** The ordinary earlycon path already checks `buf` before
  calling `parse_options()`. The PL011 example also needs qualification.
  I compiled the local `console_setup()` with host stubs and confirmed
  that bare `pl011` produces name `pl`, index `11`, and NULL options.
  `pl011_console_match()` rejects that name before calling the parser.
  [Earlycon guard](/home/sasha/linux-
  cve/drivers/tty/serial/earlycon.c:137) · [Name
  splitting](/home/sasha/linux-cve/kernel/printk/printk.c:2674) · [PL011
  name check](/home/sasha/linux-cve/drivers/tty/serial/amba-
  pl011.c:2640)

### Phase 6 — Applicability to this checkout

- **6.1 Record:** `git describe HEAD` returned **`v7.3.6`**, at
  `1a0388846138`. The Makefile independently gives version 7.3.6. The
  parser and callers inspected match `HEAD`. The unchecked comparison is
  present. [Makefile](/home/sasha/linux-cve/Makefile:2) · [Faulting
  comparison](/home/sasha/linux-
  cve/drivers/tty/serial/serial_core.c:2161)
- **6.2 Record:** `git apply --check --verbose` accepted both hunks with
  a 28-line offset. **Clean application, no edits required.** The
  working-tree source was unchanged by verification.
- **6.3 Record:** The candidate is not an ancestor of `HEAD`. A path-
  limited subject search found no equivalent fix, and direct inspection
  confirmed that neither the shared parser nor the 8250 matcher guards
  this input.

### Phase 7 — Subsystem context

- **7.1 Record:** **IMPORTANT — serial console support.** The affected
  code is shared serial-driver infrastructure used during console
  initialization. The demonstrated failure requires the 8250 console
  path. [8250 console configuration](/home/sasha/linux-
  cve/drivers/tty/serial/8250/Kconfig:70)
- **7.2 Record:** The latest 20 local commits under
  `drivers/tty/serial/` show active maintenance, including console
  selection, suspend/resume, and bounds fixes. Blame and release
  ancestry establish the age of this particular defect independently of
  that activity.

### Phase 8 — Impact and risk

- **8.1 Record:** The verified population is systems with built-in 8250
  console support where the driver proceeds to console registration.
  `CONFIG_SERIAL_8250_CONSOLE` depends on `CONFIG_SERIAL_8250=y`.
  [Kconfig](/home/sasha/linux-cve/drivers/tty/serial/8250/Kconfig:70)
- **8.2 Record:** The demonstrated condition is an incomplete, trusted
  boot-console argument encountered during registration. The failure
  requires no timing race. Its frequency in deployed systems and any
  unprivileged means of controlling that input are **unverified**.
- **8.3 Record:** **CRITICAL when triggered.** The reported failure
  stopped boot with a kernel panic. The evidence establishes an
  availability failure. It establishes no privilege escalation or
  disclosure. [Panic report](https://lore.kernel.org/all/2d73c05e-8e5c-
  43bd-b6f1-a9a97b8631bd@open-hieco.net/)
- **8.4 Record:** **High benefit for an affected boot, very low
  regression risk.** The guard routes one previously unsafe input into
  the matcher’s existing failure handling. Valid input follows the same
  instructions after the guard, and the comparison tests passed.

### Phase 9 — Stable decision

- **9.1 Record:** The evidence for backporting is the recorded panic,
  the same reachable fault in v7.3.6, clean application, and passing
  parser tests. The limiting factors are the malformed-input
  requirement, unknown production incidence, and the unsupported PL011
  command-line example. A full boot of the patched local kernel is
  **unverified**.
- **9.2 Record:** Applying the requested checklist to this checkout
  gives the following results. [Local stable rules](/home/sasha/linux-
  cve/Documentation/process/stable-kernel-rules.rst:6)

  | Criterion | Result | Evidence |
  |---|---|---|
  | Obviously correct and tested | PASS | Guard precedes the first read.
  Patched parser passed all 11 cases under both endianness settings. |
  | Fixes a real bug affecting users | PASS | First-hand panic trace and
  matching local 8250 call path. |
  | Fixes an important issue | PASS | Failure stops kernel boot. |
  | Small and contained | PASS | One function and its documentation,
  +5/−1 lines. |
  | No new feature or API | PASS | Existing signature and error
  convention. |
  | Applies to the local tree | PASS | Both hunks passed `git apply
  --check`. |

- **9.3 Record:** No exception category is needed. This qualifies as a
  boot-crash fix.
- **9.4 Record:** The verified 8250 panic and the narrow, tested guard
  justify backporting this commit to v7.3.6.

**YES**

 drivers/tty/serial/serial_core.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/drivers/tty/serial/serial_core.c b/drivers/tty/serial/serial_core.c
index d13812e795cb2..f56ea06bb90e6 100644
--- a/drivers/tty/serial/serial_core.c
+++ b/drivers/tty/serial/serial_core.c
@@ -2142,7 +2142,8 @@ EXPORT_SYMBOL_GPL(uart_console_write);
 
 /**
  * uart_parse_earlycon - Parse earlycon options
- * @p:	     ptr to 2nd field (ie., just beyond '<name>,')
+ * @p:	     ptr to 2nd field (ie., just beyond '<name>,'); %NULL if
+ *	     no console options were supplied
  * @iotype:  ptr for decoded iotype (out)
  * @addr:    ptr for decoded mapbase/iobase (out)
  * @options: ptr for <options> field; %NULL if not present (out)
@@ -2162,6 +2163,9 @@ EXPORT_SYMBOL_GPL(uart_console_write);
 int uart_parse_earlycon(char *p, enum uart_iotype *iotype,
 			resource_size_t *addr, char **options)
 {
+	if (!p)
+		return -EINVAL;
+
 	if (strncmp(p, "mmio,", 5) == 0) {
 		*iotype = UPIO_MEM;
 		p += 5;
-- 
2.53.0

