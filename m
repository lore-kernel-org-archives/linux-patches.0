Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873940;
	b=wYf8bfC6pWUrvYHNgnvSLJoW65g4NpJu84rxjXSXNPpq25e3XrmsVMcKIRRADgbLIkoA
	 TwQBNhGxKsk3kSIn3Y+hyG5LUfueDi6rMex0xilzYYrTYr6pG2JIWQSaB8ujds6V2Lx5z
	 7IPOsoSqkGYH3ZTWkCBo8nrbe6rUEiTGN0yNByqGD0umV+SWBHEhGYx9kP9mDIaQCwJap
	 TPonl7AX1cLEKY1dx4UvA6bBoZJ4qc6nyHA13NO6+YiAmWjhBeG5sBKTTfTMfjyBDnf7B
	 F3Fnax867TB7vTrj5GE3iXUlHsp66myuXVzTWKOxD1hAh6qO5lrDVrcgorcxMXPMuTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873940;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=6ycKSJIvFb93Sm+Z8FmjHDSVxFc5vB7blAy585Z1WYE=;
	b=CJBPvK8AJVrLb/ljK2LvjkPTCMnbPbHpivqasK2CQTZYT9eH+fJjhaDr2xMlkfsiDCMq
	 HZhmchd6/qZ6YwwFZWIzuun9nZeFEnKzIJ0tkC8+B02VFE7ot8WVWXBFVHlooSLXrb+8R
	 zv4Rg2sPlhwqCyzHmWkyNohsiXNjfwAN4pOf4ULNmM7iJRTzMRZJOqU3V4+1fTnW7fQnJ
	 pdkI/T5k+QVsCLtxMFL1hNTHvzekuWjcbYV1CaHQWXDbZH8axvzr9q47hEKSfgYJVT9Fo
	 7otchSVXim+dhwtob/YZG+VTq5M3J+/HpVtTE9YyuivFs5CFGDptJT0pyESjSWING8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lp7BzdwO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7361A608A8C3;
	Mon, 21 Dec 2026 17:25:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lp7BzdwO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7FC131F000D9;
	Mon, 21 Dec 2026 17:25:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797873940;
	bh=6ycKSJIvFb93Sm+Z8FmjHDSVxFc5vB7blAy585Z1WYE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=lp7BzdwOav9nJjN4vOkSfMs2EEAzkhYL7fv0U/0Fq+qXQvmrgLYo3+9MZN0/dsWIo
	 x9UlmLztqJNXYYqw8qo+Y5qGrL2M9FRO0w46qlS735N5TiQajBYxSP1egPcXjwy/3F
	 w2c4i93FWZhuh469MXdhN/2aTl6hjr1hB7f3eEedTI/uxzy91yVC8NnUbYs18QRlRR
	 jYJmMwsyl9zNuTN0hm6XgOUiYZIpIMunfHBt4u1RsmQac6zVjFQWI7G8acR/BVebCy
	 l1deW7jqOUKNLfgne7isS4qc/UHXwII5c6jqeyKM0/3d10AkMJZrCm0a9tEQI8b8ih
	 XEltuD3VA4oPw==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Hangbin Liu <liuhangbin@kylinos.cn>,
	Fernando Fernandez Mancera <fmancera@suse.de>,
	Pablo Neira Ayuso <pablo@netfilter.org>,
	"Matthieu Baerts (NGI0)" <matttbe@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Sasha Levin <sashal@kernel.org>,
	mathew.j.martineau@linux.intel.com,
	matthieu.baerts@tessares.net,
	davem@davemloft.net,
	edumazet@google.com,
	pabeni@redhat.com,
	shuah@kernel.org,
	netdev@vger.kernel.org,
	mptcp@lists.linux.dev,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.18] selftests: net: update netfilter netlink config
Date: Mon, 21 Dec 2026 11:55:14 -0500
Message-ID: <20261221171316.1184659-399-sashal@kernel.org>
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

From: Hangbin Liu <liuhangbin@kylinos.cn>

[ Upstream commit c2437bf72a371a6b4d4442c3e946187eafae09fc ]

Since commit d4349ba9872d ("netfilter: allow nfnetlink built-in only"),
NETFILTER_NETLINK was changed to a bool. Use 'y' instead of 'm'.
Otherwise the build emits:

  .config:5688:warning: symbol value 'm' invalid for NETFILTER_NETLINK

