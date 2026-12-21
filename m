Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874070;
	b=or9Bwvhs7EBTOZhJLcxG1klIDAbhAlVkc4832VNjC+kaamFgEi/FOcRVvVJrzAIVvbkc
	 3KLhQcF1w2QKFjuPVsCDc88RbcRQpecql9frlF25edM5MHS9HsEyRMheEJy6OJi4TPgLe
	 EG9B78X3W+AuhVzzcspYoBs7lDR72IBYB+ZqVv59Owx6UDYKp/P9V4SJU1UYXJbUqipXs
	 xYn0TUNPX+lmuqx47SFHS72Ee/gXBmXx1Cjozb9H5fImUsj0ZenUoncrMnXYKeCuKH7RO
	 ljgEGa3iv3uFKzE/NfEHqOXpP3j0+SOkaeDE6kV0EgVPck4n98TluL2hwUhuE65PEJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874070;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=+mt/BS4nm0Ulv1opAWTdQBOiQoXkNxyh8mbvHQ5qy50=;
	b=RbRAeqqbtf79m0Q6QvoYDVW9Oj7JKkDR0sJzutJQIGsRzKriapbiAUpaVFlJHCl/r955
	 ZgrBRn4IQOOu3S5E6FT/v5g9Uf1UEYE2EKncSRpKZ0y2yJHvDHkuKhCiJpPF+YD1dun7q
	 toWIU/TnJO1PYyZD/JD6XXhfOT74emu/utxGuZvhP0aQzpPTLQjE1NZnH3rnhBoviWs9X
	 erpc/DYqTNfENttvZqrtnbh5ciVT7Xg+lkRJQnIrR3DL5BijzDrihjYSoS1p+oDWtJirJ
	 vC3RfoUvCmt1PNC95z80Eo/yDcK0mM/PshczvRWAG6SZGTb7SdvLPD2TenbufWnwn9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nqdrsIlz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C41F060768B0;
	Mon, 21 Dec 2026 17:27:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nqdrsIlz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 336CA1F008B5;
	Mon, 21 Dec 2026 17:27:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874070;
	bh=+mt/BS4nm0Ulv1opAWTdQBOiQoXkNxyh8mbvHQ5qy50=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=nqdrsIlzUZ0tYulLp2Owz/gqbd2WIUZLgNpdNg6qFcRHniIGKMb/ErSbfi+66IGMG
	 ycltVjoXUhyCEJskSqIh6Pr9yQ3mtX/6HWXPZDhd9b4AqdunFvpB6qFflJ2qNNStxM
	 HspdsMsBgi0dHP59xhFn3q/T9FmxosRoNMPpKIOq0/ykOrSsZT8Ce2rbkmY7s/VV0i
	 wYpdgnh9kyBliOg1AXBWpq4HUEVHWBKtm31z7gdsv9epoiACdYilzSBhXGMVWFnl3p
	 5WID3/TH3iFb48DhpPMn59rBEs/VTFDugdL+QmgPuY1DS2YG6IIp7hDPe+pZg3WROZ
	 bst6IzX8ToxUA==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Abdifatah Suruur <suruurism@gmail.com>,
	Simon Horman <horms@kernel.org>,
	Subash Abhinov Kasiviswanathan <subash.a.kasiviswanathan@oss.qualcomm.com>,
	Paolo Abeni <pabeni@redhat.com>,
	Sasha Levin <sashal@kernel.org>,
	quic_subashab@quicinc.com,
	quic_stranche@quicinc.com,
	davem@davemloft.net,
	edumazet@google.com,
	kuba@kernel.org,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.6] net: qualcomm: rmnet: require CAP_NET_ADMIN in the real device netns for config ops
Date: Mon, 21 Dec 2026 11:56:18 -0500
Message-ID: <20261221171316.1184659-463-sashal@kernel.org>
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

From: Abdifatah Suruur <suruurism@gmail.com>

[ Upstream commit 26ee8cd69d46a14b37ba5e512084fe80d730127a ]

An rmnet device may be created with its real device in a different
netns than the rmnet device itself (rmnet_newlink() resolves it in
link_net), and the config paths below only check CAP_NET_ADMIN against
dev_net(dev), while mutating rmnet port state attached to the real
device:

