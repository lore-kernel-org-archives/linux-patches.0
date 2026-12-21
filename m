Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797875081;
	b=U76XVHeIiHMB/09B0KurqW+KOFbMfqiIkOIAQel9nRz3xQQ7F5cFYp3gS2LJKnuxjNOO
	 17KjIZ/DZMVFuuMopBAlxHS+s1Wo8iRpZNRtNC0r9tSm/g8KndI8slNQF4HKeY3pZH2xa
	 n+aVMZZ5kcGj1WpTDPZE5xdlFwHdrfpmTkh33CWelsztLsf2TeN4QlTtCsCITg5CV1m4I
	 li4oYF5DNOlWeNWjVJ6ScRez109yare92BGawGKh27X6WwmQkKZjDIs97MA2ByXUjz2r4
	 WuEi1/iWw+y6nLXNX+it1giFzojldBWiPboEai93Vv4ycbEOiGWNlnaFy/OXuzE41vw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797875081;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=hP9lplZPqUyFrvrhaC8dzSmhv3hmcetEKsJcTgG1RPA=;
	b=db1gPPCWwKIOOTXXPkw+Czytk4le65Nkl1JAVWqgIYPzFFQ6JwreAW1wvvSewkKiupFr
	 GDIY7JsC2yB+t9NJ24dWEs1szXepAIC/oVE8Og/qaQbYKeTScJTof04+OLbMbssZw+KdK
	 VQzv87rPGdQptUSpRr/j+y3FAZlMNKk3jqonxVuVzx+YNGVvRWfuaKROFep9lhwGh47bJ
	 62AhGeb7L51YOmV9IJLf2/OsysCPwwZjIPa5unsi9fkuxOby7YVXkKEYEEP7rNMeH+maV
	 htocX9svenV2DfD+JRqyv11BiwU1NdKHw8tkyS0NnTz/Ii2oAKOKATHuKZUANOuDR+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=f1tru8QO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F35B76073534;
	Mon, 21 Dec 2026 17:44:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=f1tru8QO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DD7B11F000D9;
	Mon, 21 Dec 2026 17:44:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797875080;
	bh=hP9lplZPqUyFrvrhaC8dzSmhv3hmcetEKsJcTgG1RPA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=f1tru8QO6Qjst5dUYh0mCKCm+Uw4+PYo6dDEINLa4rUhAuOdT/zaTi0YR/Ii+93ih
	 4TU1s0/iCySE39y+G2YGF6zswCSIic+SVef3C1mxEyqXfLfUYy01xku46XdRumE02R
	 TZYb7DBRzMsnV8x9uLj7tkcC+51mPh3T0yiDVc97Z+RnD/BgkQ9gjkJlc/41iKcoIX
	 Nq1CW3XiPTaev0EisxJASGXUOJRRFcnXraN9d4NpUXVN8UxwQklco+Mji4laO2QHyp
	 KKNkrUugujSL0OLoohe3V+4kF00xN+gIIU3ta4ZrNmYXRPGT7cAIIJ03QuxZGaKnSN
	 88IkVQ8MiXbrg==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Vlatko Kosturjak <vlatko.kosturjak@gmail.com>,
	"Rafael J. Wysocki" <rafael.j.wysocki@intel.com>,
	Sasha Levin <sashal@kernel.org>,
	rafael@kernel.org,
	linux-acpi@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.1] ACPI: OSL: Use vsnprintf() in acpi_os_vprintf()
Date: Mon, 21 Dec 2026 12:05:45 -0500
Message-ID: <20261221171316.1184659-1030-sashal@kernel.org>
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

From: Vlatko Kosturjak <vlatko.kosturjak@gmail.com>

[ Upstream commit 412746bb6652ddc6fa435bc11a9b1253d63bf8a6 ]

acpi_os_vprintf() formats every ACPICA diagnostic into a 512-byte static
buffer with an unbounded vsprintf():

    static char buffer[512];

    vsprintf(buffer, fmt, args);