Signed-off-by: Hangbin Liu <liuhangbin@kylinos.cn>
Reviewed-by: Fernando Fernandez Mancera <fmancera@suse.de>
Acked-by: Pablo Neira Ayuso <pablo@netfilter.org>
Acked-by: Matthieu Baerts (NGI0) <matttbe@kernel.org>
Link: https://patch.msgid.link/20260917-selftest_config-v1-1-bf25ccbfb18e@kylinos.cn
Signed-off-by: Jakub Kicinski <kuba@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Backport `c2437bf72a37` to the checked-out v7.3.6 tree.** Both the
MPTCP and netfilter selftest fragments request `m` for a boolean symbol.
I reproduced the warning with each fragment and verified that it stops
`olddefconfig` when `KCONFIG_WERROR=1`. The two-line fix made both
strict builds pass. For each suite, the ordinary build produced a byte-
identical `.config` before and after the fix.

### Phase 1 — Commit message

- **1.1 Record:** Subsystem `selftests: net`. Action `update`. The patch
  corrects the requested value of `CONFIG_NETFILTER_NETLINK` in two
  networking selftest configurations.
- **1.2 Record:** The committed trailers are listed below. The commit
  has no `Fixes`, `Reported-by`, `Tested-by`, or stable `Cc` trailer.

  | Trailer | Value |
  |---|---|
  | `Signed-off-by` | Hangbin Liu `<liuhangbin@kylinos.cn>` |
  | `Reviewed-by` | Fernando Fernandez Mancera `<fmancera@suse.de>` |
  | `Acked-by` | Pablo Neira Ayuso `<pablo@netfilter.org>` |
  | `Acked-by` | Matthieu Baerts (NGI0) `<matttbe@kernel.org>` |
  | `Link` | [Original submission](https://patch.msgid.link/20260917-
  selftest_config-v1-1-bf25ccbfb18e@kylinos.cn) |
  | `Signed-off-by` | Jakub Kicinski `<kuba@kernel.org>` |

- **1.3 Record:** The author reports `symbol value 'm' invalid for
  NETFILTER_NETLINK` and identifies `d4349ba9872d` as the change that
  made the symbol boolean. The message gives the diagnostic and its
  cause without naming a release or reporting a runtime failure.
- **1.4 Record:** The subject says “update,” but the body describes a
  reproducible configuration defect. The strict-build failure gives it a
  concrete consequence beyond the warning.

### Phase 2 — Diff

- **2.1 Record:** The patch changes one assignment in each of two files,
  totaling **+2/−2**. It modifies no functions. [MPTCP
  fragment](/home/sasha/linux-
  cve/tools/testing/selftests/net/mptcp/config:21) · [Netfilter
  fragment](/home/sasha/linux-
  cve/tools/testing/selftests/net/netfilter/config:47)
- **2.2 Record:** The MPTCP hunk changes `CONFIG_NETFILTER_NETLINK=m` to
  `y`. The netfilter hunk makes the same substitution and leaves the
  separately defined `CONFIG_NETFILTER_NETLINK_QUEUE=m` intact. Both
  changes affect kernel configuration for selftests.
- **2.3 Record:** This is a Kconfig type mismatch. `NETFILTER_NETLINK`
  is a promptless `bool`. Kconfig rejects the input `m` and accepts `y`.
  Both fragments request `NF_TABLES=m`, and `NF_TABLES` selects
  `NETFILTER_NETLINK`. [Symbol definition](/home/sasha/linux-
  cve/net/netfilter/Kconfig:24) · [Selector](/home/sasha/linux-
  cve/net/netfilter/Kconfig:455) · [Value parser](/home/sasha/linux-
  cve/scripts/kconfig/confdata.c:309)
- **2.4 Record:** The fix is surgical and its regression risk is very
  low. Both suites resolved to `CONFIG_NETFILTER_NETLINK=y` before and
  after the change in the ordinary configuration tests. The entire
  resulting config matched for each suite.

### Phase 3 — Git history

- **3.1 Record:** Blame attributes the MPTCP assignment to
  `8d014eaa9254` and the assignment at the current netfilter path to
  `3f189349e52a`. Those assignments became invalid with Pablo Neira
  Ayuso’s `d4349ba9872d`. Ancestry checks place the type change in the
  v7.2 development cycle, present by v7.2-rc1, and confirm it is an
  ancestor of this checkout.
- **3.2 Record:** The commit body identifies the introducing SHA, and
  the original mailing-list submission explicitly tagged it `Fixes`. Its
  diff changed `tristate` to `bool` and moved `nfnetlink.o` into the
  netfilter build object. The intervening local history contains no
  correction to these two assignments.
- **3.3 Record:** Recent fragment history includes config sorting
  (`2aa74c625897`) and an nft offload test (`5394aa0bb00d`). Neither is
  a missing prerequisite. Both local fragment blobs exactly match the
  candidate’s parent.
- **3.4 Record:** Hangbin Liu is a recurring networking selftest
  contributor. Path-limited author history includes an earlier MPTCP
  config change (`b83d98c1db29`) and an rtnetlink test fix
  (`3047957cc686`).
- **3.5 Record:** The built-in-only conversion is the relevant
  prerequisite and is present locally. The candidate applies standalone.