- rmnet_changelink() rewrites the endpoint mux table and
  port->data_format and, via rmnet_vnd_update_dev_mtu(), can shrink the
  MTU of the rmnet endpoint netdevs.
- rmnet_add_bridge() and rmnet_del_bridge(), reachable via
  ndo_add_slave/ndo_del_slave through RTM_SETLINK IFLA_MASTER, flip
  port->rmnet_mode and port->bridge_ep on the real device's port; with
  bridge_ep pointing at a caller-owned device, rmnet_rx_handler() then
  forwards real-device ingress frames to it.
- rmnet_set_coalesce() rewrites the port aggregation parameters via
  ETHTOOL_SCOALESCE (ioctl) or ETHTOOL_MSG_COALESCE_SET (netlink),
  whose capability checks likewise only cover dev's netns.

A caller privileged only in the rmnet device's netns can therefore
rewrite the shared cellular data-path state owned by another netns, and
steer its ingress traffic.

Gate the rtnl paths with rtnl_dev_link_net_capable(), matching the
"require CAP_NET_ADMIN in the device netns for changelink" series
(vxlan/geneve, CVE-2026-68432), and gate the ethtool setter with
ns_capable() in the real device netns, mirroring the check dev_ethtool()
already applies to dev's netns.  Report the new rejections through
extack where one is available.

The gates cover the configuration paths only.  Teardown (RTM_DELLINK
reaching rmnet_dellink(), and rmnet_config_notify_cb() unregistering
the bridge when the slave device is deleted) is intentionally left
ungated: link deletion is normal netdev lifecycle behaviour, and the
changelink series this matches (vxlan/geneve, CVE-2026-68432) gated
only the configuration paths.

Reviewed-by: Simon Horman <horms@kernel.org>
Signed-off-by: Abdifatah Suruur <suruurism@gmail.com>
Reviewed-by: Subash Abhinov Kasiviswanathan <subash.a.kasiviswanathan@oss.qualcomm.com>
Link: https://patch.msgid.link/20260915195642.1912-1-suruurism@gmail.com
Signed-off-by: Paolo Abeni <pabeni@redhat.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Backport `26ee8cd69d46` to the checked-out v7.3.6 tree.** An
administrator of an rmnet endpoint can change shared port state
belonging to a backing device in another network namespace. The clearest
consequence is that the port’s bridge configuration determines where
real-device ingress traffic goes. The patch checks authority over the
backing device before changing that state. It applies cleanly, the
patched driver compiles, and all 34 isolated checks of the permission
logic passed.

### Phase 1 — Commit message

| Step | Record: |
|---|---|
| 1.1 | **`net: qualcomm: rmnet` · `require`**. Require `CAP_NET_ADMIN`
in the user namespace that owns the backing device’s network namespace
for four configuration callbacks. |
| 1.2 | `Reviewed-by: Simon Horman <horms@kernel.org>` · `Signed-off-by:
Abdifatah Suruur <suruurism@gmail.com>` · `Reviewed-by: Subash Abhinov
Kasiviswanathan <subash.a.kasiviswanathan@oss.qualcomm.com>` · `Link:
https://patch.msgid.link/20260915195642.1912-1-suruurism@gmail.com` ·
`Signed-off-by: Paolo Abeni <pabeni@redhat.com>`. These are all the
trailers. There is no `Tested-by`, independent `Reported-by`, `Fixes`,
`Acked-by`, or stable Cc in the commit. |
| 1.3 | The message identifies a mismatch between the device on which
the caller is authorized and the device whose port is modified. It
describes changes to mux routing, endpoint MTUs, bridge forwarding, and
aggregation. It gives no affected release, crash trace, or runtime test
result. Its CVE reference concerns the earlier VXLAN/Geneve work. |
| 1.4 | This is an explicit authorization fix. The protected writes and
their effects are visible in the local source. |

### Phase 2 — Diff

