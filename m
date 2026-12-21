Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873626;
	b=k/5ykIc0vrM5eIWhZezE+1zUKdBGvMi22w+b69V4wk3kW5erm3OsqvfBRBH4N5tFVbss
	 SBkJCmYNxXSsogw0c0GJwFiIT249LkIH8mrfTFuGXnT1Q1RO4UIy69txiwPrdK5PemnmU
	 8DJfTUSgoT8j//W9ciTgHd8uoj8Gsp/veCBeqknEAa+mwdFa/slNjytFadaDccchWRk+I
	 cLcSM++9c/q1W1Yy5NEcvMpJ5RNbbNlibKiKjloFVsjJAlceWIi56Kggx/fhZIAxPizrq
	 J7CjWWT5s2hmZI9nKnXlB00jeIDP6sn6la0wax7ZlYZLxYf3WClS2CtlLah+wjweRlQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873626;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:X-stable:
	 X-Patchwork-Hint:X-stable-base:Content-Transfer-Encoding;
	bh=MJowNzhgyzNOXe6YeoaO0S6RRQOQKChpGpfZfM9AzrY=;
	b=z+HdeSlJ9+Gzm7wK+kPj31iXnM3T7kxAW8/MZZb4yjw375tDZTyp3maIBzT0n9JPJxx9
	 9rmmnyG7Pnb9UbfRgLbOSV8LDcuSbi8uZ/+IHhFODW73bqLM3OvQ8rGI6Re5AG0KlAZH7
	 DZ1UrMZMWhlqCRa5TWPbgmQhwWHS089pQYdIBKBVdnWmCi8TyJgnpGPS7HRZkGvAzyG5u
	 pbHlZJXcInznPczHCwuj2Qbpp9oybXkJpq7KmiFOmho5fpCunp1z8B9W39cdhKSOZBOb1
	 UV9GYmWyy/oEjJscE8ov2YNAlxyBQRPtKdt5ER52E6mrkv/qTWH632gbciOgtSk7OFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dGfe5rPA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15B586099C3C;
	Mon, 21 Dec 2026 17:20:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dGfe5rPA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CB2391F000E7;
	Mon, 21 Dec 2026 17:20:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797873625;
	bh=MJowNzhgyzNOXe6YeoaO0S6RRQOQKChpGpfZfM9AzrY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=dGfe5rPAPtgdb9NN0sSnm3RhIcZEWYOQYJ4H4DVPENbCjQe6Ls8A1gJEEd4InmwZP
	 fMRDcHq16cqFelIDb3lMNTp3WtzlF3klB6NvjE4MNZQCQi3m5t7oUX8ozW6mpgFf9n
	 VLP1iVZJupsJK/QWHaQhHc0pLKVwpe753JjngaKomx6fSfgRshO8OIOx8ZOBZ4SoUG
	 lPwC98KkLaU5bRvyAo8AbQLT4Vj1IfBtWhJZDsUj7GwLOs0jrN+cD4ArNNSvsyhOay
	 pM1/xXLgF5x/1kF+a/7WffpLI4HjU0yfENXARti9BF3UnKh2AZWZJGeHHP+20uI71s
	 6W6GFp6EfzJiQ==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: =?UTF-8?q?Iv=C3=A1n=20Ezequiel=20Rodriguez?= <ivanrwcm25@gmail.com>,
	Sebastian Reichel <sebastian.reichel@collabora.com>,
	Sasha Levin <sashal@kernel.org>,
	sre@kernel.org,
	linux-pm@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.18] power: supply: return -ENOMEM on OCV table alloc failure
Date: Mon, 21 Dec 2026 11:52:27 -0500
Message-ID: <20261221171316.1184659-232-sashal@kernel.org>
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

From: Iván Ezequiel Rodriguez <ivanrwcm25@gmail.com>

[ Upstream commit 2648e3d4ca08014eb6125d96acb177e767d7c807 ]

power_supply_get_battery_info() maps a failed kcalloc() for the OCV
capacity table to -EINVAL. Return -ENOMEM instead, matching the
resistance-temp-table allocation path in the same function.

Signed-off-by: Iván Ezequiel Rodriguez <ivanrwcm25@gmail.com>
Link: https://patch.msgid.link/20260831155339.181487-2-ivanrwcm25@gmail.com
Signed-off-by: Sebastian Reichel <sebastian.reichel@collabora.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

Backport `2648e3d4ca08` to the checked-out **v7.3.6** tree. The TI
BQ256xx charger driver uses `-ENOMEM` to decide whether it can continue
initialization. With the current `-EINVAL`, it writes default charging
parameters through a battery-info pointer the helper never supplied. The
one-line correction takes the driver’s existing early return. I verified
that the change merges into v7.3.6 and that the resulting power-supply
core object builds. [Caller](/home/sasha/linux-
cve/drivers/power/supply/bq256xx_charger.c:1580) · [Allocation
failure](/home/sasha/linux-
cve/drivers/power/supply/power_supply_core.c:907) · [Output-pointer
assignment](/home/sasha/linux-
cve/drivers/power/supply/power_supply_core.c:977)