### Phase 4 — Mailing-list evidence

- **4.1 Record:** `b4 dig` matched the exact patch ID and found one
  revision, v1. The six-message thread contains Fernando’s review,
  Pablo’s and Matthieu’s acknowledgments, and an MPTCP CI report listing
  successful KVM and performance checks. I found no objection, requested
  revision, or explicit stable nomination in the thread. [Review thread]
  (https://lore.kernel.org/netdev/20260917-selftest_config-v1-1-
  bf25ccbfb18e@kylinos.cn/) · [CI report](https://lore.kernel.org/mptcp/
  520d28e7-3efb-b479-86b8-6641379aa790@gmail.com/)
- **4.2 Record:** Original recipients included the netfilter and MPTCP
  maintainers, networking maintainers, and the `netdev`, `netfilter-
  devel`, `mptcp`, and `linux-kselftest` lists. Local `MAINTAINERS`
  confirms Pablo’s netfilter role and Matthieu’s MPTCP role.
- **4.3 Record:** The linked submission contains the author’s build
  diagnostic. I found no separate report establishing how many builders
  encountered it.
- **4.4 Record:** The author submitted both edits together because they
  correct the same issue. The revision and thread searches identified a
  single patch without companion changes.
- **4.5 Record:** I found no stable-specific discussion. Direct stable-
  archive queries returned HTTP 403/404, so the broader stable-list
  history remains unverified and carries no weight in the verdict.

### Phase 5 — Code semantics

- **5.1 Record:** Both changed files are declarative config fragments.
  There are no modified functions.
- **5.2 Record:** The build-time consumer is the selftest configuration
  merge. `make kselftest-merge` discovers fragments, invokes
  `merge_config.sh -y -m`, and runs `olddefconfig`. Its `-y` option can
  preserve a pre-existing `y`, so the warning depends on `m` reaching
  Kconfig. [Make target](/home/sasha/linux-cve/Makefile:1645)
- **5.3 Record:** In `olddefconfig`, `conf_read()` calls
  `conf_read_simple()`, which passes the assignment to
  `conf_set_sym_val()`. The boolean case warns on `m`. `conf_errors()`
  makes the warning fatal when `KCONFIG_WERROR` is set.
  [Parser](/home/sasha/linux-cve/scripts/kconfig/confdata.c:309) ·
  [Error handling](/home/sasha/linux-cve/scripts/kconfig/conf.c:805)
- **5.4 Record:** A user can reach this path by configuring a kernel in
  a writable build directory. I reproduced it as UID 1000. No boot,
  packet traffic, or timing condition was required.
- **5.5 Record:** Across the checked-out selftest tree, these were the
  only two explicit `CONFIG_NETFILTER_NETLINK=m` assignments. The BPF
  selftest fragment already requests `y`. [BPF
  fragment](/home/sasha/linux-
  cve/tools/testing/selftests/bpf/config:111)

### Phase 6 — Local applicability

- **6.1 Record:** `git describe HEAD` returned **v7.3.6**, commit
  `1a0388846138e`. Its Kconfig declares the boolean and both local
  fragments contain the stale value.
- **6.2 Record:** `git apply --check --verbose` passed for both files.
  The matching parent blobs confirm that no context adjustment is
  needed.
- **6.3 Record:** The path-limited history search found no equivalent
  correction, and the before-patch test reproduced the defect on this
  tree.

### Phase 7 — Subsystem context

- **7.1 Record:** **IMPORTANT** — networking selftest build
  infrastructure for MPTCP and netfilter. The patch’s scope is limited
  to the configurations used to test those subsystems.
- **7.2 Record:** Networking selftests are actively maintained. The last
  20 local subsystem commits include changes to MPTCP tests and a
  netfilter zone-subtest fix.

### Phase 8 — Impact and risk

- **8.1 Record:** Affected users are developers and CI builders
  configuring kernels with either fragment.
- **8.2 Record:** The trigger is deterministic when the merged input
  contains `m`. I tested each fragment separately against the checkout’s
  x86-64 defconfig input. Real-world frequency is unverified.
- **8.3 Record:** **MEDIUM severity.** Ordinary configuration warns and
  completes. A warnings-as-errors configuration stops before the kernel
  can be built. The results were the same for both suites.

  | Configuration test | Original fragment | Corrected fragment |
  |---|---|---|
  | Ordinary `olddefconfig` | Exit 0, invalid-value warning | Exit 0, no
  warning |
  | `KCONFIG_WERROR=1` | Exit 2 from `make` | Exit 0, no warning |

- **8.4 Record:** The benefit is concrete for strict builds. Regression
  risk is very low given the two assignment changes, clean application,
  and byte-identical resolved configs. The limited population affected
  narrows the benefit.

### Phase 9 — Stable decision