| Step | Record: |
|---|---|
| 2.1 | `rmnet_config.c` **+20/−1** and `rmnet_vnd.c` **+10/−1**. Five
hunks touch four callbacks and one include block, all within rmnet. |
| 2.2 | `rmnet_changelink()` now checks permission after validating the
backing device and before accessing its port. `rmnet_add_bridge()`
checks before registering or linking the slave. `rmnet_del_bridge()`
checks before looking up the slave port and unregistering the bridge.
`rmnet_set_coalesce()` checks before validating or writing aggregation
settings. The remaining hunk includes the capability and netlink
headers. |
| 2.3 | This is a missing authorization check on normal configuration
paths. All four callbacks return `-EPERM` on denial. The three with an
extack argument can report the reason. |
| 2.4 | Both bridge callbacks use `slave_dev` as the device the request
was authorized against. That matters especially on removal, where
rtnetlink obtains the existing master through the device relationship.
The checks precede the protected mutations and add no locks,
allocations, or per-packet work. |

### Phase 3 — Git history

| Step | Record: |
|---|---|
| 3.1 | Blame and release-tag ancestry place bridge support at
`60d58f971c10` in v4.15, the changelink callback at `23790ef12082` in
v4.16, and the aggregation setter at `db8a563a9d90` in v6.3. The
distinction for changelink matters: its original implementation looked
up the lower device in the endpoint’s namespace. `1eb1f43a6e37` switched
it to the stored `priv->real_dev` in v5.6. All are ancestors of this
checkout. |
| 3.2 | The final commit has no `Fixes` trailer. I also checked the
three commits named in v7. The bridge and aggregation commits introduced
those operations. `2abb5792387e` revised existing mux-update logic and
is also present locally. |
| 3.3 | Recent local file history includes `4fa0619d039f` for endpoint
lookup under RTNL and `d00c953a8f69` for endpoint lifetime during
deletion. Neither adds the missing permission check. |
| 3.4 | The bounded Qualcomm Ethernet history search found no earlier
commit by Abdifatah Suruur before this patch. Subash Abhinov
Kasiviswanathan, who reviewed it, is a listed rmnet maintainer and
authored the original bridge and changelink code.
[MAINTAINERS](/home/sasha/linux-cve/MAINTAINERS:22618) |
| 3.5 | The required helper came from `8165f7ff57d9` and is declared,
implemented, and exported in v7.3.6. Local Geneve and VXLAN already use
it. The rmnet change stands alone. [Helper
implementation](/home/sasha/linux-cve/net/core/rtnetlink.c:2501) |

### Phase 4 — Mailing-list evidence

| Step | Record: |
|---|---|
| 4.1 | `b4 dig` matched v8 by exact patch ID. `b4 dig -a` found v3–v8,
and an author search recovered v1–v2 under the earlier `changelink`
subject. Review expanded coverage to bridge operations and ethtool,
corrected which device’s MTU changes, and corrected the bridge
authorization target. V8 is the latest revision I found. [Final
submission and revision notes](https://lore.kernel.org/netdev/2026091519
5642.1912-1-suruurism@gmail.com/) |
| 4.2 | `b4 dig -w` confirmed that both listed rmnet maintainers, Simon
Horman, Jakub Kicinski, netdev, and LKML were included. Horman reviewed
v7. Kasiviswanathan reviewed v8. [Horman’s review](https://lore.kernel.o
rg/netdev/20260911104906.GC48209@horms.kernel.org/) |
| 4.3 | V1 named the author as reporter. The linked thread is the patch
discussion. I found no independent incident report, sanitizer report,
affected-user count, or published runtime result. [Original submission](
https://lore.kernel.org/netdev/20260813174727.14857-1-
suruurism@gmail.com/) |
| 4.4 | These were revisions of one patch. The prior tunnel-driver
series supplied a helper already available locally. |
| 4.5 | **There was an explicit objection to stable nomination.** The
author Cc’d stable on v7. Kicinski requested removal of the stable and
`Fixes` tags, saying “it’s not that deep.” V8 complied. His reply also
requested shorter diagnostics and removal of comments. It identified no
functional defect in the final checks. This weighs against backporting,
but the local forwarding code establishes a concrete isolation impact.
[Kicinski’s reply](https://lore.kernel.org/stable/20260914175550.4889da8
7@kernel.org/) |