### Phase 1 — Commit message

| Step | Finding |
|---|---|
| 1.1 | **Record:** Subsystem `power: supply`, action `return`. The
subject calls for reporting an open-circuit-voltage (OCV) table
allocation failure as `-ENOMEM`. |
| 1.2 | **Record:** The complete trailers are `Signed-off-by: Iván
Ezequiel Rodriguez <ivanrwcm25@gmail.com>`, `Link:
https://patch.msgid.link/20260831155339.181487-2-ivanrwcm25@gmail.com`,
and `Signed-off-by: Sebastian Reichel
<sebastian.reichel@collabora.com>`. There are no `Fixes`, `Reported-by`,
`Tested-by`, `Reviewed-by`, `Acked-by`, or stable `Cc` trailers. |
| 1.3 | **Record:** The body identifies the wrong errno after
`kcalloc()` fails and points to the resistance-temperature table as the
precedent. It gives no affected version, crash trace, or reproducer. |
| 1.4 | **Record:** The errno bug is explicit. Its effect on BQ256xx
initialization emerges from the local caller and is absent from the
commit message. |

### Phase 2 — Diff

| Step | Finding |
|---|---|
| 2.1 | **Record:** One file,
`drivers/power/supply/power_supply_core.c`, one function,
`power_supply_get_battery_info()`, one insertion and one deletion. |
| 2.2 | **Record:** The only hunk changes `err = -EINVAL` to `err =
-ENOMEM` when allocation of the temporary OCV property buffer fails.
Both versions release the partial battery info and go to `out_put_node`,
which drops the firmware-node reference and returns `err`. |
| 2.3 | **Record:** This is an error-classification bug. The adjacent
malformed-property check legitimately uses `-EINVAL`. The adjacent
allocation failures use `-ENOMEM`. |
| 2.4 | **Record:** The replacement matches the failed operation and the
sibling branches. Its behavioral scope is callers that inspect this
particular failure code. BQ256xx has an explicit handler for it. [OCV
and resistance-table branches](/home/sasha/linux-
cve/drivers/power/supply/power_supply_core.c:899) |

### Phase 3 — Git history

| Step | Finding |
|---|---|
| 3.1 | **Record:** Blame and the introducing diff identify
`570ba047a654`, “power: supply: core: battery-info: fully switch to
fwnode”. It added both the temporary allocation and its `-EINVAL`
return. Release ancestry places its first mainline release at v6.17, and
it is an ancestor of local `HEAD`. |
| 3.2 | **Record:** The candidate has no `Fixes:` trailer. The
introducing commit was identified directly from the changed lines. |
| 3.3 | **Record:** Local file history shows `3a2c4d55e32a` converted
the allocation to `kzalloc_objs()`. Blame attributes the errno to the
earlier firmware-node conversion. On the caller side, `f444578d727a`,
“power: supply: bq256xx: Handle OOM correctly”, explicitly added an
`-ENOMEM` early return because the helper supplies an allocated object.
That guard is in `HEAD`. |
| 3.4 | **Record:** Path-limited author history also found Rodriguez’s
hwmon rollback and indentation patches. `MAINTAINERS` lists Sebastian
Reichel, the candidate’s committer and second signatory, as power-supply
maintainer. [Maintainer entry](/home/sasha/linux-cve/MAINTAINERS:21775)
|
| 3.5 | **Record:** The change needs no new helper or prerequisite
patch. The existing allocation check, errno, cleanup path, and caller
guard are sufficient. The file-level merge in phase 6 verified this
against local source. |

### Phase 4 — Mailing lists

| Step | Finding |
|---|---|
| 4.1 | **Record:** `b4 dig` matched the patch by patch ID. Its revision
search found v1, patch 1/5, dated August 31, 2026. The author reported
building `power_supply_core.o` with `CONFIG_POWER_SUPPLY=y` and running
checkpatch. Reichel acknowledged applying patch 1 upstream. The
retrieved thread contains no objection or stable nomination for patch 1.
[Submission](https://lore.kernel.org/linux-
pm/20260831155339.181487-2-ivanrwcm25@gmail.com/) · [Cover letter and
build report](https://lore.kernel.org/linux-
pm/20260831155339.181487-1-ivanrwcm25@gmail.com/) · [Maintainer
reply](https://lore.kernel.org/linux-
pm/179113599816.190565.6789295553108719903.b4-ty@b4/) |
| 4.2 | **Record:** `b4 dig -w` listed Iván Ezequiel Rodriguez,
Sebastian Reichel, Rafael J. Wysocki, `linux-pm`, and `linux-kernel`.
Maintainer participation is documented by Reichel’s reply.
[Thread](https://lore.kernel.org/linux-
pm/20260831155339.181487-2-ivanrwcm25@gmail.com/) |
| 4.3 | **Record:** The commit link leads to the submission. The thread
and targeted archive searches yielded no field report, affected-user
count, or runtime test of this OCV failure. |
| 4.4 | **Record:** Patches 2–5 concern hwmon rollback, two
documentation changes, and indentation. Patch 1 builds independently.
[Series cover letter](https://lore.kernel.org/linux-
pm/20260831155339.181487-1-ivanrwcm25@gmail.com/) |
| 4.5 | **Record:** Stable-archive searches for the patch subject and
for the underlying OCV allocation issue returned no matches. |

