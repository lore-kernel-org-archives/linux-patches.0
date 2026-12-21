Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873586;
	b=OiWvBzUCaoRZj8+MAugnWOupwtjKH0qWVdhQ6+FVbwv6/Z1RrvNBNSkuTlIDoWqjhpSa
	 2vyEeTOn/M75lM3cRq09W03R456ods1EO4YgYOTm/DoVLwOOCzpu0fqGiggeVzw9I59X7
	 mJQOZ0cX0x+JJLw+z8GrsdYwYFxPY2MO9sRNSr0OlnBKHlAlTPTZziSWx23hPzmGhthOl
	 C0cjLJdKgWgERTgDO+MFKva3c2buD4LqFrT9C5PgBPgsQ7S0eS1v4s8hsV04C1iytcov6
	 uXkiJCMwFbTZaa9hP4vmkPDLXRgGMbQqaHnDl/jbzvaOIu0ZwlfBkIWaKFSgfVEqvFQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873586;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=dcR1qrhj1mDbO4ffvi0EHL2GaSZjkyZVReZZkSxHoFI=;
	b=QfqqL2h1OIlWw9C1UfuBOsUKJfW6Tiyko3PaWr9uDj0ZxGvRafXbQRPXz08bWwsa9g5E
	 m3htqdn6GGDWfviyhTRNhPvmZbOZ99QziavH3Lm4cVqESI+GgyPQVqYQT5PkXsCkZdwFr
	 jqE+n9DoSAUAX8Uh7utuvtIJdaMDYYdXnWgHj7E+axutWx/0tVt8zg9upjhcRxKn7ntmP
	 mQL3Un8JLGs+eY1ZYX3znlxRxzgm1UuN6hPkxFnjTqtDB2vIhuQYmhUnH/ceINtJjEwdx
	 C14jy2p1C7WYHyFXVfU0x2ZeWTvRjf853aIO3gMBP/tK2xquZFylPQvMlmKeFEL6Oaw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MtjZ4VLX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72E566078432;
	Mon, 21 Dec 2026 17:19:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MtjZ4VLX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3DCA31F000DC;
	Mon, 21 Dec 2026 17:19:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797873586;
	bh=dcR1qrhj1mDbO4ffvi0EHL2GaSZjkyZVReZZkSxHoFI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=MtjZ4VLX1VNAF7PMbjelaSApXSeoJw9wguVJjvki0CpWJv6pfvIm0tIw0lAh+TZfA
	 cQMAOmpPHB9JPIutFeeEXTEMzwNysbABqX8tvIVXx4uFpniab2DYmK4gE7cZw4fgtC
	 egyLNunKjpDYqMgT3zo54MOdI2HyUZqiEhIoN6EDD7tBNXX+UC0jV8wpaWnFSKU2ge
	 LI5YNEXFW4196oKvo5HOEIZYfv5Ms2L6u0S9Ss9o9HqLDbn6YyNtikZsqtd4sax28s
	 zrJhqij1cKVEjzkRo2egmYS3/DNUUsohNYYpdITudBba0t/Gtb4YxUu+WbSQvFECi4
	 W6zPnuQmJsQmg==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Pengpeng Hou <pengpeng@iscas.ac.cn>,
	Johannes Berg <johannes.berg@intel.com>,
	Sasha Levin <sashal@kernel.org>,
	richard@nod.at,
	anton.ivanov@cambridgegreys.com,
	johannes@sipsolutions.net,
	linux-um@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.1] um: vector: reject too many interface arguments
Date: Mon, 21 Dec 2026 11:52:04 -0500
Message-ID: <20261221171316.1184659-209-sashal@kernel.org>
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

From: Pengpeng Hou <pengpeng@iscas.ac.cn>

[ Upstream commit 9756ecdbffe61797fe1c81bc62ca48eaa27d4055 ]

uml_parse_vector_ifspec() stores parsed key/value pairs in the fixed
struct arglist token and value arrays, which are both sized to MAXVARGS.
The parser increments numargs as it discovers pairs, but it never checks
whether another slot is still available before writing into the arrays.

Reject interface specifications that exceed MAXVARGS instead of writing
past the end of the fixed argument arrays.

Signed-off-by: Pengpeng Hou <pengpeng@iscas.ac.cn>
Link: https://patch.msgid.link/20260424070106.1-uml-vector-v2-pengpeng@iscas.ac.cn
Signed-off-by: Johannes Berg <johannes.berg@intel.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Backport `9756ecdbffe61` to the checked-out Linux `v7.3.6` tree.** Its
UML vector interface parser can write beyond a heap-allocated argument
list. The upstream patch applies cleanly, preserves all 20 valid
argument slots, and rejects excess input through an error path both
callers already handle. I verified those boundaries on the patched
parser.

