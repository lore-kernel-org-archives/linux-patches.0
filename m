Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797869468;
	b=SRmXy6/1SOJ8qw40yn04i5PIErv8X47uXCG0YkF6D6Bl68wy9rXaBRUMdVwP3ccDloUi
	 KSmrANbF1wHkxmp0x3dc3nd3BIWqxXIHMmjpmZhqvjyHjDMFsYwuxh8kqn3/K4q5JoEZ3
	 zDX+eSP1vBrIP8GcuPkxTu1ZvZj6q/1OUcQXs6WwMm/knDVUtG92jhO6mTQlA/6QRZDGh
	 XUSkLp0sWoIn4EwjPfhXrMaA39IroqzV+NdGriRSHsG3CdHSfz8VitKrhSZ41LXEscTq+
	 8TfHkyzXW9Gvm0/xHy04qzwZGg3qmiVqe9Z5qVcmIMKR0dHrjHPiuSkvuABPCmhHjyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797869468;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=CaNgEc0TYRHjxeCFt9zrW3THvBN5JsUBnfD0k4iuQNc=;
	b=DqyGHbEh7ycf/u3wYP8qk6Zs/0uVLNYoVwGs4RnFOqQz+qeAt9mGCT+VZKgVOzWJf8DA
	 nDUjFhcRN2zkJoH7zcQSGcyrxJpcbWV55zsgD+k9b0rDr/sQSlaZwPUrTCe2WaIed2+Yh
	 S3L1GQP2jzFsKWiJ3NCXqzCR6eVrFq6rNS7VXqJ6umLNf5o3+gEUvvGyRR+2yNFPxEIKu
	 cZZ2mHflqttzZBnOFsv0KKz4kR61gAHgR8j2myvFlXyNhFR9HZktKTtTQ6kiefz/UETsn
	 BzLZBDuQPTN0791ZHoJjvZ1Twbw2OOMMKkuqpTRtX7iD9aSD+60A1TvdoPnYk95vSFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=QGchtP3D;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43BCD606A31A;
	Mon, 21 Dec 2026 16:11:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=QGchtP3D
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A50ED1F000D9;
	Mon, 21 Dec 2026 16:11:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797869468;
	bh=CaNgEc0TYRHjxeCFt9zrW3THvBN5JsUBnfD0k4iuQNc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=QGchtP3DmmzaZXFUBH55Rb/yY28+BVR8llyG2nGoMBqbbJ57BLz5poES0RXLBQl7f
	 fqWKyXg9WNPIIL4/iWU1RmY5jPCJcA4PA1oM4QlrRaXPRYL5ZML0OZoK1dKmKNP70f
	 ylNBd3anZUMAr9E+TWPcgvUNoBs9tjyv9h+ANE50=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Juan Agustin Niccolini <juanagusnicco@gmail.com>,
	Paolo Abeni <pabeni@redhat.com>
Subject: [PATCH 6.18 048/336] macsec: drop the conntrack entry of delivered clones to fix a double free
Date: Mon, 21 Dec 2026 16:49:49 +0100
Message-ID: <20261221155104.443695571@linuxfoundation.org>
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
@@ -1085,6 +1085,7 @@ static enum rx_handler_result handle_not
 				if (!nskb)
 					break;
 
+				nf_reset_ct(nskb);
 				nskb->dev = ndev;
 				eth_skb_pkt_type(nskb, ndev);
 
@@ -1116,6 +1117,7 @@ static enum rx_handler_result handle_not
 		if (!nskb)
 			break;
 
+		nf_reset_ct(nskb);
 		nskb->dev = ndev;
 
 		if (__netif_rx(nskb) == NET_RX_SUCCESS) {
@@ -1359,6 +1361,7 @@ nosci:
 		if (!nskb)
 			break;
 
+		nf_reset_ct(nskb);
 		macsec_reset_skb(nskb, macsec->secy.netdev);
 
 		ret = __netif_rx(nskb);


