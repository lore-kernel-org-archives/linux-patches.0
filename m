Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797438164;
	b=Hh4XlRquwUC/fM4U/D9fyWRjMYE8g0HZAQ/vXRQSqGmHUiQwEpZ0i4N2P7Isb5YWHQtb
	 m3Venz7CtYg4bTEKqbSg2KPZi+E6XAtN1NYgEjeCCdD1Fdd/IkzczJVdI80l7BJ77iCIn
	 gmd6Em8O7ebuWBUF16PiU08dWVGuMOK5Uzs/fxNKoU4GiYPKVvZkgRXMvrAE9hvXe89EQ
	 ObTNQOagEqPHcnRMgkBGF/jcYOvmb8BZcPm9L2AKLGdCyD/nG3iQhfgiI13TeLEd3v+0Y
	 SsYNRQ7Xozkw6oAmsObuotLXoInRFf2i9FFJM+dtposZkgy9m6tT4mGAMkIBa3ZoeqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797438164;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=b3fyW8Zx5E8lsy96Att3lSAD7kpxwJFDCkf7WbXWVr4=;
	b=tmFkMR3qO7yeAH/ECrMq5HZcDJlfWWBOFYB4iCkVTMlB/luvg2COIf1kjGNuP1WoP25s
	 J0bwWaRT07X3LOcOwCt1mie/7rGxQPrcwDV2VQu6tfeG6NQnQewzO4/bDD9k/aoL/EeKH
	 PH3JK0mFIQcZIp2GRx4NIZtIUux2KkJuqc+Xw+fN7f/ShZTNPBqk0RMtezGU07B5RhWoK
	 4wxzbO5A0TEYu/2OYfPHq8XJSmcbd2L8ejcEIJ8alRKlU8O9l0KcGDJe0MrkAPVa8McFj
	 KSint7le4UplJQ3y8xfImqvoEpWxc5yheSczz5DKngnL3NXZ5foQZk/edwMgRRgg6Ww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=aFW8nOoH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74168606A31D;
	Wed, 16 Dec 2026 16:22:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=aFW8nOoH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C4C4B1F00936;
	Wed, 16 Dec 2026 16:22:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797438164;
	bh=b3fyW8Zx5E8lsy96Att3lSAD7kpxwJFDCkf7WbXWVr4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=aFW8nOoH/oaA9G1Hob4umAOqtUhqXgWxzE6Kgm2v8UHxnhw8BNeEJdaOIlCo8XRap
	 PdDTX67shsM0cUl9Wfv93SCWWxI0FkvTHn0XR3YfKdNT2COZWde2+t0P9ZDEtRwlCd
	 7GwoY7hBk02Ac2oOtC8Gn0WAppSC/7Ogwuk0TZWo=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Amir Abudubai <amirabudubai@gmail.com>,
	Luiz Augusto von Dentz <luiz.von.dentz@intel.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 245/986] Bluetooth: L2CAP: Fix size check for receive buffer space
Date: Wed, 16 Dec 2026 15:41:44 +0100
Message-ID: <20261216145335.288692370@linuxfoundation.org>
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
index 39580db38fec4..648bba4e86c7f 100644
--- a/net/bluetooth/l2cap_sock.c
+++ b/net/bluetooth/l2cap_sock.c
@@ -1214,11 +1214,11 @@ static void l2cap_publish_rx_avail(struct l2cap_chan *chan)
 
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



