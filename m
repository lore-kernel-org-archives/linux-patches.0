Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797442893;
	b=PKRwCIld4cVWtrV2+QMjMmOrB8U4BdBsQkLpD1F7pwcPDvcbsoDUqBCBIaS+e4az/r7Q
	 isNNYAcYo8UKrBhouKS5oDJkxasKyFZN1SEJEiJUhEk/nMilAFEiWwEtQ0HVvhZlqWjV5
	 4Vsz0QfPl6XxYkL8+gwB15HUGbjE31+eqaHXt9VcBTog2t46ytKm8LtOFUMV5KF1wsxEi
	 eQhQE/BTZyTalvGp6TyWo4+9OHL1Zm1/bpxFXq5KWbF+TWBDsHa0mqi/bEQmG5HaoB6tw
	 EqycgJxiPQG9/lNk5jbo+8SQet5/ifHw1i4/VVARbXHCtLzG3ea3pZpkBRYvel2mq2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797442893;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=xXmrP0eQaG1R1bwHx96sA5ZWoNpxgcDurM5jtpM+Q8A=;
	b=oCz4R+RfV+WfSHiXJSfuTunWiwXJ311y30hoOX3mQbYb6VQWgfX95IKWtMIqvVyf5E+P
	 8WIRE7aVuelJFh9UWPckc8g8dGMl8hENwLkoUcMYT2jHSw7oz+AU3ppTW1DhS6D9EceaA
	 LfFKfZd0cO6o9yCpVwbaEYgzm/JpWyX9fvN5qm/MwdYKJz4AQEBS2pQ8XpSH8DnRd2YAx
	 rmcgIy73v/Haf6DmcHDoGTSxVH/8uKcDnPviHNHsGxanb0/CWoRvLBIV5Do4GDzqC9HAJ
	 oZU3oXNP7e5oVbeODzR1YEcaAbVE/y5ZJATHX1jaAFFFH6Vz94lRc9HVvMBDbSgnkpQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=zeEAiENz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16DA0606A327;
	Wed, 16 Dec 2026 17:41:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=zeEAiENz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2E20E1F00936;
	Wed, 16 Dec 2026 17:41:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797442892;
	bh=xXmrP0eQaG1R1bwHx96sA5ZWoNpxgcDurM5jtpM+Q8A=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=zeEAiENzgf3jwFNtXk7P6BFqBsCCrkXBdLjaBAtOm7G0Y2/pYGQHxt1AjQcfWSUdN
	 pO4HOB5sJPDpCP1fdS7BQSVrgmWKwu7BP+Po1PXXtmkV6qFg9VzqxAmkV1XcUJUvM4
	 5JkGXEDKV1Mt0ulfmm5n0B+V+i6Fd0puLhqlnQgg=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Amir Abudubai <amirabudubai@gmail.com>,
	Luiz Augusto von Dentz <luiz.von.dentz@intel.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 196/631] Bluetooth: L2CAP: Fix size check for receive buffer space
Date: Wed, 16 Dec 2026 15:46:12 +0100
Message-ID: <20261216145259.355752682@linuxfoundation.org>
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

From: Amir Abudubai <amirabudubai@gmail.com>

[ Upstream commit 3b069de8a5d688c7e8381b99d6cdb7467fcae0de ]

Check that available receive space covers a full MTU-sized SDU and its
overhead, rather than just the overhead. Otherwise, credits can be
exhausted before an SDU is completed. This could result in a deadlock under
some configurations and SDU combinations.

This follows the SDU-sized credit policy from commit 96cd8eaa131f
("Bluetooth: L2CAP: Derive rx credits from MTU and MPS"). Clarify the
comment by replacing "packet" with "SDU".

Fixes: ce60b9231b66 ("Bluetooth: compute LE flow credits based on recvbuf space")
Signed-off-by: Amir Abudubai <amirabudubai@gmail.com>
Signed-off-by: Luiz Augusto von Dentz <luiz.von.dentz@intel.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/bluetooth/l2cap_sock.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/net/bluetooth/l2cap_sock.c b/net/bluetooth/l2cap_sock.c
index 8a3c949d981c8..6ccd9bfd9cc1d 100644
--- a/net/bluetooth/l2cap_sock.c
+++ b/net/bluetooth/l2cap_sock.c
@@ -1202,11 +1202,11 @@ static void l2cap_publish_rx_avail(struct l2cap_chan *chan)
 
 	/* Correct available memory by estimated sk_buff overhead.
 	 * This is significant due to small transfer sizes. However, accept
-	 * at least one full packet if receive space is non-zero.
+	 * at least one full SDU if receive space is non-zero.
 	 */
 	expected_skbs = DIV_ROUND_UP(avail, chan->mps);
 	skb_overhead = expected_skbs * sizeof(struct sk_buff);
-	if (skb_overhead < avail)
+	if (avail - skb_overhead >= chan->imtu + L2CAP_SDULEN_SIZE)
 		l2cap_chan_rx_avail(chan, avail - skb_overhead);
 	else
 		l2cap_chan_rx_avail(chan, -1);
-- 
2.53.0



