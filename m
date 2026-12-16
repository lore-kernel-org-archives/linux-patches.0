Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797439446;
	b=u3TwBkbfxkX2FRCfjNlDR95CZcAld1Zcwo+Gfu481TVfCF0V5pOJx7HexD2TTznveNIs
	 2ZqNDSt/4yofKHcqHdnVpfEAOikE4W/3kKpKCBNsbeT+i2fJfdaOWTmcKsGrrkLP6xpJI
	 yJHerQa6oNeelVgoe5hgF8zFfH+Sj/FBglqm1aDvkOwALZBlvaBo1JSOwG7sJEEDHCIzH
	 QjjwqPs0/VqP1VbE5km1Ycgzhri/dXNDSyVjo74jtr94z8IOLAaCXoXd4oWr8rQqzfjiE
	 FByVBL1vdg0h+ZUXvl87pzWa+JeIJpsaKVuaUQoQ+YIVl4JkRXZm/sNeCF1ljSBSE+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797439446;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=NUEk9CqGrVyz1UEmYyhhn+YDoY92jfbWpjVLir+dILE=;
	b=dlO++SMx9n4ZjhKCpWQhWRQQYkQ78KCx1raYDPqBaQ6MPU7G7PrfvAIMkGgKG5Nn/Lcf
	 SKaz12u0hHM1S0/2uhdbsQMW7o9dZerkB2OUJT6jgR3irVKSGt6U0KvZO7+nQH9BJIHn1
	 eAO7M2JII/Vxza6tVc1PR/WCvnyUNSXYo5ul946LlquJH45RkTAl/dqTMpNcWSLVNRd/g
	 LZ0rXRs4vSamziLIsGUseNoDh5mhEa/07Bfdxvj03wCDIKMVdS2bxgf8yIJXmDo6ISO2S
	 E1o9H2fff+7kEab6olgPfibmlJb+bzI22ILBm9IhtlNAnNQWKFRRK2XhMDVLmAg82rA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="gI/bgeKh";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28ED3606A31D;
	Wed, 16 Dec 2026 16:44:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=gI/bgeKh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 77B451F01565;
	Wed, 16 Dec 2026 16:44:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797439446;
	bh=NUEk9CqGrVyz1UEmYyhhn+YDoY92jfbWpjVLir+dILE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=gI/bgeKhR7i9yLD6yLQOvA9P/Ada1Ya0vbgy6uVjtrNwLM43lSQbs75hkWbIeoVgt
	 6W4KCkPj09urHnZ24oQMsJsoM1rZaln18YtpbZMwXN2vsUEHy9XtjZo2F1oJ3dZpx6
	 HffDW7ZooHW7nlLgjT0bqfhPW64pKsZRx5WlEf2k=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Todd Freed <toddfreed@meta.com>,
	Willem de Bruijn <willemb@google.com>
Subject: [PATCH 6.18 700/986] net: dont fragment decrypted skbs
Date: Wed, 16 Dec 2026 15:49:19 +0100
Message-ID: <20261216145345.687919956@linuxfoundation.org>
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

From: Todd Freed <toddfreed@meta.com>

commit 7a4b2f431908edcaad6a2f21afd1c8d4b1dc70d1 upstream.

On transmit, skb->decrypted means the device must encrypt the skb.
If it can't do that, then the packet should be dropped, not transmitted
in the clear.

ip_do_fragment() and ip6_fragment() on a decrypted skb produce
fragments which have skb->decrypted unset, and can be sent out
unencrypted.

Tx of individually encrypted fragments would not work anyway, because
encrypting needs the L4 header, which non-initial fragments do not have.

kTLS could encrypt in software before fragmenting. That would not work
for PSP offload, which does not have a software fallback path.

TCP sizes segments to the MTU, so PSP and kTLS socket packets normally
won't reach this path. An IPv4 TCP socket can be made to send fragments
by setting a route MTU above the device MTU and disabling PMTUD on the
socket (IP_PMTUDISC_OMIT). The selftest later in the series does this.

Emitting fragments from an IPv6 TCP socket requires more steps, but is
also possible. The test setup here uses IPVS, which sets ignore_df on
forwarded packets. In ip6_fragment(), check skb->decrypted after the
ignore_df and frag_max_size too-big checks, so that a local socket still
gets PKT_TOOBIG for path MTU discovery.

Tested with TLS Tx offload on mlx5 (ConnectX-7), over IPv4. Without
this patch some fragments after the first go out in cleartext; with it
they're dropped (IpFragFails) and the connection stalls.

Tested over IPv6, with TLS Tx offload and PSP on mlx5 (ConnectX-7),
through an IPVS DR service with a local client. Without this patch,
fragments after the first go out in cleartext, and the peer reassembles
them; with it they're dropped (Ip6FragFails).

Fixes: e8f69799810c ("net/tls: Add generic NIC offload infrastructure")
Fixes: 659a2899a57d ("tcp: add datapath logic for PSP with inline key exchange")
Cc: stable@vger.kernel.org
Signed-off-by: Todd Freed <toddfreed@meta.com>
Link: https://patch.msgid.link/20261124010601.3995693-4-toddfreed@meta.com
Signed-off-by: Willem de Bruijn <willemb@google.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 net/ipv4/ip_output.c  |    8 ++++++++
 net/ipv6/ip6_output.c |    9 +++++++++
 2 files changed, 17 insertions(+)

--- a/net/ipv4/ip_output.c
+++ b/net/ipv4/ip_output.c
@@ -771,6 +771,14 @@ int ip_do_fragment(struct net *net, stru
 	struct ip_frag_state state;
 	int err = 0;
 
+	/* PSP and TLS offload need the packet's L4 header, which non-initial
+	 * fragments do not have.
+	 */
+	if (unlikely(skb_is_decrypted(skb))) {
+		err = -EMSGSIZE;
+		goto fail;
+	}
+
 	/* for offloaded checksums cleanup checksum before fragmentation */
 	if (skb->ip_summed == CHECKSUM_PARTIAL) {
 		err = ip_check_csum_start(skb);
--- a/net/ipv6/ip6_output.c
+++ b/net/ipv6/ip6_output.c
@@ -906,6 +906,15 @@ int ip6_fragment(struct net *net, struct
 			mtu = IPV6_MIN_MTU;
 	}
 
+	/* PSP and TLS offload need the packet's L4 header, which non-initial
+	 * fragments do not have. Checked after the too-big checks above,
+	 * so that PMTUD for a local socket works.
+	 */
+	if (unlikely(skb_is_decrypted(skb))) {
+		err = -EMSGSIZE;
+		goto fail;
+	}
+
 	if (np) {
 		u32 frag_size = READ_ONCE(np->frag_size);
 