### Phase 5 — Code semantics

| Step | Finding |
|---|---|
| 5.1 | **Record:** `power_supply_get_battery_info()` is the sole
modified function. |
| 5.2 | **Record:** Source search found 29 direct call sites. One is in
`__power_supply_register()`. The others are in AB8500, AXP20x, BD99954,
BQ24190, BQ2515x, BQ25630, BQ256xx, BQ257xx, BQ25980, BQ27xxx, CPCAP,
CW2015, Ingenic, MAX77705, MAX77759, PF1550 (two sites), PM8916 BMS and
LBC, QCOM SMBx, RK817, RT5033, SC2731, SC27xx, SGM41542, SMB347,
STC3117, and TWL6030. These include probe, hardware initialization, and
battery-configuration paths. Core battery registration aborts on either
errno. BQ256xx specifically branches on `-ENOMEM`. [Core
registration](/home/sasha/linux-
cve/drivers/power/supply/power_supply_core.c:1783) · [BQ256xx error
handling](/home/sasha/linux-
cve/drivers/power/supply/bq256xx_charger.c:1580) |
| 5.3 | **Record:** The helper counts firmware property values,
allocates a temporary array, and reads the property into it. Allocation
failure calls `power_supply_put_battery_info()` and reaches
`fwnode_handle_put()`. That exit bypasses the assignment to `*info_out`.
[Helper exit paths](/home/sasha/linux-
cve/drivers/power/supply/power_supply_core.c:977) |
| 5.4 | **Record:** `bq256xx_probe()` calls `bq256xx_hw_init()` after
power-supply registration. The latter passes `&bat_info` to the helper.
`-ENOMEM` returns immediately. `-EINVAL` enters the defaults branch and
writes through `bat_info` without a valid object. This establishes
reachability during I²C device probe. A direct unprivileged userspace
trigger was unverified. [Probe](/home/sasha/linux-
cve/drivers/power/supply/bq256xx_charger.c:1756) · [Pointer declaration
and error handling](/home/sasha/linux-
cve/drivers/power/supply/bq256xx_charger.c:1557) |
| 5.5 | **Record:** The OCV property-name allocation, final OCV table
allocation, and temporary resistance-table allocation all return
`-ENOMEM` on failure. [Sibling allocation checks](/home/sasha/linux-
cve/drivers/power/supply/power_supply_core.c:892) |

### Phase 6 — Local applicability

| Step | Finding |
|---|---|
| 6.1 | **Record:** `git describe HEAD` returned `v7.3.6`, at
`1a0388846138`. The local OCV allocation still returns `-EINVAL` when
`kzalloc_objs()` fails. [Local branch](/home/sasha/linux-
cve/drivers/power/supply/power_supply_core.c:907) |
| 6.2 | **Record:** Plain `git apply --check` rejected the upstream hunk
because its context names `kcalloc()`. A three-way file merge using the
candidate’s parent succeeded without conflict. Comparing its output
against `HEAD` showed exactly the intended errno replacement. I built
that merged source with the checkout’s Kbuild configuration in a
temporary directory. |
| 6.3 | **Record:** The file history, current branch, and caller
inspection confirm that the OCV allocation still bypasses the BQ256xx
OOM guard. There is no equivalent local correction at this site. |

### Phase 7 — Subsystem

| Step | Finding |
|---|---|
| 7.1 | **Record:** **IMPORTANT** — power-supply class core, shared by
battery and charger drivers. The concrete invalid-pointer consequence is
driver-specific. |
| 7.2 | **Record:** The latest 20 commits under `drivers/power/supply/`
show active maintenance, including charger error propagation, battery
reporting, and suspend handling. The specific incorrect errno dates to
`570ba047a654`. |

### Phase 8 — Impact and risk

