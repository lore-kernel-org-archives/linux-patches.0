Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874080;
	b=mkKzmJtstFZmyAbJPNS9JhLPgJL/zk9DSa/S8iHFAoePNSKjLLBLJ/dZpK4+xEQbVzVs
	 SZWSlksPGoIBZJGPNFYZfMYT3Y0OjOnmZ24QqSpV5Om2JnooizOcgWYeGeQRMRbICpsQV
	 FAJMGgO+ruc/SlLi+ySgiOaMr9aerLvAW7e6KxEsyCpgIBYP58JEXKeDXdqb2s9J2t5AK
	 Q10Ykozta76pjIdGUiI2bIgyVuC70TeCZZGkBWJgEkXFNfW1q17eBikSqU15e7W6XTBlq
	 MpPyK0BeWzlCJoGguU4ef+oXxBTWSAy2JaOgUfGlNbL+GHI+NfodWxDdIDgpMUGE9eg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874080;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=9mMkZDVMQi7svqwZYq4RpkJ1UH8HUCUeYaZI/dk277g=;
	b=mQv12HMjCuXIFdUqDlpvkD7hX4wuFpT2e14nBqg+SIakPHPfQsT5ksM92r51wL/NpwQ3
	 48V5CiUB68qHfW3jwlqS/lVhY+6CfMfSoVnPAzgz2WjflE1qQYQSDq+3UFCgDL4P3s6x7
	 GTj9Ni14bTNzE7hK6D8SFlV3YY1zNENiAX9ktYSoEa/2VtBuBHhcsljg/1eHxaOWmoPIh
	 W80rW3bFz369/qWctw06aXmvx1aZYRU7IZelJPLdsvJMc3dh7FQKrEUuQd+pEsq2KpJWK
	 QmbG+t+cdgtRnQqwszUdDBHygGfNm9HVKtpLuqGpwhp9L9nQc820Iixt8lmHf/J5cwg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=U1ZxD5cm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4CA8606C8BE;
	Mon, 21 Dec 2026 17:28:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=U1ZxD5cm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DF83B1F000D9;
	Mon, 21 Dec 2026 17:27:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874080;
	bh=9mMkZDVMQi7svqwZYq4RpkJ1UH8HUCUeYaZI/dk277g=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=U1ZxD5cmC09TO56MDf+eJWc223CSo+Z26qmBNLfspE4he8KeVY17a6AHbSrH8yxG9
	 jd7rPSs7V7t717XL1ldHhQf/8r61MMNluI46k4tH+F9LtfMNdXhdmtvPZzIu6M8tlQ
	 WUHyJRsKAV5/v5Fas0cCqJLsAseE1wAiYU4JjFr83YlyPrlQ6QMkwbgD8jQVKmuGVf
	 8KbOa6zUdp3P/9T4/eyR2qOCYZr9obk+JUt/b/KdVMDdJVWbq9sSvK7BjiLYykP52F
	 mItliZRLIkGsWOW2b12YKIQup62HTtJJxI+8vJfflxP6U7RdcYkjCzIIoXchnskd5z
	 XQRyBKL5H9DKQ==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Maoyi Xie <maoyixie.tju@gmail.com>,
	Johannes Berg <johannes.berg@intel.com>,
	Sasha Levin <sashal@kernel.org>,
	kvalo@kernel.org,
	davem@davemloft.net,
	edumazet@google.com,
	kuba@kernel.org,
	pabeni@redhat.com,
	linux-wireless@vger.kernel.org,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.1] wifi: mac80211_hwsim: send config events to the radio's net namespace
Date: Mon, 21 Dec 2026 11:56:23 -0500
Message-ID: <20261221171316.1184659-468-sashal@kernel.org>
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

From: Maoyi Xie <maoyixie.tju@gmail.com>

[ Upstream commit eb0a9f21deb3632d9285bbc80a3adb6e87c4c0ab ]

hwsim_mcast_config_msg() falls back to genlmsg_multicast() when it has no
genl_info, and that only reaches init_net. A radio in another namespace
therefore has its DEL_RADIO announced in init_net, while its own namespace
hears nothing.

Multicast to wiphy_net() instead, the net that GET and DUMP already filter
on. Tested with a config-group listener in each namespace, on a base and a
patched kernel.

Assisted-by: Claude:claude-opus-5 codeql
Signed-off-by: Maoyi Xie <maoyixie.tju@gmail.com>
Link: https://patch.msgid.link/20260904140300.3402053-1-maoyixie.tju@gmail.com
Signed-off-by: Johannes Berg <johannes.berg@intel.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

