Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797444650;
	b=3zZIo/+CzMRzbCIu/5o8JDColmKksOzklMIzsA31P1MvT96tm5pOHWRxYxj/oTth8ipZ
	 bsajVPWsWjVx0rFb7P1d4sCeKkbgfY6jO9dLG3bEGuQLUiKK8d43VYgUwdjjpixDs/378
	 Sw84wfIT/S22LpMN6e3jAGnoE2vaZbR63aeLXq45cUDRPqZO8yOiVuYVAG4BFRhgOCoy8
	 bdpBsRYgnurDd1YuiIvOvwwZxPo6GzyDtX0w+asTUblcSk3KfZPKBmCQccBImUh7ECZ6z
	 LQyJXiZSyf3Z1Z55jqaZ96MyXExSNg5X9m47aLCTyh3sz/JDPRzdvqcVMpawc2e4KGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797444650;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=sTv+5a4z3crWzeLXMZ41RJAc+mxEWw0AeFzPaCtUNNc=;
	b=BCaeSui8Ck5CJqooHwQJcCdwkO3+ma9Ic8IyU6340TK2ou4i8SzGqxM4lNUtHYw4LmJG
	 XnqfubzCrsFGQTjYkzsl6ATgjdhdSZKVCCjWDYt34fmPGKF6C5uew6U8J4ct1elteisoz
	 zNCuSYGGrwmiz+pocJTwcHAdUj23IKoS4n5RhWdEVhvt/+QsD6nCsvLkEgMSByLR2btKs
	 v5OdETBfZNN3YiED91kBNTCBvcOcH96Y50Z1PlkB/MllbR5gw76XVwTf0ZIWCeWr8f4ZO
	 vtlPn5W/Pn0SgPMqJValVhnX4bNWD28cgkR39TjiZarMUkCUOKfW2inxCfCz2YiYarA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="y/NeJYlH";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26D0D606A680;
	Wed, 16 Dec 2026 18:10:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=y/NeJYlH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 72F401F00936;
	Wed, 16 Dec 2026 18:10:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797444650;
	bh=sTv+5a4z3crWzeLXMZ41RJAc+mxEWw0AeFzPaCtUNNc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=y/NeJYlHq+8gSvrnrSZW4PesdZLJrU4gWTr6Q5y6tVTAbMS8j6/K+716D2H8Sxmsq
	 QlVrSNvWYEh8eocM68DYQ8LZn4pFl1tagKn7JAgw0ybBN26nqM/kS6quyI2MmMTXTz
	 NUOqeFhsKfPe/GmNvJ+OHPfy/zjoKCc4zXxW29uc=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Amir Abudubai <amirabudubai@gmail.com>,
	Luiz Augusto von Dentz <luiz.von.dentz@intel.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 183/540] Bluetooth: L2CAP: Fix size check for receive buffer space
Date: Wed, 16 Dec 2026 15:47:20 +0100
Message-ID: <20261216145251.205123774@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145245.998752809@linuxfoundation.org>
References: <20261216145245.998752809@linuxfoundation.org>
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

6.1-stable review patch.  If anyone has any objections, please let me know.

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



