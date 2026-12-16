Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797436992;
	b=tjfQBS5IBttaXJztLBVmF0ZrCx0HsYuy97Ektx1zOEUJaayspPTlI6G0CggYfxZ7igjv
	 WNvHM+kPtqPe6x8QQanmKdelZjg5AZ4CvxEjw5ZCly5EE+djap0sfa28eeHCUsNsS+Pbs
	 6ASD1IieaR20qthURJ4NuSlmIBworj4i9/UZJFtiaC/71hItOXcHkCNvoB0ARnCM1PoSl
	 1M1QhLiNDBMEvBX4hnqcCD/2rhjkV4pfoAeGSAK82Ox4SaZaNeSyIbF+IDOcRdlyGGLgX
	 4EJavUeiyBH1FKthNBtKSQ7zR/OXkFsX2npzEsLRufpYvCYtlVzVcCQH9ggdwdWyl2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436992;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=DDH8ebaXo1fG3mmHjAkpJ4NuZO/pkbS1NIHYPSc6PsA=;
	b=QD70DxHExigxYb6WMvyLBnNaeqOR2RjcTXT1fyzuxuJHMe1nZE//IZ8BWFjSCO/q4Iww
	 qBK8o2yTKgayk1Yzjn/rBCFMlY8E0ZOnLVLwkhZthkcRS5foTTY4K0zKNyy7M+QdOr3a6
	 Q6F5sAvI0KrnWVc/wSyiZJGD4ZlmQsoEqyZN4sL+Jxxj9RdjlkKGjtiscTjMmyBPkfuh5
	 vZkLB2GclhlifA35Njs/DKpK6qJJN3JWOeXxUoZatR531DjByiPGceXVc2hRPiirhwsxb
	 Zawb5GPj95jLrUeQj5x2Guq3nRv+jFUTYE+S6u4TRFoGl9nG9pqooKK8eI2s+IvW+2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=g94z6vxa;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41A74606A334;
	Wed, 16 Dec 2026 16:03:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=g94z6vxa
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 62F4D1F01568;
	Wed, 16 Dec 2026 16:03:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797436991;
	bh=DDH8ebaXo1fG3mmHjAkpJ4NuZO/pkbS1NIHYPSc6PsA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=g94z6vxa4HLjPasMcsmI0fu8DR5Qdtn6iCN1HndClOo0pEK8ctYaMUSOGFHYz5+Dc
	 T9sLRc/OG+8Js9f4yvFT2E0EgaCRXRwP0gBgecQplSLQ6UEYUQfXzZNaQzHZug99fl
	 bEfv9W0tGqjuUJJNkatLr5NWlORguPFyn49jbpso=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	James Sawyer <james@jamessawyer.co.uk>,
	Ido Schimmel <idosch@nvidia.com>,
	Willem de Bruijn <willemb@google.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 130/986] ipv4: do not trust ICMP-locked PMTU while forwarding
Date: Wed, 16 Dec 2026 15:39:49 +0100
Message-ID: <20261216145332.711695122@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145329.350441726@linuxfoundation.org>
References: <20261216145329.350441726@linuxfoundation.org>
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

From: James Sawyer <james@jamessawyer.co.uk>

[ Upstream commit f3d14cc756d52b777940c60773c776e47d023154 ]