I recommend backporting `eb0a9f21deb36` to the checked-out **v7.3.6**
tree. When a simulated radio is automatically deleted in a non-initial
network namespace, its listener misses `DEL_RADIO`, while a listener in
`init_net` can receive the radio’s ID and name. The author verified the
delivery error with listeners in both namespaces. All seven patch hunks
apply cleanly, and I compiled the patched driver object against this
checkout.

### Phase 1 — Commit message

| Step | Record: |
|---|---|
| 1.1 Subject | Subsystem `wifi: mac80211_hwsim`. Action `send`. The
stated intent is to deliver configuration events in the radio’s network
namespace. |
| 1.2 Tags | `Assisted-by: Claude:claude-opus-5 codeql` · `Signed-off-
by: Maoyi Xie <maoyixie.tju@gmail.com>` · `Link:` to the September 4
submission · `Signed-off-by: Johannes Berg <johannes.berg@intel.com>`.
These are the complete trailers on the commit. [Submission](https://patc
h.msgid.link/20260904140300.3402053-1-maoyixie.tju@gmail.com) |
| 1.3 Body | The author identifies the missing `genl_info` as the
condition that selects `genlmsg_multicast()`, which targets `init_net`.
The reported symptom is an event delivered to the wrong listener. The
author tested base and patched kernels but gave no kernel version or
crash trace. |
| 1.4 Hidden fix | The subject describes routing. The body identifies a
concrete userspace failure and the test used to verify it. |

### Phase 2 — Diff analysis

| Step | Record: |
|---|---|
| 2.1 Inventory | One file,
`drivers/net/wireless/virtual/mac80211_hwsim_main.c`, with 10 insertions
and 9 deletions across five static functions. |
| 2.2 Hunk behavior | **1.** `hwsim_mcast_config_msg()` takes a
namespace and uses it for fallback multicast. **2–3.**
`hwsim_mcast_new_radio()` accepts and forwards that namespace. **4.**
`mac80211_hwsim_new_radio()` supplies the wiphy namespace after
successful registration. **5–6.** `hwsim_mcast_del_radio()` accepts and
forwards it. **7.** `mac80211_hwsim_del_radio()` supplies the wiphy
namespace before hardware unregistration. |
| 2.3 Mechanism | A destination-selection error. The old helper
explicitly passes `&init_net`. The replacement sends through the
supplied namespace’s Generic Netlink socket. Request-driven operations
still use `genl_notify()`, which obtains the namespace from the request.
[Multicast implementation](/home/sasha/linux-
cve/include/net/genetlink.h:526) · [Request
notification](/home/sasha/linux-cve/net/netlink/genetlink.c:1998) |
| 2.4 Quality | The fix selects the same namespace that local GET and
DUMP use to decide who can see the radio. It preserves the message
attributes, multicast group, allocation behavior, and error handling.
Regression risk is low. [GET filter](/home/sasha/linux-
cve/drivers/net/wireless/virtual/mac80211_hwsim_main.c:7036) · [DUMP
filter](/home/sasha/linux-
cve/drivers/net/wireless/virtual/mac80211_hwsim_main.c:7080) |

### Phase 3 — Git history

| Step | Record: |
|---|---|
| 3.1 Blame | `62759361eb49` introduced the fallback and `579a05f29611`
added deletion notifications, both first released in v3.19.
`100cb9ff40e0` enabled radio management from non-initial namespaces in
v4.8, establishing the reported scenario. All three are ancestors of
local `HEAD`. |
| 3.2 Origin | The committed message has no `Fixes:` trailer. The
original submission named `100cb9ff40e0`. Its diff added namespace-aware
creation, GET and DUMP filtering, and namespace-exit cleanup. |
| 3.3 Related history | `28ef8b49a338` fixed a missing announcement for
radio index zero. `c74619e7602e` restricted which radios socket release
removes. Neither corrects the notification destination. |
| 3.4 Author | Maoyi Xie also authored local wireless fixes
`240c8d2c717b` and `aa6dcd5c8dd9`, in other drivers. Johannes Berg is
the listed maintainer for this file and signed off the candidate.
[MAINTAINERS](/home/sasha/linux-cve/MAINTAINERS:15662) |
| 3.5 Dependencies | The required namespace accessor and multicast API
both exist locally. File history, the standalone submission, clean
application, and successful compilation support taking this commit on
its own. |

