Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796916589;
	b=VXuLWCB4AbKEDYCKRmO22aUoglbtYmgCLkKFam8L5HjCjKuWZhShsAlMThGNRWjfKBze
	 rk+oDNgo2GUJKG/0mLjNWFOqNL2A62gZOBwV0eY5YWLyGVyuJNBemed7AXvNj8+eSohAq
	 RMH7dFFvj5xTd/HI/6OKb4GwUbtKocPnwZYMEYGuBYGujurx6EDoIgNXxKkW0JT7fldM7
	 po5MFL+Tjx0vwUhJDLyIL81sQ8gQjtvfZulb69FJolWfAfrv3WuSnHI1tWYyyPyBu0ETL
	 9NaDcHaC7s/MuUWaCs7r37nCHZ0e6thTzUXhBKucRBxusLqHmffHIDRTuc/n4oImJpg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796916589;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Tkxdz1G40Tw2q48CL1IqHhCmj/Rju6aCihRwjYrPSMs=;
	b=3kjx65XfsNBP5l+y3ogNnvw8M3sOBue75YfvRQcbnQ3ABlbrJVNIy/mY3IpeCsf5c4mN
	 FXU9wzg1fxCygGP/r4zDeiDZejnO2XxWd/flnru6c3zScLD7g+5VIKX7Kd28Wxxfo6hbR
	 2szYX8q+5tKggexrJHlL4nfPMNbxv9N3L/6hOtzagGVsO/+kvriaHy1AX8qxANPAfNUgo
	 e5oV7EjDeZP0zaPIc+S3npAl2WUdZi12e0LvqmmxfuD+HspvucWdk8CJDN7BWXZZk6OTa
	 IuB7Wp5ocMPgX4b0B+VUP0DhcthmKTwIxZ06bhRwh4tY+NIY93BliaAtiSCMJ9DnYfQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ymLQM4Wr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04C80606A31A;
	Thu, 10 Dec 2026 15:29:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ymLQM4Wr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1742A1F00A18;
	Thu, 10 Dec 2026 15:29:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796916588;
	bh=Tkxdz1G40Tw2q48CL1IqHhCmj/Rju6aCihRwjYrPSMs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ymLQM4WrU3BwXRJ15965cyC/KOW6vl8t/f71C+oI7FvTTwyUttDVRdUcELO/OfrFo
	 qQ/4u7K/WUPrUs+R3SGWXu1LnaeBmzKRhPbQKFGJi05iRfM93szHWcX4P917WvxHMC
	 bQrMVYHN9qxtJdq5pERxkgqfLpbyp8qt4lRR244k=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Alice Mikityanska <alice@isovalent.com>,
	Paolo Abeni <pabeni@redhat.com>,
	Eric Dumazet <edumazet@google.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 428/502] gve: Remove jumbo_remove step from TX path
Date: Thu, 10 Dec 2026 14:39:36 +0100
Message-ID: <20261210134034.505418486@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134023.102649807@linuxfoundation.org>
References: <20261210134023.102649807@linuxfoundation.org>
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

From: Alice Mikityanska <alice@isovalent.com>

[ Upstream commit 275da93ce2b8fa2f82da1e8785d6f1930670ef88 ]

Now that the kernel doesn't insert HBH for BIG TCP IPv6 packets, remove
unnecessary steps from the gve TX path, that used to check and remove
HBH.

Signed-off-by: Alice Mikityanska <alice@isovalent.com>
Acked-by: Paolo Abeni <pabeni@redhat.com>
Reviewed-by: Eric Dumazet <edumazet@google.com>
Link: https://patch.msgid.link/20260205133925.526371-10-alice.kernel@fastmail.im
Signed-off-by: Jakub Kicinski <kuba@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/net/ethernet/google/gve/gve_tx_dqo.c | 7 -------
 1 file changed, 7 deletions(-)

diff --git a/drivers/net/ethernet/google/gve/gve_tx_dqo.c b/drivers/net/ethernet/google/gve/gve_tx_dqo.c
index e3c46f791abdc..4f77781ee8157 100644
--- a/drivers/net/ethernet/google/gve/gve_tx_dqo.c
+++ b/drivers/net/ethernet/google/gve/gve_tx_dqo.c
@@ -877,10 +877,6 @@ static int gve_try_tx_skb(struct gve_priv *priv, struct gve_tx_ring *tx,
 	int total_num_descs;
 
 	if (tx->dqo.qpl) {
-		if (skb_is_gso(skb))
-			if (unlikely(ipv6_hopopt_jumbo_remove(skb)))
-				goto drop;
-
 		/* We do not need to verify the number of buffers used per
 		 * packet or per segment in case of TSO as with 2K size buffers
 		 * none of the TX packet rules would be violated.
@@ -901,9 +897,6 @@ static int gve_try_tx_skb(struct gve_priv *priv, struct gve_tx_ring *tx,
 				goto drop;
 			}
 
-			if (unlikely(ipv6_hopopt_jumbo_remove(skb)))
-				goto drop;
-
 			num_buffer_descs = gve_num_buffer_descs_needed(skb);
 		} else {
 			num_buffer_descs = gve_num_buffer_descs_needed(skb);
-- 
2.53.0