### Phase 5 — Code semantics

| Step | Record: |
|---|---|
| 5.1 | The affected functions are `rmnet_changelink`,
`rmnet_add_bridge`, `rmnet_del_bridge`, and `rmnet_set_coalesce`. |
| 5.2 | Rtnetlink dispatches an existing-link update through
`.changelink`. Its master-management path invokes `.ndo_add_slave` and
`.ndo_del_slave`. The ethtool ioctl and generic-netlink paths both
dispatch to `.set_coalesce`. These are administrative configuration
callbacks. [Rtnetlink master handling](/home/sasha/linux-
cve/net/core/rtnetlink.c:3046) · [rmnet callback
registration](/home/sasha/linux-
cve/drivers/net/ethernet/qualcomm/rmnet/rmnet_vnd.c:165) |
| 5.3 | Changelink updates the endpoint table and port format.
`rmnet_vnd_update_dev_mtu()` can reduce **endpoint** MTUs. Bridge
operations set or clear forwarding state that `rmnet_rx_handler()`
consumes. `rmnet_map_update_ul_agg_config()` writes the real port’s
aggregation parameters. [MTU update](/home/sasha/linux-
cve/drivers/net/ethernet/qualcomm/rmnet/rmnet_vnd.c:389) · [Ingress
forwarding](/home/sasha/linux-
cve/drivers/net/ethernet/qualcomm/rmnet/rmnet_handlers.c:185) ·
[Aggregation writes](/home/sasha/linux-
cve/drivers/net/ethernet/qualcomm/rmnet/rmnet_map_data.c:686) |
| 5.4 | `rtnl_newlink_create()` creates the endpoint in the target
namespace, while `rmnet_newlink()` resolves the backing device in the
link namespace. Later configuration uses the saved backing-device
pointer. One qualification to the commit message: ethtool **netlink**
accepts new rmnet aggregation values. The legacy ioctl reaches the
setter but passes back the kernel-only aggregation fields obtained from
the getter. [Device lookup](/home/sasha/linux-
cve/drivers/net/ethernet/qualcomm/rmnet/rmnet_config.c:120) · [Netlink
setter](/home/sasha/linux-cve/net/ethtool/coalesce.c:582) · [Ioctl
setter](/home/sasha/linux-cve/net/ethtool/ioctl.c:2184) |
| 5.5 | Geneve and VXLAN use the same helper. It accepts an already-
authorized same-network-namespace rtnetlink operation and otherwise
checks `CAP_NET_ADMIN` against the link namespace’s owner.
[Geneve](/home/sasha/linux-cve/drivers/net/geneve.c:2474) ·
[VXLAN](/home/sasha/linux-cve/drivers/net/vxlan/vxlan_core.c:4445) |

### Phase 6 — Applicability to this checkout

| Step | Record: |
|---|---|
| 6.1 | `git describe HEAD` returned **v7.3.6**, at `1a0388846138`. Both
target files exactly match the candidate’s pre-patch blobs. All four
affected callbacks are present. |
| 6.2 | `git apply --check` passed without adjustment. I applied the
patch to a temporary copy of the driver and built the combined x86-64
`rmnet.o` against this checkout with `CONFIG_RMNET=m`. The checkout’s
existing `.config` disables rmnet and user namespaces, so that
configured image does not expose the issue. The source-tree decision
covers supported builds that enable them. |
| 6.3 | Inspection of the four callbacks, their core dispatch paths, and
path-limited history found no equivalent real-device check. The
previously added tunnel helper is available for use. |

### Phase 7 — Subsystem context

| Step | Record: |
|---|---|
| 7.1 | **IMPORTANT, driver-specific.** Qualcomm rmnet carries
multiplexed cellular data. A single physical link can serve multiple
logical data networks, so port-wide changes can affect traffic beyond
one endpoint. [Driver documentation](/home/sasha/linux-cve/Documentation
/networking/device_drivers/cellular/qualcomm/rmnet.rst:10) |
| 7.2 | The driver is maintained and continues to receive fixes. Its
last 20 local subsystem commits include endpoint lifetime, MAP frame
validation, and receive-device fixes. The affected configuration
operations are longstanding. |