### Phase 1 — Commit message forensics

- **1.1 Record:** Subsystem `um: vector`. Action verb `reject`. The
  intent is to reject interface specifications that exceed the parser’s
  fixed capacity.
- **1.2 Record:** The committed message has three trailers, in order:
  `Signed-off-by: Pengpeng Hou <pengpeng@iscas.ac.cn>`, `Link:` to the
  v2 submission, and `Signed-off-by: Johannes Berg
  <johannes.berg@intel.com>`. It has no `Fixes`, `Reported-by`, `Tested-
  by`, `Reviewed-by`, `Acked-by`, or stable `Cc` trailer. The posted
  version does identify the introducing commit. [Linked v2
  submission](https://patch.msgid.link/20260424070106.1-uml-
  vector-v2-pengpeng@iscas.ac.cn)
- **1.3 Record:** The author describes an unchecked count used to index
  two fixed arrays. The stated failure is an out-of-bounds write. The
  message gives no affected kernel version, observed crash, or sanitizer
  trace.
- **1.4 Record:** This is an explicit memory-safety fix. The subject
  describes the input policy and the body explains the unsafe write it
  prevents.

### Phase 2 — Diff analysis

- **2.1 Record:** One file, `arch/um/drivers/vector_user.c`, changes by
  **+3/−0**, including one blank line. The only modified function is
  `uml_parse_vector_ifspec()`.
- **2.2 Record:** Previously, the parser stored a token or value pointer
  whenever a new field started. The single hunk checks `numargs >=
  MAXVARGS` before either store. At capacity it enters `cleanup`, logs
  the parse failure, frees the argument list, and returns `NULL`.
  [Parser and existing cleanup]( /home/sasha/linux-
  cve/arch/um/drivers/vector_user.c:81)
- **2.3 Record:** This is a heap out-of-bounds write. `MAXVARGS` is 20,
  both arrays have 20 elements, and `values` is the final member of
  `struct arglist`. An excess value store therefore extends beyond the
  allocated structure. [Array declarations]( /home/sasha/linux-
  cve/arch/um/drivers/vector_user.h:52)
- **2.4 Record:** The guard is correctly placed. The twentieth pair uses
  index 19, and the count advances only after its value is stored. A
  sanitizer-enabled test of the patched function verified all accepted
  keys and values and confirmed cleanup on overflow. Regression risk is
  very low.

### Phase 3 — Git history

- **3.1 Record:** Blame attributes the parser, both unchecked stores,
  and both array declarations to Anton Ivanov’s `49da7e64f33e8`, “High
  Performance UML Vector Network Driver.” Release-tag ancestry
  establishes **v4.17** as the first final release containing it. The
  commit is an ancestor of local `HEAD`.
- **3.2 Record:** The committed message has no `Fixes` trailer to
  follow. Both mailing-list revisions name `49da7e64f33e` in a `Fixes`
  trailer, independently matching blame. Inspection of that commit
  confirmed the unchecked parser was present from the driver’s
  introduction.
- **3.3 Record:** Subsequent file history includes VDE support, string-
  copy changes, and transport error handling. None corrected the
  argument count. The candidate is a standalone patch.
- **3.4 Record:** Pengpeng Hou also contributed UML fixes for bounded
  mconsole version formatting (`5bde583d13efe`) and argument-separator
  accounting (`2f897199494f8`). The UML maintainer list names Johannes
  Berg, Richard Weinberger, and Anton Ivanov. Berg committed this patch.
  [UML maintainer entry](/home/sasha/linux-cve/MAINTAINERS:28498)
- **3.5 Record:** No prerequisite backport is needed. The constant,
  count, and cleanup label all exist locally. The entire local target
  file matches the upstream patch’s preimage byte for byte.

### Phase 4 — Mailing-list research

- **4.1 Record:** `b4 dig` matched v2 by patch ID. Its revision listing
  displayed v2, and the retrieved three-message thread contained v1,
  Berg’s reply, and v2. Berg requested removal of a blank line between
  trailers. Both revisions have the same code diff. The thread contains
  no technical objection, NAK, or stable nomination. [v1 and review
  thread](https://lore.kernel.org/linux-
  um/20260417073704.1817-1-pengpeng@iscas.ac.cn/) · [Berg’s reply](https
  ://patch.msgid.link/453f5e190ee7bc03c5e9c6326982559e40bed0ab.camel@sip
  solutions.net)
- **4.2 Record:** `b4 dig -w` identified all three UML maintainers,
  `linux-um`, and `linux-kernel` among the recipients. Berg replied and
  signed off. Receipt alone provides no review or testing evidence from
  the other recipients.
