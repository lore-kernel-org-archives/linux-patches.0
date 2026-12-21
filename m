Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874464;
	b=q5TnH2X6T7b0u5dE+Tjima/vEvwSmJ1ZXbe9e4DX49e/OF04AZbJ47JnIgQKCwR4JRD9
	 vf0alBJCzi4npuN8clyn30uIUT1APl9G82/HkEl4NBmrh9KdaJqQ9xHxu4FVeckh80itE
	 ILTyBRkwQ4PFTL5Ubas5/CPXOTf+yu8f+TBUeQ0S+TOW1On0SrZlLXyzVwbYh1kVA6Jeu
	 zt9w6Xxz6/WoDe96ZcowtO56AQ6jWbJ9gmuwdHbauyrA5JJYt0TUaXDsKIdRReIL9AS3/
	 NKMIqOI7ilQ3K56IxvFPZvauxbw8XDZtkCmbu971oKQDRxqTlKHWxNCOZ5+OBb7ymKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874464;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=Jg8te5cgnsqrQLo702QC/d8v6iJfxRwGuIH6PozBGLg=;
	b=4oLps7taziMo0DSkhnhh4swZ3fIpRgaQUQ6ua7yEttrHkQkbPJhHvsGbq9DzA60JUNKE
	 SpM1ZdEeyMquAqD2paZj1paf9dUC38MqVSUfS5kThXGXiYRWawI/Zv96uF9VigPd5GXmy
	 WascGTvntcXwet/IAaRNKAtM9MJRvyvZ3cYF9vnReLUpa2hNfO8YLqb/RwBhedyMsY3pl
	 WqXPswAqR2miB+gwD960OgMsA7EuvxuuB0ZnyYiTGd4CNQ51uXHxqxVgXU7t3qKZ8f0rO
	 Ux64yO0rDz7nuJ0mX6x7tCyFXhAK1usVbpDUC7P0mzNlY9rUR5NEieXiRdm/Bw0x0SQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LwxuuS0A;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69ADA606F39E;
	Mon, 21 Dec 2026 17:34:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LwxuuS0A
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1218C1F000D9;
	Mon, 21 Dec 2026 17:34:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874464;
	bh=Jg8te5cgnsqrQLo702QC/d8v6iJfxRwGuIH6PozBGLg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=LwxuuS0A0joZxjvBaDJ+x2aEU+sqThzQVHcGI0lh8C6z+SjQbHJ8SGZXs2P4+fDVZ
	 EyztHATynz6pDe3HBAzTQ+2NNzniUGmD4c3dXGQJcCMMqVlnDqUvo32HZWMIwVMo/L
	 L5/pxZ+XRlcmYikCqPbhnCB1ox4ikEGD6dGpbGnaNRFvqgpqCWyxsvURcCOuaNf9KE
	 soY9V8kL5B33YkVxHnuCclZiLQKBxW/woH0GoOqRdLBbMBny4XiRiCcteCnBcQTamG
	 vtsITToFdJjt+kB4aMWJanl4Daq5KNWF48UD0TWSyyBevFhWIZKuQdIJY9qMnghpeZ
	 Ai5ivFv1ZpnaQ==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Jakub Kicinski <kuba@kernel.org>,
	Sashiko <netdev-bot+sashiko@kernel.org>,
	Hangbin Liu <liuhangbin@kylinos.cn>,
	Sasha Levin <sashal@kernel.org>,
	corbet@lwn.net,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.18] netlink: specs: conntrack: timestamp is a nest, not a be64
Date: Mon, 21 Dec 2026 11:59:54 -0500
Message-ID: <20261221171316.1184659-679-sashal@kernel.org>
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

[ Upstream commit 68fd293d99e469159bb131e1a965f076adbc160d ]

ctnetlink_dump_timestamp() wraps CTA_TIMESTAMP_START
and CTA_TIMESTAMP_STOP in a nest, but the spec declares CTA_TIMESTAMP
as a flat be64. ynl picks reply attributes out of the attribute set rather
than the operation's attribute list, so the mistyped attribute stops
the whole dump:

  Error decoding 'timestamp' from 'conntrack-attrs'
  Traceback (most recent call last):
    File "tools/net/ynl/pyynl/cli.py", line 314, in main
      reply = ynl.dump(args.dump, attrs)
    File "tools/net/ynl/pyynl/lib/ynl.py", line 1082, in _decode
      decoded = attr.as_scalar(attr_spec['type'], attr_spec.byte_order)
    File "tools/net/ynl/pyynl/lib/ynl.py", line 291, in as_scalar
      return format_.unpack(self.raw)[0]
  struct.error: unpack requires a buffer of 8 bytes