### Phase 8 — Impact and risk

| Step | Record: |
|---|---|
| 8.1 | Affected deployments have rmnet enabled and an endpoint whose
backing device is in a namespace under different administrative control.
|
| 8.2 | The caller needs endpoint-side network administration rights and
an existing cross-namespace relationship. A caller without those
endpoint-side rights is blocked by the core checks. The issue needs no
timing race. Deployment frequency is unverified. |
| 8.3 | **High security impact in an affected deployment.** The caller
can change shared configuration, and bridge state controls where
backing-device ingress is transmitted. The source establishes a loss of
network isolation. No field incident or traffic capture was verified. |
| 8.4 | **High benefit for exposed deployments, low backport risk.** The
intended compatibility change is that administrators with endpoint-only
authority receive `-EPERM` for operations affecting the backing port.
The patch is confined to configuration callbacks. Device deletion and
notifier-driven cleanup keep their existing lifecycle behavior. |

### Phase 9 — Stable decision

| Step | Record: |
|---|---|
| 9.1 | **For:** concrete cross-namespace writes and forwarding
consequences, exact source match, existing helper, two reviews,
successful build, and isolated permission tests. **Against:** Kicinski
explicitly discouraged stable nomination, and exposure requires a
particular deployment topology. **Unverified:** deployment prevalence,
field incidents, and end-to-end behavior on a running v7.3.6 kernel. |
| 9.2 | **1. Correct and tested — PASS** at source, build, and isolated
permission-test level. **2. Real bug — PASS** because endpoint authority
reaches backing-port mutations. **3. Important — PASS** because ingress
routing crosses an administrative boundary. **4. Small and contained —
PASS**, 30 additions and two removals in one driver. **5. No new feature
or API — PASS. 6. Applies locally — PASS**, clean application and
successful object build. [Local stable rules](/home/sasha/linux-
cve/Documentation/process/stable-kernel-rules.rst:8) |
| 9.3 | No exception category is needed. This qualifies under the
ordinary security-fix criterion. |
| 9.4 | The demonstrated isolation failure and low integration risk
outweigh the objection to stable nomination for this checkout. |

### Verification

- **Phases 1–2:** Matched the supplied subject and trailers to the git
  commit. Compared both pre- and post-patch blobs, inspected every hunk,
  checked the per-file counts, and ran `git diff --check`.
- **Phase 3:** Ran line-limited blame on both files, inspected
  introducing commits, checked ancestry against `HEAD` and adjacent
  release tags, and searched path-limited file, author, and helper
  history. Checked reviewer roles in `MAINTAINERS`.
- **Phase 4:** Ran `b4 dig -c`, `-a`, `-w`, and `-m`, read the revision
  threads, and searched lore with `lei`. Direct web fetches failed. An
  initial stable query timed out and a temporary inode shortage
  interrupted some reads. The successful bounded stable-list query
  returned ten messages, including Kicinski’s reply. The v7 mailbox was
  read by streaming it. A later-author search found no newer revision
  through November 27.
- **Phase 5:** Semcode was unavailable. I traced registrations, callers,
  capability checks, state writes, teardown, and the receive handler in
  local source. I checked the ioctl and netlink aggregation arguments
  separately.
- **Phase 6:** Verified the tag, Makefile version, file blobs, helper
  export, clean patch application, and compiled driver object. A
  separate harness exercised the four patched callback prefixes with
  mock namespace credentials and a sentinel before port access. All **34
  cases passed**, including denial, authorized continuation, null extack
  handling, and bridge removal with the master and slave in different
  namespaces. The rmnet working files remained clean.
- **Phases 7–9:** Checked Kconfig, `.config`, driver documentation,
  recent subsystem history, and the local stable rules. The severity and
  risk ratings are judgments based on those findings. The tests did not
  exercise live hardware or a running kernel.