- **4.3 Record:** The commit links to the patch submission. The thread
  contains no separate incident report, crash trace, or count of
  affected users. An archive search found no independent crash report
  that I could verify.
- **4.4 Record:** V1 and v2 are revisions of one patch. The thread
  identifies no companion patch or dependency. [v2
  submission](https://patch.msgid.link/20260424070106.1-uml-
  vector-v2-pengpeng@iscas.ac.cn)
- **4.5 Record:** The stable archive search surfaced an earlier
  `vector_config()` memory-leak fix. I found no stable-specific
  nomination, objection, or technical discussion about this bounds check
  in the records retrieved.

### Phase 5 — Code semantics

- **5.1 Record:** `uml_parse_vector_ifspec()` is the only changed
  function.
- **5.2 Record:** There are two direct callers. `vector_init()`
  configures interfaces during late boot and skips an interface when
  parsing returns `NULL`. `vector_config()` handles runtime
  configuration, frees its copied input on parse failure, and returns
  `-EINVAL`. [Boot caller](/home/sasha/linux-
  cve/arch/um/drivers/vector_kern.c:1679) · [Runtime
  caller](/home/sasha/linux-cve/arch/um/drivers/vector_kern.c:733)
- **5.3 Record:** The parser uses `uml_kmalloc()` to allocate the fixed-
  size object, `strlen()` to traverse the input, and `printk()` and
  `kfree()` on failure. `uml_kmalloc()` delegates to `kmalloc()`.
  [Allocator](/home/sasha/linux-cve/arch/um/kernel/mem.c:108)
- **5.4 Record:** At boot, `vector_setup()` saves the interface
  specification for `vector_init()`. At runtime, the UML management
  console dispatches configuration to the registered `vector_config()`
  callback. Both paths take operator-supplied configuration. Packet
  reception is outside these call chains. [Boot and callback
  registration](/home/sasha/linux-
  cve/arch/um/drivers/vector_kern.c:1700) · [Console
  dispatch](/home/sasha/linux-cve/arch/um/drivers/mconsole_kern.c:473)
- **5.5 Record:** A scoped search found the parser is the only UML code
  writing these arrays. `uml_vector_fetch_arg()` subsequently reads them
  using `numargs` as its bound. Enforcing capacity at the writer also
  protects that reader’s assumption. [Reader](/home/sasha/linux-
  cve/arch/um/drivers/vector_user.c:69)

### Phase 6 — Local applicability

- **6.1 Record:** `HEAD` is `1a0388846138e`, tagged exactly `v7.3.6`.
  The Makefile independently reports `7.3.6`. The unchecked stores are
  present in this checkout. [Local parser](/home/sasha/linux-
  cve/arch/um/drivers/vector_user.c:95)
- **6.2 Record:** **Clean application.** `git apply --check --verbose`
  succeeded on the upstream diff. Local `HEAD` and the upstream parent
  both identify the target file as blob `2ea67e6fd067d`.
- **6.3 Record:** No equivalent guard exists locally. The earlier fix
  `8f88c73afe481` added `kfree(params)` to the runtime caller’s failure
  path. It complements this change by releasing the caller’s allocation
  when parsing fails. [Caller cleanup](/home/sasha/linux-
  cve/arch/um/drivers/vector_kern.c:754)

### Phase 7 — Subsystem context

- **7.1 Record:** **PERIPHERAL** in kernel-wide scope. The affected code
  belongs to the architecture-specific User-Mode Linux vector network
  driver, built with `CONFIG_UML_NET_VECTOR`. [Driver
  Kconfig](/home/sasha/linux-cve/arch/um/drivers/Kconfig:127)
- **7.2 Record:** The UML drivers directory remains active. Its recent
  local history includes a vector receive-path use-after-free fix
  (`af421e9aed392`) and other driver changes. Blame shows the argument
  stores themselves date to the original implementation.

### Phase 8 — Impact and risk

- **8.1 Record:** The affected population is operators of UML instances
  with vector networking enabled. The runtime management-console path
  additionally requires `CONFIG_MCONSOLE`. [Build
  rules](/home/sasha/linux-cve/arch/um/drivers/Makefile:30) · [Console
  configuration](/home/sasha/linux-cve/arch/um/Kconfig:195)
- **8.2 Record:** The trigger is an over-capacity interface
  specification during configuration. It is deterministic and requires
  no race. UML can run under an unprivileged host account, so an
  operator can reach the boot path in their own instance. Reachability
  from an ordinary guest account was not established. [UML execution
  model](/home/sasha/linux-
  cve/Documentation/virt/uml/user_mode_linux_howto_v2.rst:36)