| Step | Finding |
|---|---|
| 8.1 | **Record:** The errno affects users of firmware-described simple
batteries with OCV tables. The verified unsafe fallback additionally
requires the BQ256xx driver. The local build configuration has
`CONFIG_POWER_SUPPLY=y` and leaves `CONFIG_CHARGER_BQ256XX` disabled.
The stable source supports that driver as a configurable option. [Driver
Kconfig](/home/sasha/linux-cve/drivers/power/supply/Kconfig:849) |
| 8.2 | **Record:** The allocation must fail while parsing an OCV table.
For the BQ256xx consequence, that failure must occur during its
hardware-initialization call after registration succeeds. Trigger
frequency is unmeasured. |
| 8.3 | **Record:** **HIGH** for BQ256xx. The source establishes a write
through an invalid output pointer, with a possible kernel oops or memory
corruption. A particular runtime outcome was not observed. For callers
that simply propagate the error, the consequence is an inaccurate
failure diagnosis. |
| 8.4 | **Record:** **High benefit on the affected path, very low
backport risk.** One errno substitution activates a guard deliberately
written for allocation failure. The isolated merge and build verify the
only necessary backport adjustment. |

### Phase 9 — Synthesis

**9.1 Record:** The case for backporting rests on the reachable BQ256xx
invalid-pointer write, the documented purpose of its OOM guard, and the
successful one-line merge and build. The limits are the configuration-
specific trigger, absence of a field report, and lack of a runtime
failure test. The source-level caller behavior is sufficient to
establish the defect.

**9.2 Record:** Applied the requested criteria against the checkout’s
[stable kernel rules](/home/sasha/linux-
cve/Documentation/process/stable-kernel-rules.rst:6).

| Criterion | Result | Evidence |
|---|---|---|
| Obviously correct and tested | PASS | Correct errno for the failing
allocator. The author reported an object build, and the adapted local
object also built. |
| Fixes a real bug | PASS | The existing errno directs BQ256xx into a
branch that requires a valid battery-info pointer. |
| Important issue | PASS | Prevents an invalid kernel write on this
allocation failure. |
| Small and contained | PASS | One changed assignment in one function. |
| No new feature or API | PASS | Only the existing error return changes.
|
| Applies to the local tree | PASS | Conflict-free three-way merge,
verified one-line result, successful compile. |

**9.3 Record:** No exception category is needed. This qualifies as a
correctness and memory-safety fix.

**9.4 Record:** Recommend the one-line backport for the local v7.3.6
tree.

### Verification

- **Phase 1** — Path-limited subject lookup and `git show` verified the
  candidate SHA, author, committer, body, and complete trailers.
- **Phase 2** — `git show --stat --patch` and inspection of the helper
  verified the line count, affected branch, cleanup, and sibling
  allocation handling.
- **Phase 3** — Line-range blame, introducing diffs, path-limited file
  and author logs, and `git merge-base --is-ancestor` verified the
  origin, first mainline release, allocator conversion, and BQ256xx
  guard. `git show f444578d727a` confirmed why the guard exists.
- **Phase 4** — `b4 dig -c`, `-a`, `-w`, and `-m` verified the patch ID
  match, revision, recipients, cover letter, and discussion. Direct web
  fetches failed. The retrieved mailbox and lore’s public-inbox search
  endpoint supplied the thread and archive results.
- **Phase 5** — Semcode was unavailable. `git grep`, a repository-wide
  C-source search, and inspection of the call sites verified the caller
  inventory, probe chain, error handling, and output-pointer assignment.
- **Phase 6** — `git describe HEAD`, the Makefile, local source, and
  file history verified the target and bug. `git apply --check` exposed
  the context mismatch. `git merge-file`, a diff against `HEAD`, Kbuild,
  and `nm` verified the adapted source and compiled helper.
- **Phase 7** — `MAINTAINERS` and the path-limited 20-commit subsystem
  log verified ownership and activity.
- **Phase 8** — Kconfig, `.config`, the battery binding, and both sides
  of the helper call verified the affected configuration and conditional
  invalid write. **Unverified:** field incidence, a direct unprivileged
  trigger, and runtime behavior under allocation failure.
- **Phase 9** — Compared the verified defect, patch scope, test
  evidence, and local applicability with `Documentation/process/stable-
  kernel-rules.rst`.

**YES**

 drivers/power/supply/power_supply_core.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/power/supply/power_supply_core.c b/drivers/power/supply/power_supply_core.c
index ff2c5ccc05af4..c8e17e1d9a154 100644
--- a/drivers/power/supply/power_supply_core.c
+++ b/drivers/power/supply/power_supply_core.c
@@ -913,7 +913,7 @@ int power_supply_get_battery_info(struct power_supply *psy,
 		u32 *propdata __free(kfree) = kzalloc_objs(*propdata, proplen);
 		if (!propdata) {
 			power_supply_put_battery_info(psy, info);
-			err = -EINVAL;
+			err = -ENOMEM;
 			goto out_put_node;
 		}
 		err = fwnode_property_read_u32_array(fwnode, propname, propdata, proplen);
-- 
2.53.0