- **9.1 Record:** Evidence for backporting includes the local build
  failure, successful before-and-after verification, exact
  applicability, maintainer acknowledgments, and CI results. The
  limiting consideration is scope: ordinary builds complete and the
  defect affects selftest configuration. Broader stable-list history and
  the number of affected builders remain unverified.
- **9.2 Record:** The [local stable rules](/home/sasha/linux-
  cve/Documentation/process/stable-kernel-rules.rst:10) explicitly
  recognize build errors.

  | Criterion | Result | Evidence |
  |---|---|---|
  | Obviously correct and tested | PASS | Valid boolean value, both
  strict config tests pass, upstream CI reported success |
  | Fixes a real user-facing bug | PASS | Reproduced the diagnostic with
  each local fragment |
  | Important issue | PASS | Strict builds stop during configuration |
  | Small and contained | PASS | One assignment in each of two test
  fragments |
  | No new feature or API | PASS | Only existing configuration values
  change |
  | Applies to this tree | PASS | Both hunks passed `git apply --check`
  |

- **9.3 Record:** The **build-fix exception** applies. The patch
  corrects an invalid Kconfig input that prevents warnings-as-errors
  builds from proceeding.
- **9.4 Record:** Backport the candidate unchanged to this checkout.

### Verification

- **Phase 1:** Read the full commit message and trailers from `git
  show`. Matched the subject, diagnostic, author, and sign-offs to the
  supplied candidate.
- **Phase 2:** Checked `--numstat`, both patch hunks, the Kconfig
  definitions, and the selectors. Compared the generated configs with
  `cmp`.
- **Phase 3:** Ran line-limited blame, inspected both files changed by
  `d4349ba9872d`, tested ancestry with `git merge-base --is-ancestor`,
  and checked path-limited fragment, symbol, and author history.
- **Phase 4:** Ran `b4 dig -c c2437bf72a37` and its `-a`, `-w`, and `-m`
  forms. Read the retrieved mailbox and cross-checked recipients against
  `MAINTAINERS`. Direct web fetches failed, but mailbox retrieval
  succeeded. Stable-specific searches did not establish a separate
  discussion.
- **Phase 5:** Traced the Makefile target, merge script, parser, and
  warning handling in source. Searched all tracked selftest fragments
  for the assignment.
- **Phase 6:** Verified the release with `git describe HEAD` and the
  Makefile version fields. Compared fragment blob IDs, checked local
  history, and dry-ran the exact patch.
- **Phase 7:** Inspected the networking maintainer entries and the last
  20 commits under `tools/testing/selftests/net`.
- **Phase 8:** The first out-of-tree build detected existing in-tree
  build artifacts. I used a temporary export of the checked-out
  configuration sources and ran eight `olddefconfig` tests covering both
  suites, both patch states, and both warning modes. Local testing
  covered configuration. Runtime test results came from the published
  MPTCP CI report.
- **Phase 9:** Checked the measured failure and patch scope against the
  checkout’s `Documentation/process/stable-kernel-rules.rst`.

**YES**

 tools/testing/selftests/net/mptcp/config     | 2 +-
 tools/testing/selftests/net/netfilter/config | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/tools/testing/selftests/net/mptcp/config b/tools/testing/selftests/net/mptcp/config
index 59051ee2a9860..bb9c4c97c6206 100644
--- a/tools/testing/selftests/net/mptcp/config
+++ b/tools/testing/selftests/net/mptcp/config
@@ -18,7 +18,7 @@ CONFIG_NET_CLS_ACT=y
 CONFIG_NET_CLS_FW=m
 CONFIG_NETFILTER=y
 CONFIG_NETFILTER_ADVANCED=y
-CONFIG_NETFILTER_NETLINK=m
+CONFIG_NETFILTER_NETLINK=y
 CONFIG_NETFILTER_XTABLES=m
 CONFIG_NETFILTER_XTABLES_LEGACY=y
 CONFIG_NETFILTER_XT_MATCH_BPF=m
diff --git a/tools/testing/selftests/net/netfilter/config b/tools/testing/selftests/net/netfilter/config
index c3c121b6f300a..629b2b29ed1a3 100644
--- a/tools/testing/selftests/net/netfilter/config
+++ b/tools/testing/selftests/net/netfilter/config
@@ -44,7 +44,7 @@ CONFIG_NET_CLS_U32=m
 CONFIG_NETDEVSIM=m
 CONFIG_NETFILTER=y
 CONFIG_NETFILTER_ADVANCED=y
-CONFIG_NETFILTER_NETLINK=m
+CONFIG_NETFILTER_NETLINK=y
 CONFIG_NETFILTER_NETLINK_QUEUE=m
 CONFIG_NETFILTER_SYNPROXY=m
 CONFIG_NETFILTER_XTABLES=m
-- 
2.53.0