- **8.3 Record:** **CRITICAL for the affected UML instance under the
  requested memory-corruption rubric.** The source establishes a write
  outside a UML kernel heap object. A specific crash, privilege
  escalation, or host impact remains unverified and carries no weight in
  the verdict.
- **8.4 Record:** **High benefit for affected users, very low regression
  risk.** One comparison protects both writes. The maximum valid
  configuration still parses correctly, and both callers already handle
  rejection.

### Phase 9 — Final synthesis

- **9.1 Record:** Evidence for backporting is the verified out-of-bounds
  write, two reachable configuration paths, exact preimage match, clean
  application, and successful boundary test. The limiting factors are
  the UML-specific scope and need for an over-capacity configuration.
  Outstanding uncertainties are incident frequency and full-system
  runtime testing.
- **9.2 Record:** The requested stable criteria evaluate as follows.
  [Local stable rules](/home/sasha/linux-
  cve/Documentation/process/stable-kernel-rules.rst:6)

  | Criterion | Result | Evidence |
  |---|---|---|
  | Obviously correct and tested | **PASS** | Guard precedes both
  stores. The isolated patched-parser test passed under ASan and UBSan.
  |
  | Fixes a real user-affecting bug | **PASS** | Both configuration
  callers reach the unchecked parser in this tree. |
  | Fixes an important issue | **PASS** | Prevents a write outside an
  allocated kernel object. |
  | Small and contained | **PASS** | Three inserted lines, one function,
  one file. |
  | No new feature or API | **PASS** | Enforces the existing array
  capacity through the existing error path. |
  | Applies to the local tree | **PASS** | Identical preimage and
  successful `git apply --check`. |

- **9.3 Record:** No exception category is needed. This qualifies as a
  direct memory-safety fix.
- **9.4 Record:** Backport the upstream change as written to the
  checked-out tree.

### Verification

| Phase | Actions and results |
|---|---|
| 1 | Read the upstream commit object and compared its subject, body,
author, committer, and three trailers with the supplied candidate. The
exact-subject lookup found `9756ecdbffe61` on `origin/master`. |
| 2 | Inspected `git show --stat --patch`, the local parser, the
structure definition, and the cleanup label. Confirmed one hunk, +3/−0,
20 slots per array, and the guard before both writes. |
| 3 | Ran line-range blame, inspected the introducing commit, checked
ancestry against `HEAD` and release tags, and reviewed path-limited file
and author histories. The introduction is absent from `v4.16` and
present in `v4.17-rc1` and `v4.17`. Checked the UML entry in
`MAINTAINERS`. |
| 4 | Ran `b4 dig -c`, `-a`, `-w`, and retrieved both revision threads
with `b4 mbox`. Compared diffs, trailers, recipients, and Berg’s reply.
Direct web access failed, but `b4` retrieved the messages. Exact stable-
subject and crash-report queries returned HTTP 404. A broader stable
parser query succeeded and identified the distinct caller leak fix. |
| 5 | Used `git grep` and source inspection to locate both callers, the
array reader and writers, the allocator, boot registration, mconsole
dispatch, and both callers’ failure handling. |
| 6 | Checked the exact tag, Makefile version, file blobs, target-file
diff, guard-related history, and ancestry. Ran `git apply --check
--verbose` successfully. Inspected the separate caller cleanup with
blame. |
| 7 | Read UML Kconfig, Makefile, and the last 20 path-limited UML
driver history entries to establish build scope and subsystem activity.
|
| 8 | Checked UML’s documented host privilege model. Compiled the exact
fixed parser with the local header and host allocation/logging stubs
under ASan and UBSan. Tests with 0, 1, 19, and 20 pairs verified every
returned field. The 21-pair test verified `NULL` and exactly one cleanup
free. No full UML boot or mconsole integration test was run. |
| 9 | Compared the findings with the checkout’s stable rules and
verified mainline ancestry. Initial sandbox startup failed because
`/tmp` had exhausted its inodes. The repository checks and isolated test
completed on retry. |

**YES**

 arch/um/drivers/vector_user.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/arch/um/drivers/vector_user.c b/arch/um/drivers/vector_user.c
index 2ea67e6fd067d..3bee634f21027 100644
--- a/arch/um/drivers/vector_user.c
+++ b/arch/um/drivers/vector_user.c
@@ -93,6 +93,9 @@ struct arglist *uml_parse_vector_ifspec(char *arg)
 	len = strlen(arg);
 	for (pos = 0; pos < len; pos++) {
 		if (next_starts) {
+			if (result->numargs >= MAXVARGS)
+				goto cleanup;
+
 			if (parsing_token) {
 				result->tokens[result->numargs] = arg + pos;
 			} else {
-- 
2.53.0

