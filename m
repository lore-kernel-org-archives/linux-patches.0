Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797868609;
	b=cvERpJ46FXXiD1gecK/hy8etQ39y8ApENFMyy3RDb11Kd9fyet5b2H0fcPFqTxBihPuA
	 39peB5eH1daPwQ2/IZPfI/l6MhMQYahjIGw/hgsOb6y9ZGiKqx8vqWrAh+z5pdf4qntRh
	 shimUoH755/aK+926WcJm8biLXDDl4iGuP+7IwIAIMctS3GuHnCOs2raDq0aUls6lW82f
	 PNdc+zFCvYY/3Q8vBKKPN25w6gBsHTyXsM1lqv+A+3N1AazHzEF08NBqWg38/+ZDaJarb
	 3nBQytmwYYlyqxsD232thZnmP3EMz8kmSRY/85+SUPgg4mrMBqHLan3AhuEa76aL3+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797868609;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=G5awhPVK8C1OoNBPV1/NfAiyNM9MOFrUMtz64F2n7i4=;
	b=ypI6Y2HOGyuDvbXqs2WLijQoa4rVEa5GdSnqDUwvKLbb8+eADtf6etd1NDqYvOXDnlvd
	 VlUhwUXejtXOhhRSfM7uIp8IZxi1MCuIkkkP1m4KLsYVnPQaRRyV4QXTAAG5qL7Ktj2B+
	 P2L+ZUJ4UxcLOKhu5l8joiCbdNuv6r0870c/Hnrjazt2IPaFCRi9amVx6LzTfgtHAbGM7
	 35sBFKxuJPenmk6msyprZ3pGTW21uuEEJ6FAK98IXVEvPjpU0IxgNyfLQdYbykH9w2AI5
	 W9PickqJ3kSAevHmHbvRZcuN/2EmaIa0Oz11HP291IkzZNkghlC63F7XXXwHrW5EUgw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=pKGgG0NH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 172E4606A31A;
	Mon, 21 Dec 2026 15:56:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=pKGgG0NH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 79A701F000D9;
	Mon, 21 Dec 2026 15:56:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797868608;
	bh=G5awhPVK8C1OoNBPV1/NfAiyNM9MOFrUMtz64F2n7i4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=pKGgG0NHp20L59Tpb38BfSnTaitFMtBRpmtOhHXeZuI9iD5FvoccIpmjQtOBS05of
	 y/NhEDIROrWaosty6NK8LmB5ROOsOZL9PD/hDIC+3vBJNqZcht9NSgjqb+qXy9HxlL
	 N1lf9g+aBS0Cmsv3XMc+iRkIQiucykfTUndyutvI=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Juan Agustin Niccolini <juanagusnicco@gmail.com>,
	Paolo Abeni <pabeni@redhat.com>
Subject: [PATCH 7.3 064/359] macsec: drop the conntrack entry of delivered clones to fix a double free
Date: Mon, 21 Dec 2026 16:49:24 +0100
Message-ID: <20261221155107.497781624@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221155105.993400613@linuxfoundation.org>
References: <20261221155105.993400613@linuxfoundation.org>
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

From: Juan Agustin Niccolini <juanagusnicco@gmail.com>

commit 81da8512a8c6206fcf4b7e19a1ed22c38b0c25c6 upstream.

When validation is not strict, macsec delivers a clone of a frame that
has no SecTAG, or a SecTAG with an unknown SCI, to each macsec device on
the lower device, while the original goes on up the lower device. With
offload, multicast frames are cloned to the macsec device the same way.
The clone keeps the original's conntrack entry. That entry is still
unconfirmed if tc act_ct attached it at the lower device's ingress, or
if the lower device is a bridge and conntrack ran on the bridge for a
frame to the host. netfilter treats an unconfirmed entry as owned by a
single skb: nf_ct_ext_add() moves its extension area with krealloc()
without any locking. When RPS processes the clone on another CPU, the
original and the clone can do this at the same time, and the old area
is freed twice:

  BUG: KASAN: double-free in krealloc_node_align_noprof+0x1c6/0x340
  Free of addr ff11000010e24e00 by task macsec_untagged/218

An unprivileged user can trigger this from a user and network
namespace, with a macsec device set to "validate disabled": RPS can be
enabled there for new devices through net.core.rps_default_mask, and an
nftables "ct expectation" adds an extension on both paths.

Fix this by dropping the conntrack entry of each clone.

Fixes: c09440f7dcb3 ("macsec: introduce IEEE 802.1AE driver")
Fixes: f428011b90ec ("net: macsec: support multicast/broadcast when offloading")
Cc: stable@vger.kernel.org
Signed-off-by: Juan Agustin Niccolini <juanagusnicco@gmail.com>
Link: https://patch.msgid.link/20261204152345.9806-3-juanagusnicco@gmail.com
Signed-off-by: Paolo Abeni <pabeni@redhat.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/net/macsec.c |    3 +++
 1 file changed, 3 insertions(+)

--- a/drivers/net/macsec.c
+++ b/drivers/net/macsec.c
@@ -1089,6 +1089,7 @@ static enum rx_handler_result handle_not
 				if (!nskb)
 					break;
 
+				nf_reset_ct(nskb);
 				nskb->dev = ndev;
 				eth_skb_pkt_type(nskb, ndev);
 
@@ -1120,6 +1121,7 @@ static enum rx_handler_result handle_not
 		if (!nskb)
 			break;
 
+		nf_reset_ct(nskb);
 		nskb->dev = ndev;
 
 		if (__netif_rx(nskb) == NET_RX_SUCCESS) {
@@ -1363,6 +1365,7 @@ nosci:
 		if (!nskb)
 			break;
 
+		nf_reset_ct(nskb);
 		macsec_reset_skb(nskb, macsec->secy.netdev);
 
 		ret = __netif_rx(nskb);


