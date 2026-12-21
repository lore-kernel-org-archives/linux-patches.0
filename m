Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797870182;
	b=CkPpxrS7YPP8Bsnzm61k+nfCfnwn4Rxq0/VRm0PN2fWeqW1bcWcxBPBnBUY0KcgkqRwd
	 oCGSLSzJNDkfU7lQAYvcIYO3VJJ9R0WQW8TOG/04LBrQebnK7qvqJLgR5k13IjYd3GQlA
	 U2Z3NByd/YFfMaTY9eiGpIwIzm+HNiswG3fGzxBgJ1YuzdJfnA+wZUIWHwvYvSZbytWxy
	 KCRp6Y76QsQ4jbvx7k5A04Gyqc3bzE5SuiB7iowp8ghsaUH/frD/RgeJJUucwJ7ueh7Z2
	 M2Af6l9R555gofq+ZjRGsW+Cj32GedLEVr118v79lh++Bl7bV4iYuyF51ydy/JEFwRQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797870182;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ApfRqkhrfucaJL2Ws6TIrjQES4JK4EW5Q6yMBo7IkHs=;
	b=dEJsEvTG25KeHhrRQkLXqMqN/H+S20lpBok3IOZ7qp1+Shijrl0kZSG89OB2EvGplkFb
	 0/uzCcAZz4tkiFVZPfVkjRvaGavpzIUVrlvcEgIYDAXpB5n0B0Gtk6l+mwE1dFpHImTQR
	 fpxBpo2PQPMdKsXB/0N2R7AW6dvQofbtVNJqxZC3V0otmw3PYBH4pqQF1hx55qJDE2B8F
	 z7DJCXukzXg+giW6bTIlyYVby5le6O/9BNeuVEIlDbvgmjT+7yxV2nMHLJ8vcyZehnGhO
	 jlowLi+fTxlF5ZUmRF4bAYNMX0TIc39dXxXPb4zfH7RfDNPkgFW2Q/AEh9PzcSPyL+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=zT1O7jxO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8FA7606A333;
	Mon, 21 Dec 2026 16:23:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=zT1O7jxO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 359731F000D9;
	Mon, 21 Dec 2026 16:23:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797870182;
	bh=ApfRqkhrfucaJL2Ws6TIrjQES4JK4EW5Q6yMBo7IkHs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=zT1O7jxOX7YOnuFNYrvAsPQDLoZuYJYf3ahr+gxB8w3x0xqPSXFi61sJmz0H3mRpu
	 TcDs/r3bzTVZM2tdpAFbTJjlRhH8WnhN4ZwGTRDy6vSlN8l1Uf7/YC2FqQ3e9qNDuS
	 9VYJS8LE+Q7UdsYaiK4LlHkKKOMhPykTflfDFgi8=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Nikolay Aleksandrov <razor@blackwall.org>,
	Florian Westphal <fw@strlen.de>,
	Pablo Neira Ayuso <pablo@netfilter.org>
Subject: [PATCH 6.18 335/336] netfilter: disable br_netfilter in user namespaces
Date: Mon, 21 Dec 2026 16:54:36 +0100
Message-ID: <20261221155111.175366796@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221155103.306125005@linuxfoundation.org>
References: <20261221155103.306125005@linuxfoundation.org>
User-Agent: quilt/0.69
X-stable: review
X-Patchwork-Hint: ignore
X-Mailing-List: patches@lists.linux.dev
List-Id: <patches.lists.linux.dev>
List-Post: <mailto:patches@lists.linux.dev>
List-Help: <mailto:patches+help@lists.linux.dev>
List-Subscribe: <mailto:patches+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:patches+unsubscribe@lists.linux.dev>
List-Owner: <mailto:patches+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

6.18-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Florian Westphal <fw@strlen.de>

commit 18e03721933c3193d7ac450976ca0e5e560b224f upstream.

br_netfilter has way too many bugs, schedule for removal and disable
the feature in user namespaces.

In particular, we get more and more gadgets to have bridge ports escape
rcu_read_lock() protection, then underlying device gets reconfigured
(macvlan or something else), then reinject into network stack causes
crash because net_device is assumed to still have bridge rx data
associated with it.

br_netfilter is an ancient kludge that emulates ip stack from within the
bridge and then calls into ipv4/ipv6 netfilter hooks to have bridged
frames processed via iptables/ip6tables by setting the 'call-iptables'
sysctls to 1. It is NOT related to ebtables or nftables 'bridge' family
at all.

Note that in addition to call-iptables, sysctls, the bridge also exposes
call-iptables per bridge device via netlink and sysfs
('BROPT_NF_CALL_IPTABLES') toggles.

Those are still available, the brnet structure is scoped to br_netfilter;
exposing it bridge-wide is a big no-no.