ACPICA interpolates table-derived namespace paths into its messages, so the
length is driven by table content. A malformed ACPI table can therefore
produce a diagnostic longer than the buffer and overwrite whatever follows
it.

From the System.map of an x86_64_defconfig build, acpi_ioremap_lock sits 624
bytes into that buffer - 112 bytes past its end - so bytes 624..631 of an
over-long message land on the mutex's owner field, which __mutex_lock() then
dereferences.

The overwritten bytes are attacker-influenced but not attacker-controlled:
they are printable ASCII from a NUL-terminated string, so the resulting
pointer is always non-canonical and always faults. This is a reliable denial
of service, not a demonstrated pointer-control primitive.

Because acpi_tb_load_namespace() parses the DSDT and every SSDT during
acpi_init(), a table supplied by firmware triggers this in PID 1 inside
do_one_initcall(), panicking the kernel before userspace exists.

Bound the write with vsnprintf(). Truncating a diagnostic is strictly better
than corrupting adjacent kernel objects.

Tested on pristine Linux 7.2.2 - tag: v7.2.2., Stock x86_64_defconfig
(no KASAN, no debug options), table supplied by firmware via
"qemu -acpitable":
[    0.022259] ACPI: SSDT 0x000000003FFE1C52 000640 (v01 _ASUS_
Notebook 00000005 MSFT 0100000D)
[    0.353684] Oops: general protection fault, probably for
non-canonical address
               0x41435f2e345f2e64: 0000 [#1] SMP NOPTI
[    0.353727] RIP: 0010:__mutex_lock.constprop.0+0xbd/0xa40
[    0.353727] RAX: 41435f2e345f2e30 RBX: 00000000fed00000
[    0.353727] R15: ffffffff8c248530
[    0.353727] Call Trace:
[    0.353727]  acpi_os_map_iomem
[    0.353727]  acpi_ex_system_memory_space_handler
[    0.353727]  acpi_ev_address_space_dispatch
[    0.353727]  acpi_ex_access_region
[    0.353727]  acpi_ex_read_data_from_field
[    0.353727]  acpi_ex_resolve_node_to_value
[    0.353727]  acpi_ds_evaluate_name_path
[    0.353727]  acpi_ps_parse_loop
[    0.353727]  acpi_ps_execute_method
[    0.354729] Kernel panic - not syncing: Attempted to kill init!
exitcode=0x00000009

RAX is the corrupted owner; the faulting address is RAX + 0x34.
R15 matches acpi_ioremap_lock. On a KASAN build the overflow is
reported directly as:
BUG: KASAN: global-out-of-bounds in string.

Signed-off-by: Vlatko Kosturjak <vlatko.kosturjak@gmail.com>
[ rjw: Subject tweak ]
Link: https://patch.msgid.link/CAPAw8HEMdsNN6WhizHkv2Orp2pkQ2-g009XCGFnKnhXoRhcKZQ@mail.gmail.com
Signed-off-by: Rafael J. Wysocki <rafael.j.wysocki@intel.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

Backport `412746bb6652` to this checkout, **Linux v7.3.6**. Its ACPI
logger writes into a 512-byte array without passing the array’s size to
the formatter. The patch applies cleanly, builds with the local x86-64
configuration, and passed a boundary test using the patched logging
function and this tree’s kernel `vsnprintf()`.

### Phase 1 — Commit message

| Step | Record: |
|---|---|
| 1.1 Subject | Subsystem `ACPI: OSL`. Action verb `Use`. The stated
intent is to bound diagnostic formatting in `acpi_os_vprintf()`. |
| 1.2 Tags | `Signed-off-by: Vlatko Kosturjak
<vlatko.kosturjak@gmail.com>` and `Signed-off-by: Rafael J. Wysocki
<rafael.j.wysocki@intel.com>`. The `[ rjw: Subject tweak ]` annotation
records a title edit. There are no `Fixes`, `Reported-by`, `Tested-by`,
`Reviewed-by`, `Acked-by`, or stable `Cc` trailers. The sole `Link`
identifies the [original submission](https://patch.msgid.link/CAPAw8HEMd
sNN6WhizHkv2Orp2pkQ2-g009XCGFnKnhXoRhcKZQ@mail.gmail.com). |
| 1.3 Body | The author reports that a firmware-derived namespace path
produced an overlong diagnostic. On the reported v7.2.2 x86-64 build,
adjacent memory corruption led to a mutex fault and a panic before
userspace started. The author also reports a KASAN global-out-of-bounds
finding. The exact adjacent object and crash sequence are specific to
the reported build. |
| 1.4 Hidden fix | The neutral subject understates the impact. The body
explicitly describes a memory-safety fix, and the local source confirms
the missing destination bound. |

### Phase 2 — Diff and correctness

| Step | Record: |
|---|---|
| 2.1 Inventory | One file, `drivers/acpi/osl.c`, one insertion and one
deletion. The sole hunk changes `acpi_os_vprintf()`. |
| 2.2 Code flow | The old call uses `vsprintf(buffer, fmt, args)`. In
this kernel, `vsprintf()` delegates to `vsnprintf()` with `INT_MAX`. The
patch passes `sizeof(buffer)` instead. Formatting occurs before debugger
or kernel-log routing, so the bound covers both routes. |
| 2.3 Mechanism | A formatted result of 512 characters already exceeds
the array once its terminator is included. With the patch, the formatter
stores at most 511 characters and a terminating NUL. [Local OSL
call](/home/sasha/linux-cve/drivers/acpi/osl.c:162) · [Kernel
formatter](/home/sasha/linux-cve/lib/vsprintf.c:2978) |
| 2.4 Quality | The bound comes directly from the array declaration. The
caller discards the formatter’s return value, so truncation cannot
supply an oversized length to a downstream consumer. The observable
trade-off is the loss of the tail of an oversized diagnostic. |

### Phase 3 — Git history

| Step | Record: |
|---|---|
| 3.1 Blame | Both the array and the unbounded call trace to
`1da177e4c3f41`, the initial Git import tagged `v2.6.12-rc2`, which is
an ancestor of local `HEAD`. This establishes the earliest Git evidence.
The original pre-Git introduction is unknown. |
| 3.2 Fixes target | No `Fixes` trailer identifies a target. Blame and
direct inspection establish local applicability. |
| 3.3 File history | `83f5ad58daf15` added the format-checking
attribute. `abc4b9a53ea81` changed log-level handling. Neither bounded
the write. The candidate is a standalone change. |
| 3.4 Author | The path-limited author search through the candidate
found this submission and no earlier `drivers/acpi/` commit by Vlatko
Kosturjak. `MAINTAINERS` lists Rafael J. Wysocki, the committer and
second signatory, as ACPI maintainer. [ACPI
maintainership](/home/sasha/linux-cve/MAINTAINERS:278) |
| 3.5 Prerequisites | The local tree provides the required `vsnprintf()`
declaration and implementation. The candidate’s parent and local `HEAD`
have the identical `osl.c` blob, `ed2162a97bd2`. No prerequisite or
adaptation is needed. |

### Phase 4 — Mailing list and report

| Step | Record: |
|---|---|
| 4.1 Discussion | `b4 dig` recovered one v1 submission and one reply.
Rafael acknowledged applying it upstream. The thread contains no
objection, requested revision, or stable nomination. The submitted and
committed diffs have the same patch ID after rejoining a mail-wrapped
hunk header. [Maintainer reply](https://lore.kernel.org/linux-
acpi/CAJZ5v0iOvjTz5viMUwAovjiMi80eaS-
YxU8Uu5yL+2a4oggDWA@mail.gmail.com/) |
| 4.2 Recipients | `b4 dig -w` listed Vlatko Kosturjak, `linux-
acpi@vger.kernel.org`, Rafael J. Wysocki, and Len Brown. Local
`MAINTAINERS` identifies Brown as an ACPI reviewer. The thread records a
reply from Wysocki. |
| 4.3 Bug report | The submission itself contains the boot panic trace
and KASAN report. It documents one author’s testing. I found no
independent reproduction in the thread or separate linked bug ticket.
[Original report](https://patch.msgid.link/CAPAw8HEMdsNN6WhizHkv2Orp2pkQ
2-g009XCGFnKnhXoRhcKZQ@mail.gmail.com) |
| 4.4 Series | `b4 dig -a` identified one unnumbered patch at v1. No
companion patch or later revision surfaced. |
| 4.5 Stable discussion | The stable archive returned HTTP 403, and
targeted indexed searches yielded no matching discussion. Stable-list
history remains unverified and carries no weight in the verdict. |

### Phase 5 — Callers and reachability

| Step | Record: |
|---|---|
| 5.1 Function | `acpi_os_vprintf()` is the sole modified function. |
| 5.2 Callers | Direct kernel callers are `acpi_os_printf()` in `osl.c`,
the two debug-print functions in `utdebug.c`, the three predefined-
object diagnostic functions in `uterror.c`, and the seven error,
exception, warning, information, and BIOS diagnostic functions in
`utxferror.c`. |
| 5.3 Callees | The function formats first. Depending on the build and
output route, it then uses `kdb_printf()`, `acpi_debugger_write_log()`,
or `printk_get_level()` and `printk()`. |
| 5.4 Reachability | The local boot path is `acpi_init()` →
`acpi_bus_init()` → `acpi_load_tables()` → `acpi_tb_load_namespace()` →
namespace table loading and parsing. ACPICA’s namespace-error code
builds a pathname and passes it through `acpi_os_printf()` to the
affected formatter. This establishes a firmware-driven path before
userspace. An unprivileged userspace trigger was not established. [Boot
initialization](/home/sasha/linux-cve/drivers/acpi/bus.c:1366) · [Table
loading](/home/sasha/linux-cve/drivers/acpi/acpica/tbxfload.c:158) ·
[Pathname diagnostic](/home/sasha/linux-
cve/drivers/acpi/acpica/uterror.c:207) |
| 5.5 Similar patterns | The ACPI subtree search found this as the sole
literal `vsprintf()` call under `drivers/acpi/`. The application-only
`vprintf()` in ACPICA’s `utprint.c` provides a nearby example of passing
the static print buffer’s size. |

### Phase 6 — Local applicability

| Step | Record: |
|---|---|
| 6.1 Presence | `git describe HEAD` returned `v7.3.6`, at
`1a0388846138`. Both committed and working-tree source contain the
unbounded call at `drivers/acpi/osl.c:162`. |
| 6.2 Backport difficulty | `git apply --check --verbose` succeeded. The
patched `osl.o` also compiled against this checkout’s configured kernel
headers. |
| 6.3 Equivalent fixes | The local source still passes no object-size
bound. File history and searches for formatter and overflow fixes found
no equivalent repair. |

### Phase 7 — Subsystem context

| Step | Record: |
|---|---|
| 7.1 Criticality | **IMPORTANT.** The ACPI OS Services Layer is shared
by ACPICA diagnostics. Kbuild includes `osl.o` with `CONFIG_ACPI`, which
is enabled in the local x86-64 configuration. |
| 7.2 Activity | The latest 20 local `drivers/acpi/` history entries
include parser, table-loading, lifetime, and driver fixes. The subsystem
is active, while blame shows this particular write has persisted since
the initial import. |

### Phase 8 — Impact and risk

| Step | Record: |
|---|---|
| 8.1 Population | ACPI-enabled systems that process firmware tables
capable of producing an oversized diagnostic. |
| 8.2 Trigger | The relevant condition is one formatted diagnostic
exceeding 511 characters. The reported firmware path runs during boot
and requires no userspace process. Field frequency and unprivileged
control of the triggering input are unverified. |
| 8.3 Severity | **CRITICAL.** The local code permits an out-of-bounds
kernel write. The submitter observed a boot-blocking panic. The
assessment does not depend on which object follows the array in a
particular build. |
| 8.4 Trade-off | **High benefit, very low regression risk.** Supplying
the correct size prevents the overwrite. The boundary test preserved
complete messages through 511 characters and confirmed safe truncation
above that limit. |

### Phase 9 — Decision

**9.1 Record:** The local defect, documented panic, exact source match,
clean application, successful object build, and passing boundary test
support backporting. The cost is truncated diagnostic text. A full
patched-kernel boot with the reporter’s firmware was not verified, nor
was the exact crash layout on this checkout.

**9.2 Record:** The candidate meets the requested stable criteria. I
also verified that the commit is an ancestor of an upstream release
candidate, as required by the [local stable rules](/home/sasha/linux-
cve/Documentation/process/stable-kernel-rules.rst:10).

| Criterion | Result | Evidence |
|---|---|---|
| Obviously correct and tested | PASS | Actual array size supplied.
Patched object built, and eight formatter cases passed. |
| Fixes a real user-affecting bug | PASS | Unbounded local write and a
documented boot failure. |
| Fixes an important issue | PASS | Kernel memory corruption with a
reported pre-userspace panic. |
| Small and contained | PASS | One line replaced in one function. |
| No new feature or API | PASS | Existing kernel formatter and existing
logging interface. |
| Applies to the local tree | PASS | Identical source blob and
successful `git apply --check`. |

**9.3 Record:** No exception is needed. This qualifies under the
ordinary memory-corruption and oops criteria.

**9.4 Record:** The technical evidence supports backporting the
candidate as written to `v7.3.6`.

### Verification

- **Phase 1.** Read the candidate’s Git subject, full body, author,
  committer, and trailers. Matched the report against the original
  mailing-list submission.
- **Phase 2.** Inspected the full hunk, file inventory, `--numstat`,
  formatter declaration, `vsprintf()` delegation, and `vsnprintf()`
  termination logic.
- **Phase 3.** Ran line-limited blame, checked the import tag and
  ancestry, searched path-limited file and author histories, read
  `MAINTAINERS`, and compared Git blob IDs.
- **Phase 4.** Ran `b4 dig -c` and its `-a`, `-w`, and `-m` forms. The
  initial patch-ID lookup returned a server error, but the
  author/subject fallback recovered the two-message thread. Compared its
  diff with the commit and verified the normalized patch ID. Direct web
  access and stable-archive searches did not establish stable-list
  history.
- **Phase 5.** Used `git grep` and source inspection for direct callers,
  output routing, boot initialization, table parsing, pathname
  diagnostics, and sibling formatter calls. Semcode was unavailable.
- **Phase 6.** Checked `HEAD`, the version Makefile, source hashes,
  candidate ancestry, recent file history, clean application, and an
  isolated Kbuild of the patched object. The checkout’s `osl.c` was
  unchanged.
- **Phase 7.** Checked ACPI Kconfig, Kbuild, local `.config`,
  maintainership, and the latest 20 path-limited subsystem commits.
- **Phase 8.** Ran the compiled patched OSL function with this tree’s
  compiled `vsnprintf()` in an isolated harness with a captured log
  sink. Inputs of 0, 19, 510, 511, 512, 513, 1024, and then 1 character
  all produced the expected contents and terminating NUL. Guard bytes on
  both sides of the actual 512-byte array stayed intact. This tested
  formatting directly. The boot panic and KASAN observation are
  attributed to the submitter.
- **Phase 9.** Read the checkout’s stable rules, confirmed upstream
  ancestry with `git merge-base --is-ancestor`, and evaluated the six
  criteria against the local results.

**YES**

 drivers/acpi/osl.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/acpi/osl.c b/drivers/acpi/osl.c
index ed2162a97bd2a..5b7aefb48eeb0 100644
--- a/drivers/acpi/osl.c
+++ b/drivers/acpi/osl.c
@@ -159,7 +159,7 @@ void __printf(1, 0) acpi_os_vprintf(const char *fmt, va_list args)
 {
 	static char buffer[512];
 
-	vsprintf(buffer, fmt, args);
+	vsnprintf(buffer, sizeof(buffer), fmt, args);
 
 #ifdef ENABLE_DEBUGGER
 	if (acpi_in_debugger) {
-- 
2.53.0