The tstamp extension is only attached when CONFIG_NF_CONNTRACK_TIMESTAMP
is enabled and nf_conntrack_timestamp is turned on, which is off by default
and is why every dump does not hit this.

stop is omitted for live entries, so it stays optional like every other
member here.  The pad member mirrors counter-attrs, which covers the same
nla_put_be64() padding.

Reported-by: Sashiko <netdev-bot+sashiko@kernel.org>
Closes: https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20260826220444.4054714-1-i.maximets@ovn.org
Reviewed-by: Hangbin Liu <liuhangbin@kylinos.cn>
Link: https://patch.msgid.link/20260910003852.2184031-2-kuba@kernel.org
Signed-off-by: Jakub Kicinski <kuba@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Backport `68fd293d99e4` to the checked-out v7.3.6 tree.** Its YNL
conntrack specification describes `CTA_TIMESTAMP` as a single 64-bit
integer, while its kernel emits a nested attribute. I reproduced the
reported exception through v7.3.6’s `YnlFamily.dump('get', {})` using
synthetic Netlink replies. A timestamp on the second entry caused the
entire dump to fail. With only this commit’s YAML change, the same call
returned both entries with the correct timestamp values. The patch
applies cleanly.

### Phase 1 — Commit message

| Step | Record: |
|---|---|
| 1.1 Subject | Subsystem `netlink: specs: conntrack`. The subject uses
“is” to identify a type mismatch. The intended action is to correct the
timestamp declaration. |
| 1.2 Tags | `Reported-by: Sashiko <netdev-bot+sashiko@kernel.org>` ·
`Reviewed-by: Hangbin Liu <liuhangbin@kylinos.cn>` · `Signed-off-by:
Jakub Kicinski <kuba@kernel.org>`. The other two trailers are the linked
`Closes` and `Link` below. There is no `Fixes`, `Tested-by`, `Acked-by`,
or stable `Cc` trailer. [Closes](https://netdev-ai.bots.linux.dev/sashik
o/#/patchset/20260826220444.4054714-1-i.maximets@ovn.org) · [Link](https
://patch.msgid.link/20260910003852.2184031-2-kuba@kernel.org) |
| 1.3 Body | The author reports `struct.error: unpack requires a buffer
of 8 bytes` during a conntrack dump. YNL looks up incoming attributes in
`conntrack-attrs` and passes the entire timestamp nest to the scalar
unpacker. The message identifies optional flow timestamping as the
trigger and gives no affected kernel version. [Upstream commit](https://
kernel.googlesource.com/pub/scm/linux/kernel/git/netdev/net-
next/+/68fd293d99e469159bb131e1a965f076adbc160d) |
| 1.4 Hidden fix | The subject describes a schema correction. The
traceback and local decoder test establish its operational consequence:
one timestamped entry prevents the caller from receiving the dump. |

### Phase 2 — Diff analysis

| Step | Record: |
|---|---|
| 2.1 Inventory | One file,
`Documentation/netlink/specs/conntrack.yaml`, **+16/−2** in two hunks.
No function changes. |
| 2.2 Hunk behavior | The first hunk defines `timestamp-attrs` with big-
endian `u64` children `start` and `stop`, plus `pad`. The second changes
the parent `timestamp` from a big-endian scalar to a nest referencing
that set. This changes ordinary reply decoding. |
| 2.3 Mechanism | `ctnetlink_dump_timestamp()` starts a `CTA_TIMESTAMP`
nest, writes `START`, writes `STOP` only when nonzero, and uses
`CTA_TIMESTAMP_PAD` for alignment. The UAPI assigns the three child IDs
in exactly the order declared by the patch. [Kernel
encoder](/home/sasha/linux-cve/net/netfilter/nf_conntrack_netlink.c:309)
· [UAPI enum](/home/sasha/linux-
cve/include/uapi/linux/netfilter/nfnetlink_conntrack.h:149) |
| 2.4 Quality and risk | The change matches the existing wire format and
preserves the parent attribute ID. The test verified optional `stop`,
correct byte order, padding, and replies without timestamps. Regression
risk is very low and confined to consumers of this specification. |

### Phase 3 — Git history

| Step | Record: |
|---|---|
| 3.1 Blame | `git blame` attributes the scalar declaration to Florian
Westphal’s `23fc9311a526a`, which introduced the conntrack dump
specification. Ancestry and file checks place its first mainline release
at **v6.15** and confirm its presence in local `HEAD`. |
| 3.2 Introducing commit | There is no `Fixes` trailer to follow.
Inspection of the blame-identified commit independently confirms that
its original file contained the incorrect type. |
| 3.3 Related history | The most recent local changes to this file,
`2a004bfb62bdb` and `8b348496cbec0`, correct the dump filter type and
add mask attributes. The timestamp patch was submitted first in a seven-
patch series. |
| 3.4 Author | `MAINTAINERS` lists Jakub Kicinski as a YNL and
networking maintainer. His path-limited history also shows nearby
specification corrections for DPLL, handshake, and FOU. [YNL
maintainers](/home/sasha/linux-cve/MAINTAINERS:30079) |
| 3.5 Dependencies | Patch 2, `19be13c9c1e94`, adds `timestamp` to the
`get` reply lists. It is **not a prerequisite** for this fix. The local
Python decoder uses the operation’s attribute set, and the candidate-
only test passed while `timestamp` was still absent from the dump reply
list. [Reply decoder](/home/sasha/linux-
cve/tools/net/ynl/pyynl/lib/ynl.py:1427) |

### Phase 4 — Mailing list and bug report

| Step | Record: |
|---|---|
| 4.1 Submission and review | `b4 dig` matched the exact patch ID to
`[PATCH net-next 1/7]`. Its revision search found v1 only. Hangbin Liu
reviewed the series against the conntrack code. The saved thread
contains no NAK, timestamp-specific objection, request for a revision,
or stable nomination. [Original submission](https://patch.msgid.link/202
60910003852.2184031-2-kuba@kernel.org) ·
[Review](https://lists.openwall.net/netdev/2026/09/10/161) |
| 4.2 Recipients | `b4 dig -w` confirmed that the recipients included
YNL maintainer Donald Hunter, Netfilter maintainers Pablo Neira Ayuso
and Florian Westphal, and the `netdev` and `netfilter-devel` lists.
Hangbin supplied the recorded review. |
| 4.3 Bug report | Sashiko finding `main-2-3` identifies the flat-
versus-nested mismatch, traces the scalar decoder, and rates the finding
**Medium**. The author’s submission supplies the traceback. The record
identifies one automated reporter and gives no affected-user count.
[Sashiko report](https://netdev-ai.bots.linux.dev/sashiko/#/patchset/202
60826220444.4054714-1-i.maximets@ovn.org) |
| 4.4 Series context | The six later patches address reply lists, SCTP
state names, NAT attribute IDs, helper information, per-CPU statistics,
and obsolete attributes. The first patch alone fixed the tested dump
failure. [Series and
review](https://lists.openwall.net/netdev/2026/09/10/161) |
| 4.5 Stable discussion | The canonical stable archive query returned
HTTP 403. A public-inbox mirror returned no matches for either the exact
subject or the encoder plus attribute-set names. I found no stable-
specific rationale in the retrieved material. Archive coverage is
unverified. |

### Phase 5 — Code semantics and reachability

| Step | Record: |
|---|---|
| 5.1 Functions | The diff modifies YAML only. The relevant functions
are the producer `ctnetlink_dump_timestamp()` and the consumers
`YnlFamily._decode()` and `NlAttr.as_scalar()`. |
| 5.2 Callers | The encoder has three direct callers in this tree:
`ctnetlink_dump_extinfo()` for extended replies,
`ctnetlink_conntrack_event()` on the destroy-event path, and
`__ctnetlink_glue_build()`. The demonstrated failure is on the ordinary
`get` dump path. [Encoder and callers](/home/sasha/linux-
cve/net/netfilter/nf_conntrack_netlink.c:555) |
| 5.3 Callees | The encoder calls `nf_conn_tstamp_find()`, skips the
attribute when the extension is absent, and otherwise uses
`nla_nest_start()`, `nla_put_be64()`, and `nla_nest_end()`. In YNL, the
`nest` branch recursively decodes children, the `pad` branch skips
padding, and `as_scalar()` requires an exact-size buffer. [YNL decoding
branches](/home/sasha/linux-cve/tools/net/ynl/pyynl/lib/ynl.py:1045) |
| 5.4 Reachability | A userspace `get` dump reaches
`ctnetlink_get_conntrack()` → `ctnetlink_dump_table()` →
`ctnetlink_fill_info()` with extended information enabled →
`ctnetlink_dump_extinfo()` → `ctnetlink_dump_timestamp()`. The CLI calls
`ynl.dump()` before printing its result, so an exception prevents output
of previously decoded entries too. [Dump handler](/home/sasha/linux-
cve/net/netfilter/nf_conntrack_netlink.c:1668) ·
[CLI](/home/sasha/linux-cve/tools/net/ynl/pyynl/cli.py:314) |
| 5.5 Similar patterns | `counter-attrs` already models nested big-
endian 64-bit values with a padding attribute, matching
`dump_counters()`. The separately named `CTA_TIMESTAMP_EVENT` is emitted
directly as a scalar and its declaration remains correct. [Counter
specification](/home/sasha/linux-
cve/Documentation/netlink/specs/conntrack.yaml:106) · [Event timestamp
encoder](/home/sasha/linux-cve/net/netfilter/nf_conntrack_netlink.c:387)
|

### Phase 6 — Local applicability

| Step | Record: |
|---|---|
| 6.1 Bug present | `git describe HEAD` returned **v7.3.6**, at
`1a0388846138e`. Its tracked YAML still declares `timestamp` as `u64`,
and its tracked kernel source emits the nest. [Local
declaration](/home/sasha/linux-
cve/Documentation/netlink/specs/conntrack.yaml:460) |
| 6.2 Backport difficulty | **Clean apply.** The local specification and
the candidate’s parent specification have the identical Git blob
`b1eb102ab8432`. `git apply --check --verbose` succeeded against the
checkout. No adjustments are needed. |
| 6.3 Equivalent fixes | The path-limited timestamp history search found
no alternate fix. The old declaration and the failing test directly
confirm that the problem persists in this checkout. |

### Phase 7 — Subsystem context

| Step | Record: |
|---|---|
| 7.1 Criticality | **IMPORTANT** for Netfilter conntrack inspection
through YNL. The affected deliverable is the machine-readable Netlink
specification used by the client. |
| 7.2 Activity | The last 20 path-limited commits under
`Documentation/netlink/specs/` show active specification maintenance,
including conntrack filter corrections. The corresponding Netfilter
history also shows ongoing conntrack dump maintenance. Blame dates this
particular defect to the original specification. |

### Phase 8 — Impact and risk

| Step | Record: |
|---|---|
| 8.1 Affected population | Users of the affected YNL specification who
inspect a conntrack table containing entries with the timestamp
extension. Flow timestamping is disabled by default. [Sysctl
documentation](/home/sasha/linux-
cve/Documentation/networking/nf_conntrack-sysctl.rst:159) |
| 8.2 Trigger and privilege | Creating a timestamped entry requires
`CONFIG_NF_CONNTRACK_TIMESTAMP` and timestamping enabled for its network
namespace when the extension is attached. A dump containing such an
entry triggers the failure deterministically. The live nfnetlink request
requires `CAP_NET_ADMIN` in the user namespace governing the network
namespace. [Extension allocation](/home/sasha/linux-
cve/include/net/netfilter/nf_conntrack_timestamp.h:27) · [Receive
permission check](/home/sasha/linux-cve/net/netfilter/nfnetlink.c:659) |
| 8.3 Severity | **MEDIUM.** The caller loses the complete requested
table dump, including entries decoded before the timestamped one. The
observed failure is a Python exception. |
| 8.4 Risk against benefit | The benefit is restoration of the full dump
for affected users. Risk is very low: the patch corrects one schema
attribute, and the decoder test passed both with and without timestamp
data. |

### Phase 9 — Stable decision

**9.1 Record:** Evidence for backporting includes the verified local
mismatch, reproduced loss of the whole dump, successful candidate-only
test, subsystem review, identical patch base, and clean application. The
default-off setting limits exposure. A live dump from a running v7.3.6
kernel, deployment prevalence, and exhaustive stable-list coverage were
not verified.

**9.2 Record:** Assessment against the requested checklist and the
[local stable rules](/home/sasha/linux-cve/Documentation/process/stable-
kernel-rules.rst:9).

| Criterion | Result | Evidence |
|---|---|---|
| 1. Obviously correct and tested | PASS | Child IDs, types, byte order,
and padding match the encoder. Both specifications were schema-validated
and compared through the local dump API. |
| 2. Real user-visible bug | PASS | A valid timestamp nest raises the
reported exception and aborts the request. |
| 3. Important issue | PASS | Complete loss of a requested diagnostic
dump is a concrete functional failure of medium severity. |
| 4. Small and contained | PASS | One YAML file, +16/−2, two hunks. |
| 5. No new features or APIs | PASS | The patch describes data the local
kernel already emits. |
| 6. Applies to this tree | PASS | Identical preimage and successful
`git apply --check`. |

**9.3 Record:** Documentation/specification correction with a directly
tested userspace benefit.

**9.4 Record:** The standalone patch restores timestamped conntrack
dumps on v7.3.6 with no backport adjustment.

### Verification

- **Phase 1.** Checked the repository root, Makefile, `git describe
  HEAD`, and exact-subject history. The matching project directory had
  no memory index. Read the upstream commit body and all five trailers
  from Git.
- **Phase 2.** Inspected `git show --numstat -p`, both YAML hunks, the
  UAPI enum, and the encoder. The standard diff is 36 lines including
  headers and context.
- **Phase 3.** Ran line-limited blame, inspected `23fc9311a526a`,
  checked ancestry against release tags and `HEAD`, and read the v6.15
  declaration. Reviewed path-limited file and author histories,
  `MAINTAINERS`, candidate-parent blob IDs, and the diff of
  `19be13c9c1e94`.
- **Phase 4.** Ran `b4 dig -c`, `-a`, `-w`, and `-m`. The installed `b4`
  requires `-w` and `-m` separately. Initial Lore requests
  intermittently returned HTTP 503, but `b4` retrieved the matching
  11-message thread. Read the series, replies, and Sashiko’s public
  report. Checked the canonical stable archive and searched its mirror
  by subject and underlying bug.
- **Phase 5.** Semcode was unavailable. Searched the local source for
  encoder callers and read the dump registration, extended-info path,
  timestamp helpers, sibling encoders, CLI output path, and Python
  attribute decoder.
- **Phase 6.** Compared the local and parent blobs, checked tracked-file
  state, searched path-limited history for an equivalent correction, and
  dry-ran the exact patch successfully. The checkout was not modified.
- **Phase 7.** Read the networking, YNL, and Netfilter maintainer
  entries and the last 20 commits under both the specification and
  Netfilter directories.
- **Phase 8.** Checked the timestamp configuration, namespace setting,
  extension allocation, stop assignment on deletion, and Netlink
  capability check. Exercised the local public dump method with
  synthetic two-entry multipart replies. The original schema passed the
  no-timestamp control and failed all four timestamp cases. The
  candidate passed all five, including start-only, start-plus-stop, and
  padded variants, with exact values asserted.
- **Phase 9.** Compared the results with the checked-out stable rules
  and confirmed upstream ancestry. **Unverified:** a live v7.3.6 dump.
  The running kernel differed from the checkout and the process lacked
  effective `CAP_NET_ADMIN`; the behavioral test used a simulated socket
  and the checkout’s actual decoder.

**YES**

 Documentation/netlink/specs/conntrack.yaml | 18 ++++++++++++++++--
 1 file changed, 16 insertions(+), 2 deletions(-)

diff --git a/Documentation/netlink/specs/conntrack.yaml b/Documentation/netlink/specs/conntrack.yaml
index b1eb102ab8432..2b7f16cc4133b 100644
--- a/Documentation/netlink/specs/conntrack.yaml
+++ b/Documentation/netlink/specs/conntrack.yaml
@@ -345,6 +345,20 @@ attribute-sets:
       -
         name: secctx-name
         type: string
+  -
+    name: timestamp-attrs
+    attributes:
+      -
+        name: start
+        type: u64
+        byte-order: big-endian
+      -
+        name: stop
+        type: u64
+        byte-order: big-endian
+      -
+        name: pad
+        type: pad
   -
     name: synproxy-attrs
     attributes:
@@ -458,8 +472,8 @@ attribute-sets:
         nested-attributes: secctx-attrs
       -
         name: timestamp
-        type: u64
-        byte-order: big-endian
+        type: nest
+        nested-attributes: timestamp-attrs
       -
         name: mark-mask
         type: u32
-- 
2.53.0