Commit f87c10a8aa1e ("ipv4: introduce ip_dst_mtu_maybe_forward and
protect forwarding path against pmtu spoofing") made the forwarding
path ignore path MTUs learned from ICMP, because they can be forged,
and only honour an MTU the administrator locked on the route.

Commit d52e5a7e7ca4 ("ipv4: lock mtu in fnhe when received PMTU <
net.ipv4.route.min_pmtu") made ICMP-learned values below min_pmtu
"locked" as well, so the host stops setting DF on its own packets, and
switched ip_dst_mtu_maybe_forward() to ip_mtu_locked(). As a result the
only learned PMTU that forwarding still trusts is a value below
min_pmtu, which is the value an off-path attacker would pick.

One ICMP fragmentation-needed message sent to a router, quoting a UDP
packet from the router to a destination D with an MTU below 552, makes
the router clamp to 552 every DF packet it forwards to D, for 600 s,
renewable. Hosts behind the router get frag-needed (mtu = 552) from
their gateway, and DF traffic larger than that (for example QUIC, which
needs 1200 bytes) to D fails; their TCP MSS to D drops to 500. No socket
has to match the quoted packet: a quoted ICMP echo reply reaches
ipv4_update_pmtu() through icmp_err(), and a quoted UDP packet does so
through udp_err_update_exception().

While forwarding, trust only the administrative lock again, in both
places the helper tests it; the 576-byte clamp for gateway routes
further down must not apply to an ICMP-induced lock either. Local
traffic keeps the 2018 behaviour (no DF on its own packets).

Reproduced on 7.0.0-43-generic (Ubuntu 26.04) with network namespaces:
a NAT gateway with two inside hosts, an attacker that can reach only
the gateway's public address and D, and UDP 1200-byte payloads with
IP_PMTUDISC_DO and IP_PMTUDISC_PROBE from both inside hosts: 0 of 3
delivered after one forged message with MTU 551 (3 runs); delivered
after a forged MTU of 1000 (unlocked) and with net.ipv4.route.min_pmtu=68
(the same value stored unlocked). Quoting an echo reply instead of UDP
gave the same result. The same worked from an inside host against a
gateway whose input policy trusts its LAN. An independent reproduction
on a second VM with separately written scripts matched every case.

Tested on v7.4-rc1 in QEMU with the same setup: unpatched, one forged
MTU 551 left 0 of 3 DF datagrams delivered from each inside host; with
this patch the exception is still stored ("mtu lock 552") but forwarded
traffic is unaffected (3 of 3, ping -M do 1400 passes), and the
router's own output still honours the stored PMTU. Built with W=1
(ip_forward.o, ip_output.o) without warnings.

The netfilter flowtable uses the same helper and is covered by this
change. IPVS (dst_mtu() in ip_vs_xmit.c) and ipmr have their own MTU
logic and are not changed here. A reproducer is available on request.

This issue was found and the fix written with AI assistance.

Fixes: d52e5a7e7ca4 ("ipv4: lock mtu in fnhe when received PMTU < net.ipv4.route.min_pmtu")
Signed-off-by: James Sawyer <james@jamessawyer.co.uk>
Reviewed-by: Ido Schimmel <idosch@nvidia.com>
Link: https://patch.msgid.link/20261203-ipv4-fwd-icmp-locked-pmtu-v1-1-e5f48573bbf0@jamessawyer.co.uk
Signed-off-by: Willem de Bruijn <willemb@google.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 include/net/ip.h | 12 ++++++++++--
 1 file changed, 10 insertions(+), 2 deletions(-)

diff --git a/include/net/ip.h b/include/net/ip.h
index 1fcbdb3bfbbb4..c9938cde025e1 100644
--- a/include/net/ip.h
+++ b/include/net/ip.h
@@ -478,13 +478,21 @@ static inline unsigned int ip_dst_mtu_maybe_forward(const struct dst_entry *dst,
 	const struct net_device *dev;
 	unsigned int mtu, res;
 	struct net *net;
+	bool locked;
+
+	/* While forwarding, trust only an administratively locked route
+	 * MTU. rt_mtu_locked is also set when an ICMP-learned PMTU is below
+	 * min_pmtu, and such ICMP messages can be forged off-path.
+	 */
+	locked = forwarding ? dst_metric_locked(dst, RTAX_MTU) :
+			      ip_mtu_locked(dst);
 
 	rcu_read_lock();
 
 	dev = dst_dev_rcu(dst);
 	net = dev_net_rcu(dev);
 	if (READ_ONCE(net->ipv4.sysctl_ip_fwd_use_pmtu) ||
-	    ip_mtu_locked(dst) ||
+	    locked ||
 	    !forwarding) {
 		mtu = rt->rt_pmtu;
 		if (mtu && time_before(jiffies, READ_ONCE(rt->dst.expires)))
@@ -498,7 +506,7 @@ static inline unsigned int ip_dst_mtu_maybe_forward(const struct dst_entry *dst,
 
 	mtu = READ_ONCE(dev->mtu);
 
-	if (unlikely(ip_mtu_locked(dst))) {
+	if (unlikely(locked)) {
 		if (rt->rt_uses_gateway && mtu > 576)
 			mtu = 576;
 	}
-- 
2.53.0