This relies on brnf_device_event() no longer registering the base
br_netfilter hooks, so while BROPT_NF_CALL_IPTABLES can be set, it
has no effect because the hooks that evaluate this feature bit
are never registered.

brnf_init_net can no longer depend on CONFIG_SYSCTL, else such builds
never disable support in user namespaces.

Cc: Nikolay Aleksandrov <razor@blackwall.org>
Signed-off-by: Florian Westphal <fw@strlen.de>
Reviewed-by: Nikolay Aleksandrov <razor@blackwall.org>
Signed-off-by: Pablo Neira Ayuso <pablo@netfilter.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 Documentation/networking/bridge.rst |    5 +++--
 net/bridge/br_netfilter_hooks.c     |   33 +++++++++++++++++++++++----------
 2 files changed, 26 insertions(+), 12 deletions(-)

--- a/Documentation/networking/bridge.rst
+++ b/Documentation/networking/bridge.rst
@@ -255,8 +255,9 @@ Netfilter
 =========
 
 The bridge netfilter module is a legacy feature that allows to filter bridged
-packets with iptables and ip6tables. Its use is discouraged. Users should
-consider using nftables for packet filtering.
+packets with iptables and ip6tables. This feature is scheduled for removal and
+not available in user namespaces. Consider using nftables for packet filtering
+instead.
 
 The older ebtables tool is more feature-limited compared to nftables, but
 just like nftables it doesn't need this module either to function.
--- a/net/bridge/br_netfilter_hooks.c
+++ b/net/bridge/br_netfilter_hooks.c
@@ -53,6 +53,7 @@ static unsigned int brnf_net_id __read_m
 
 struct brnf_net {
 	bool enabled;
+	bool in_userns;
 
 #ifdef CONFIG_SYSCTL
 	struct ctl_table_header *ctl_hdr;
@@ -1106,7 +1107,7 @@ static int brnf_device_event(struct noti
 
 	net = dev_net(dev);
 	brnet = net_generic(net, brnf_net_id);
-	if (brnet->enabled)
+	if (brnet->enabled || brnet->in_userns)
 		return NOTIFY_OK;
 
 	ret = nf_register_net_hooks(net, br_nf_ops, ARRAY_SIZE(br_nf_ops));
@@ -1235,9 +1236,11 @@ static inline void br_netfilter_sysctl_d
 	brnf->filter_pppoe_tagged = 0;
 	brnf->pass_vlan_indev = 0;
 }
+#endif
 
 static int br_netfilter_sysctl_init_net(struct net *net)
 {
+#ifdef CONFIG_SYSCTL
 	struct ctl_table *table = brnf_table;
 	struct brnf_net *brnet;
 
@@ -1265,25 +1268,39 @@ static int br_netfilter_sysctl_init_net(
 
 		return -ENOMEM;
 	}
-
+#endif
 	return 0;
 }
 
 static void br_netfilter_sysctl_exit_net(struct net *net,
 					 struct brnf_net *brnet)
 {
-	const struct ctl_table *table = brnet->ctl_hdr->ctl_table_arg;
+#ifdef CONFIG_SYSCTL
+	struct ctl_table_header *header = brnet->ctl_hdr;
+	const struct ctl_table *table;
 
-	unregister_net_sysctl_table(brnet->ctl_hdr);
+	if (!header)
+		return;
+
+	table = header->ctl_table_arg;
+	unregister_net_sysctl_table(header);
 	if (!net_eq(net, &init_net))
 		kfree(table);
+#endif
 }
 
 static int __net_init brnf_init_net(struct net *net)
 {
+	if (net->user_ns != &init_user_ns) {
+		struct brnf_net *brnet = net_generic(net, brnf_net_id);
+
+		brnet->in_userns = true;
+		pr_warn_once("br_netfilter no longer supported in user namespaces\n");
+		return 0;
+	}
+
 	return br_netfilter_sysctl_init_net(net);
 }
-#endif
 
 static void __net_exit brnf_exit_net(struct net *net)
 {
@@ -1295,15 +1312,11 @@ static void __net_exit brnf_exit_net(str
 		brnet->enabled = false;
 	}
 
-#ifdef CONFIG_SYSCTL
 	br_netfilter_sysctl_exit_net(net, brnet);
-#endif
 }
 
 static struct pernet_operations brnf_net_ops __read_mostly = {
-#ifdef CONFIG_SYSCTL
 	.init = brnf_init_net,
-#endif
 	.exit = brnf_exit_net,
 	.id   = &brnf_net_id,
 	.size = sizeof(struct brnf_net),
@@ -1324,7 +1337,7 @@ static int __init br_netfilter_init(void
 	}
 
 	RCU_INIT_POINTER(nf_br_ops, &br_ops);
-	printk(KERN_NOTICE "Bridge firewalling registered\n");
+	pr_warn("br_netfilter is slated for removal in 2027.\n");
 	return 0;
 }
 


