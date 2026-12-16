Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797442785;
	b=HLQU2DdgIEZPlLNf/N0FI/2VbanIDbdcObxa27jobE+Y7uFnW6Q4+Cynr0BdYKM+JEqv
	 u2dbI+eGKlS6aXQdy3PL7ASxTGeu4MbnWE9H/GTWaTHveLZChA29DL2qFo85pYs7U4UYj
	 Bxkv8+CVC3ik4K7RAwqIehtSCrHcTEgHGX08UoCq9OoHpAVAmHS8RvlLryQKMy8gcq7Hv
	 n0Jplh9zsG+EDTriKC18hhPG03Vh08pL37LzXIo/43B8YzpYIrXbrE7rPFAsiu1bhnMGS
	 ja5mUDWwJANDVtlovlUusl0QhZOdbHkMjCMFJNWSEYq3W5OOfGz9hr0QmlmR+QrmvSQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797442785;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=xKRZRfPuk+0iiiUHJA/7+0HaGDC55ykWLLXBDE1I9hM=;
	b=iiEKZNIPfaRQcDXwwmFzR2DVqyey3E3VwwwDf2SYL7XxbVo4Uq7fnXHwGPAtvTK9/Ljp
	 uu9RLtUpI/XVYqv57XvRSP4ImAUS95RT0dSqgXcT60Au1oljm+x9pFAPRPjYhbI1Kwsjt
	 GLRgwUnysOa3VHmSlxThfyA6dVC27NZOcPb/BT+hcx3K9zvJzNtDCyBjDsed7Sre2cREb
	 Fh15RgI7MIONo4dvsDQrMvWKe/xeuC4QGkeu7FhAIs/4vSK4MIC1ASlkB4SZrsga0nvOW
	 aqGEECucDWG2tGX8L8kmEiDOoLBKtVUrGZu40a2xmBKCLePnvzEsSlZT79Aw0eIl9Ug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=m140o9w2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6512B606A320;
	Wed, 16 Dec 2026 17:39:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=m140o9w2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7FA441F00936;
	Wed, 16 Dec 2026 17:39:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797442785;
	bh=xKRZRfPuk+0iiiUHJA/7+0HaGDC55ykWLLXBDE1I9hM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=m140o9w2QgXCkjx/XsOiKjCImG3FDDjGZqU9Zl7K1ey5v9zt4C8VkaeLuxUA+kuCU
	 FGbzJAkXTK17E/FijMs3oqxVg5KxC9pdBwEu4ZJnx1fjah56SlPr0Z9Bq/s83S/aJI
	 e+5JZTwFe9RjQ5e4qtRK8yaN2dxfhnWMsrbLyS6k=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	James Sawyer <james@jamessawyer.co.uk>,
	Ido Schimmel <idosch@nvidia.com>,
	Willem de Bruijn <willemb@google.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 122/631] ipv4: do not trust ICMP-locked PMTU while forwarding
Date: Wed, 16 Dec 2026 15:44:58 +0100
Message-ID: <20261216145257.312778514@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145253.832805489@linuxfoundation.org>
References: <20261216145253.832805489@linuxfoundation.org>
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

6.6-stable review patch.  If anyone has any objections, please let me know.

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
index 33243bf5c46ff..3d0fffc3bd9a4 100644
--- a/include/net/ip.h
+++ b/include/net/ip.h
@@ -471,13 +471,21 @@ static inline unsigned int ip_dst_mtu_maybe_forward(const struct dst_entry *dst,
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
 		if (mtu && time_before(jiffies, rt->dst.expires))
@@ -491,7 +499,7 @@ static inline unsigned int ip_dst_mtu_maybe_forward(const struct dst_entry *dst,
 
 	mtu = READ_ONCE(dev->mtu);
 
-	if (unlikely(ip_mtu_locked(dst))) {
+	if (unlikely(locked)) {
 		if (rt->rt_uses_gateway && mtu > 576)
 			mtu = 576;
 	}
-- 
2.53.0



