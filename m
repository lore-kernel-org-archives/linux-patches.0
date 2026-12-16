Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797435809;
	b=CDciaWeYsmSJFnq4T0sn+s7kg8w0J9gi3ucdQSInjqn2TVzWKw0fYW66zeIugTeABFPZ
	 5fHoJciFFhs4BCX1wFVh7sct0AtIVOndqBwlNdnCeAMlwIn04Vmq+NkjtfyLSHSG6DYcw
	 wxj+tInAWgl3SgTcwa3RC1x3kHQ7UirZqbMOBF0tdawR1vg6DYn+qp/Xm2QODvVuP0pXZ
	 VD3Y5SxFEjaYnaVI3DzokBjDKY47HFm21rq2I9C19PqKvLFlpodFoBguZ6k6SK1GEmOmD
	 S5N6+CdOLH8FJ4JwxWTtUhu9MJgie0POC/eXmrdyOutRfz/VAek9ZhcPmV1H24YaT+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797435809;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=8ar2bv1PHKQrWtNv8JU38FQIyKv6ZeVeETy9BTqcFw4=;
	b=VNplthELd+akcqFpwRw6MjEb5by74+Y10k9WC1Z0mW/43ujiJGnARknoIOgtJoyI5Iwr
	 XaW5ydWHyymJcmK0I5lPdW6FqH8dMRKrNR2vrQ8Fs74op7f/RO3MghvRXlleUmsoRwAU2
	 tXDOVUfL4xq4qyzYqbTOeFPh1tKoWa+OofqBXPiKepDI72Yf9CH7S1utclepYpfMCM1NV
	 fMvjrE6Coo3QZk3+ynSSWzuRWSeRIUVtIV5kINDHijhh0EvfuFfoE6YYEb3U+v4SzhD3M
	 DNBmwmUsqHajwbpFu7jrF/hDhRhQXSBbu7/HNjMeFWXZft0DBpnxla3E2/Koxicw3Ow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=PMU+fPE3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D16F606A31D;
	Wed, 16 Dec 2026 15:43:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=PMU+fPE3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B88EA1F00936;
	Wed, 16 Dec 2026 15:43:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797435809;
	bh=8ar2bv1PHKQrWtNv8JU38FQIyKv6ZeVeETy9BTqcFw4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=PMU+fPE3OK8+eB/ZESC9Xckk1bSY1cpkvk582QYfXBjqmW89RUgX77fgxsWsP0h9Z
	 dctQPx4wTVUY9TC/ZMIz6aBJWhjSdvjTnWRega+sdPPvyqnDrlyh0c7O2Dk4s3w/dU
	 iVQhFh8LCqfjCwk8gXvnOFrjkjv643Ahh39Zj48I=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Todd Freed <toddfreed@meta.com>,
	Willem de Bruijn <willemb@google.com>
Subject: [PATCH 7.3 0832/1124] net: dont fragment decrypted skbs
Date: Wed, 16 Dec 2026 15:49:33 +0100
Message-ID: <20261216145403.673623102@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145342.712504757@linuxfoundation.org>
References: <20261216145342.712504757@linuxfoundation.org>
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

7.3-stable review patch.  If anyone has any objections, please let me know.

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
@@ -770,6 +770,14 @@ int ip_do_fragment(struct net *net, stru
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
@@ -932,6 +932,15 @@ int ip6_fragment(struct net *net, struct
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
 