### Phase 4 — Mailing-list investigation

| Step | Record: |
|---|---|
| 4.1 Submission and revisions | `b4 dig` matched the patch by ID. I
verified v1 from August 9 and v2 from September 4. Both have the same
patch ID. Berg asked for a commit-message rewrite and questioned the
`Fixes:` and stable trailers. V2 records their removal. Its newer-
revision query found no later submission. [V1](https://patch.msgid.link/
20260809113908.2218030-1-maoyixie.tju@gmail.com) ·
[Review](https://lore.kernel.org/linux-wireless/cbbf805aae72d8a605cff52a
5264d1048a476f7c.camel@sipsolutions.net/) · [V2](https://patch.msgid.lin
k/20260904140300.3402053-1-maoyixie.tju@gmail.com) |
| 4.2 Reviewers | Both revisions went to Berg, `linux-wireless`, and
`linux-kernel`. V1 also copied `stable`. Berg’s reply addresses the
explanation and trailers. The commit records his sign-off. |
| 4.3 Bug report | In v1, Xie reports reproducing the event misdelivery
as an unprivileged user in QEMU. V2 records testing with a listener in
each namespace on base and patched kernels. The archive search found one
reporting author and no independent test report. [Author’s report](https
://patch.msgid.link/20260809113908.2218030-1-maoyixie.tju@gmail.com) |
| 4.4 Series | Both submissions contain a single patch. Comparing their
patch IDs confirms that the revision changed the explanation while
retaining the code. |
| 4.5 Stable discussion | The stable archive returned v1 and Berg’s
reply. The nomination came from the author. Berg questioned whether the
trailers were needed, and the retrieved discussion contains no reviewer
endorsement for stable or technical objection to the implementation.
[Stable-list reply](https://lore.kernel.org/stable/cbbf805aae72d8a605cff
52a5264d1048a476f7c.camel@sipsolutions.net/) |

### Phase 5 — Call paths and reachability

| Step | Record: |
|---|---|
| 5.1 Functions | The five modified functions are the common multicast
helper, the NEW and DEL message builders, and the driver’s radio
creation and deletion functions listed in 2.2. |
| 5.2 Callers | The two builders call the common helper. Each builder
has one caller, its corresponding lifecycle function. Creation runs from
the netlink NEW handler and module initialization. Deletion runs from
explicit DEL, socket-release cleanup, namespace exit, and the driver’s
bulk cleanup. |
| 5.3 Callees | The builders allocate and finalize a netlink message.
DEL puts the radio ID and name in it. The driver sends that message
before unregistering and freeing the hardware. [Deletion
path](/home/sasha/linux-
cve/drivers/net/wireless/virtual/mac80211_hwsim_main.c:6215) |
| 5.4 Reachability | For a destroy-on-close radio, socket release
reaches `mac80211_hwsim_netlink_notify()`, then `remove_user_radios()`,
then `mac80211_hwsim_del_radio(..., NULL)`. This reaches the faulty
branch through an ordinary lifecycle operation. Explicit DEL supplies
`info`. Module initialization creates its radios in `init_net`. [Socket-
release cleanup](/home/sasha/linux-
cve/drivers/net/wireless/virtual/mac80211_hwsim_main.c:7170) |
| 5.5 Similar patterns | The common helper contains the driver’s sole
plain `genlmsg_multicast()` call. Nearby nl80211 code already uses
`genlmsg_multicast_netns()` with `wiphy_net()` for configuration events.
[nl80211 example](/home/sasha/linux-cve/net/wireless/nl80211.c:20743) |

### Phase 6 — Local applicability

| Step | Record: |
|---|---|
| 6.1 Local tree | `git describe HEAD` returned `v7.3.6`, commit
`1a0388846138`. The faulty fallback is present at line 4411. [Local
driver](/home/sasha/linux-
cve/drivers/net/wireless/virtual/mac80211_hwsim_main.c:4411) |
| 6.2 Application | `git apply --check --verbose` accepted all seven
hunks with a five-line offset. The local file differs from the
candidate’s parent in unrelated stop and frame-receive code. No backport
edits were needed. |
| 6.3 Equivalent fix | Local history and direct inspection confirm that
the related cleanup and notification fixes leave this fallback in place.
|

### Phase 7 — Subsystem context

| Step | Record: |
|---|---|
| 7.1 Criticality | **PERIPHERAL.** `CONFIG_MAC80211_HWSIM` enables a
virtual 802.11 radio driver used to test mac80211 and wireless userspace
tools. [Kconfig](/home/sasha/linux-
cve/drivers/net/wireless/virtual/Kconfig:1) |
| 7.2 Activity | The latest 20 local commits under
`drivers/net/wireless/virtual/` include active work on radio cleanup, TX
status, and PMSR. Blame independently establishes the much older origin
of this fallback. |

### Phase 8 — Impact and risk

| Step | Record: |
|---|---|
| 8.1 Population | Users of the hwsim driver who manage or monitor
simulated radios across network namespaces. The checkout’s `.config`
disables hwsim by default for this build. |
| 8.2 Trigger and permissions | Automatic deletion of a radio in a non-
initial namespace takes the affected path. The socket-close case is
deterministic. Creating a radio requires `CAP_NET_ADMIN` in the user
namespace governing the network namespace. A listener needs no such
capability to join hwsim’s `config` group. Deployment frequency is
unknown. [Group definition](/home/sasha/linux-
cve/drivers/net/wireless/virtual/mac80211_hwsim_main.c:724) ·
[Permission check](/home/sasha/linux-cve/net/netlink/genetlink.c:1186) |
| 8.3 Severity | **MEDIUM.** A listener misses a real lifecycle event,
and the radio ID and name cross a namespace boundary. The author
describes the exposed simulator metadata as low value. The documented
impact is limited to event delivery and metadata visibility. |
| 8.4 Balance | Moderate benefit for affected users, low implementation
risk. The change corrects a tested namespace boundary in an existing
notification with a private, single-file change. |

### Phase 9 — Decision

| Step | Record: |
|---|---|
| 9.1 Evidence | **For:** observable misdelivery, unprivileged
visibility of another namespace’s radio metadata, author testing,
matching local code, clean application, and successful compilation.
**Against:** a specialized test driver, limited metadata exposure, and
the maintainer’s reservation about stable nomination. **Unresolved:**
deployment prevalence and independent runtime confirmation on this exact
checkout. |
| 9.2 Stable criteria | **1. PASS** — destination verified in code and
behavior tested by the author. **2. PASS** — listeners receive incorrect
lifecycle information. **3. PASS** — cross-namespace delivery and a lost
event are a concrete isolation and correctness issue. **4. PASS** — one
file, +10/−9. **5. PASS** — existing command, attributes, and multicast
group. **6. PASS** — clean application and successful driver-object
build. [Local stable rules](/home/sasha/linux-
cve/Documentation/process/stable-kernel-rules.rst:7) |
| 9.3 Exception | None applies. This qualifies as an ordinary bug fix. |
| 9.4 Decision | Backport the commit to v7.3.6 as written. The verified
delivery failure and small correction justify inclusion despite the
driver’s narrow audience. |

### Verification

- **Phase 1:** Identified the repository root and detached `HEAD`,
  checked the Makefile and `git describe`, and located the exact subject
  on `origin/master` with a path-limited search. Read the stored commit
  body and all trailers. The matching project directory had no `memory/`
  index.
- **Phase 2:** Read the complete Git diff and numstat, the local
  lifecycle functions, and the implementations of `genl_notify()`,
  `genlmsg_multicast()`, and `genlmsg_multicast_netns()`. Confirmed five
  functions and seven hunks.
- **Phase 3:** Ran line-limited blame, inspected the origin commits, and
  checked ancestry at the adjacent release tags and at `HEAD`. Searched
  path-limited file, function, author, and subsequent upstream history.
  Checked the maintainer entry.
- **Phase 4:** Ran `b4 dig -c` and its `-a`, `-w`, and `-m` modes.
  Different modes selected different matching revisions, so I read both
  mailboxes, compared patch IDs, and queried for newer revisions. Direct
  web opens and some archive queries failed. Successful mailbox queries
  against `linux-wireless` and `stable` recovered the submissions and
  review described above.
- **Phase 5:** Semcode was unavailable. `git grep`, `rg`, and function-
  body inspection established the callers, callees, socket-release
  notifier, permission checks, namespace filters, and comparable nl80211
  event path.
- **Phase 6:** Compared the candidate parent’s file with `HEAD`,
  searched local history for equivalent changes, and ran the application
  check. Applied the patch to a temporary copy of the v7.3.6 driver and
  built `mac80211_hwsim.o` with `CONFIG_MAC80211_HWSIM=m`. `file` and
  `nm` confirmed the compiled object and affected symbols. The
  checkout’s driver source remained clean.
- **Phase 7:** Read the driver Kconfig, Makefile, documentation, and
  latest 20 path-limited subsystem commits.
- **Phase 8:** Cross-checked the reported observations against the DEL
  payload, config-group flags, Generic Netlink access checks, and
  destroy-on-close path. Local runtime behavior and the number of
  affected deployments remain **unverified**.
- **Phase 9:** Compared the evidence with the checkout’s stable rules
  and confirmed the candidate is an ancestor of `origin/master`. The
  recommendation rests on the verified routing error, its reported test,
  and local applicability.

**YES**

 .../wireless/virtual/mac80211_hwsim_main.c    | 19 ++++++++++---------
 1 file changed, 10 insertions(+), 9 deletions(-)

diff --git a/drivers/net/wireless/virtual/mac80211_hwsim_main.c b/drivers/net/wireless/virtual/mac80211_hwsim_main.c
index ea56b87cf0ea6..bcc24eb87107d 100644
--- a/drivers/net/wireless/virtual/mac80211_hwsim_main.c
+++ b/drivers/net/wireless/virtual/mac80211_hwsim_main.c
@@ -4401,15 +4401,15 @@ struct hwsim_new_radio_params {
 	bool background_radar;
 };
 
-static void hwsim_mcast_config_msg(struct sk_buff *mcast_skb,
+static void hwsim_mcast_config_msg(struct sk_buff *mcast_skb, struct net *net,
 				   struct genl_info *info)
 {
 	if (info)
 		genl_notify(&hwsim_genl_family, mcast_skb, info,
 			    HWSIM_MCGRP_CONFIG, GFP_KERNEL);
 	else
-		genlmsg_multicast(&hwsim_genl_family, mcast_skb, 0,
-				  HWSIM_MCGRP_CONFIG, GFP_KERNEL);
+		genlmsg_multicast_netns(&hwsim_genl_family, net, mcast_skb, 0,
+					HWSIM_MCGRP_CONFIG, GFP_KERNEL);
 }
 
 static int append_radio_msg(struct sk_buff *skb, int id,
@@ -4493,7 +4493,8 @@ static int append_radio_msg(struct sk_buff *skb, int id,
 	return 0;
 }
 
-static void hwsim_mcast_new_radio(int id, struct genl_info *info,
+static void hwsim_mcast_new_radio(int id, struct net *net,
+				  struct genl_info *info,
 				  struct hwsim_new_radio_params *param)
 {
 	struct sk_buff *mcast_skb;
@@ -4513,7 +4514,7 @@ static void hwsim_mcast_new_radio(int id, struct genl_info *info,
 
 	genlmsg_end(mcast_skb, data);
 
-	hwsim_mcast_config_msg(mcast_skb, info);
+	hwsim_mcast_config_msg(mcast_skb, net, info);
 	return;
 
 out_err:
@@ -6195,7 +6196,7 @@ static int mac80211_hwsim_new_radio(struct genl_info *info,
 	hwsim_radios_generation++;
 	spin_unlock_bh(&hwsim_radio_lock);
 
-	hwsim_mcast_new_radio(idx, info, param);
+	hwsim_mcast_new_radio(idx, wiphy_net(data->hw->wiphy), info, param);
 
 	return idx;
 
@@ -6213,7 +6214,7 @@ static int mac80211_hwsim_new_radio(struct genl_info *info,
 }
 
 static void hwsim_mcast_del_radio(int id, const char *hwname,
-				  struct genl_info *info)
+				  struct net *net, struct genl_info *info)
 {
 	struct sk_buff *skb;
 	void *data;
@@ -6239,7 +6240,7 @@ static void hwsim_mcast_del_radio(int id, const char *hwname,
 
 	genlmsg_end(skb, data);
 
-	hwsim_mcast_config_msg(skb, info);
+	hwsim_mcast_config_msg(skb, net, info);
 
 	return;
 
@@ -6251,7 +6252,7 @@ static void mac80211_hwsim_del_radio(struct mac80211_hwsim_data *data,
 				     const char *hwname,
 				     struct genl_info *info)
 {
-	hwsim_mcast_del_radio(data->idx, hwname, info);
+	hwsim_mcast_del_radio(data->idx, hwname, wiphy_net(data->hw->wiphy), info);
 	debugfs_remove_recursive(data->debugfs);
 	ieee80211_unregister_hw(data->hw);
 	device_release_driver(data->dev);
-- 
2.53.0