**YES**

 .../ethernet/qualcomm/rmnet/rmnet_config.c    | 21 ++++++++++++++++++-
 .../net/ethernet/qualcomm/rmnet/rmnet_vnd.c   | 11 +++++++++-
 2 files changed, 30 insertions(+), 2 deletions(-)

diff --git a/drivers/net/ethernet/qualcomm/rmnet/rmnet_config.c b/drivers/net/ethernet/qualcomm/rmnet/rmnet_config.c
index bed6f63facf25..8bf385ab44a90 100644
--- a/drivers/net/ethernet/qualcomm/rmnet/rmnet_config.c
+++ b/drivers/net/ethernet/qualcomm/rmnet/rmnet_config.c
@@ -312,6 +312,12 @@ static int rmnet_changelink(struct net_device *dev, struct nlattr *tb[],
 	if (!rmnet_is_real_dev_registered(real_dev))
 		return -ENODEV;
 
+	if (!rtnl_dev_link_net_capable(dev, dev_net(real_dev))) {
+		NL_SET_ERR_MSG_MOD(extack,
+				   "request modifies device in another netns");
+		return -EPERM;
+	}
+
 	port = rmnet_get_port_rtnl(real_dev);
 
 	if (data[IFLA_RMNET_MUX_ID]) {
@@ -441,6 +447,12 @@ int rmnet_add_bridge(struct net_device *rmnet_dev,
 	struct rmnet_port *port, *slave_port;
 	int err;
 
+	if (!rtnl_dev_link_net_capable(slave_dev, dev_net(real_dev))) {
+		NL_SET_ERR_MSG_MOD(extack,
+				   "request modifies device in another netns");
+		return -EPERM;
+	}
+
 	port = rmnet_get_port_rtnl(real_dev);
 
 	/* If there is more than one rmnet dev attached, its probably being
@@ -489,7 +501,14 @@ int rmnet_add_bridge(struct net_device *rmnet_dev,
 int rmnet_del_bridge(struct net_device *rmnet_dev,
 		     struct net_device *slave_dev)
 {
-	struct rmnet_port *port = rmnet_get_port_rtnl(slave_dev);
+	struct rmnet_priv *priv = netdev_priv(rmnet_dev);
+	struct net_device *real_dev = priv->real_dev;
+	struct rmnet_port *port;
+
+	if (!rtnl_dev_link_net_capable(slave_dev, dev_net(real_dev)))
+		return -EPERM;
+
+	port = rmnet_get_port_rtnl(slave_dev);
 
 	rmnet_unregister_bridge(port);
 
diff --git a/drivers/net/ethernet/qualcomm/rmnet/rmnet_vnd.c b/drivers/net/ethernet/qualcomm/rmnet/rmnet_vnd.c
index 4f0ddcedfa979..53802b485a813 100644
--- a/drivers/net/ethernet/qualcomm/rmnet/rmnet_vnd.c
+++ b/drivers/net/ethernet/qualcomm/rmnet/rmnet_vnd.c
@@ -4,9 +4,11 @@
  * RMNET Data virtual network driver
  */
 
+#include <linux/capability.h>
 #include <linux/etherdevice.h>
 #include <linux/ethtool.h>
 #include <linux/if_arp.h>
+#include <linux/netlink.h>
 #include <net/pkt_sched.h>
 #include "rmnet_config.h"
 #include "rmnet_handlers.h"
@@ -240,9 +242,16 @@ static int rmnet_set_coalesce(struct net_device *dev,
 			      struct netlink_ext_ack *extack)
 {
 	struct rmnet_priv *priv = netdev_priv(dev);
+	struct net_device *real_dev = priv->real_dev;
 	struct rmnet_port *port;
 
-	port = rmnet_get_port_rtnl(priv->real_dev);
+	if (!ns_capable(dev_net(real_dev)->user_ns, CAP_NET_ADMIN)) {
+		NL_SET_ERR_MSG_MOD(extack,
+				   "request modifies device in another netns");
+		return -EPERM;
+	}
+
+	port = rmnet_get_port_rtnl(real_dev);
 
 	if (kernel_coal->tx_aggr_max_frames < 1 || kernel_coal->tx_aggr_max_frames > 64)
 		return -EINVAL;
-- 
2.53.0

