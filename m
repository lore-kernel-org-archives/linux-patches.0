Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797440946;
	b=zxvUqtYWBpY1DqTM3Rs37jtj+q/0U8SwjTE1PCaGfmvIOgpgexf8ekgZwP48UYteXows
	 E+lbA9/NLI8+H8Zjy5E75Cf0zZfvHL4DGQVcxGZ+IZmH8tn0F1dKVL0ubkH/ieb8o1t26
	 KFcJeSgR/D6hozXCp1+LzHkHmMXiwnQXwXZbHWKwUcUvVpBxXa5vnPTnx7S4D0d7d3WI/
	 WmBPBmSR1iKB9o1VpdwGwglAWlJWf5KT/U7h4CcSqK6xSk8EQ23wZuuy9Vc3cRq3tKYbu
	 7sKvtv3SlU2/zmKOtq8w2EDM4Hm0HQnB2hBGCtyj7u6QrMf/YwDGk6xiwmaGl0am3cw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797440946;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=0gI1pZJ0XQhRTyVA7s9YTzsIj7PlUbSQoVkLz/GITIA=;
	b=VrCwcEI6ykCowR5hHHOT6pZWI4Vjjat33BhpTCVBbaVPe0NCGv5JCnIUAs29cM7U3pcn
	 1va4kb4+iOjdcZ4/UlJpZPsMjiH5pJJ23sPnSm7vIrVg2QSYmMNpVkO+9TNxtfpHY+sba
	 32t/wIh8DqYW7aPS7TXCt6+US39Xyq/2mFHOpc6y2yP5tftLPoTgNMxIddPx2mhehbp8J
	 A0CQRyve7xWE5oijWlQLPOC4zHUtQK8FLZ19pNQqp6nhBg4+xEUCFf3tWNAYuEw0UmNm0
	 GKM6gjnuXSY0fMo74wykUxZ9jWervJQKiMx9IBl9Yg8hn7o3ME/jRjMT0LMCDNZn9cw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Co5hNuG3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1898B606A31D;
	Wed, 16 Dec 2026 17:09:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Co5hNuG3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 657D81F00936;
	Wed, 16 Dec 2026 17:09:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797440946;
	bh=0gI1pZJ0XQhRTyVA7s9YTzsIj7PlUbSQoVkLz/GITIA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Co5hNuG3Ur7G7jdoJ0LcZQ58V9x1MRYhVA76nDJ49XOl4FR1vCd4gpaFDlGUi5YKU
	 1vJI9SQFPDZWSed1FhjAuj6m3MepT985eW96T3ZabRUGK9BX7neCnDQOrTCYksvMT6
	 MtWqKgiTsgs1BX81bIeJ3awbQiVXo5Zse7IoOIX4=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Amir Abudubai <amirabudubai@gmail.com>,
	Luiz Augusto von Dentz <luiz.von.dentz@intel.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 249/747] Bluetooth: L2CAP: Fix size check for receive buffer space
Date: Wed, 16 Dec 2026 15:45:19 +0100
Message-ID: <20261216145312.593188982@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145305.510565757@linuxfoundation.org>
References: <20261216145305.510565757@linuxfoundation.org>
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

6.12-stable review patch.  If anyone has any objections, please let me know.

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
index 70c16a0136ea8..52f5b2018bfc3 100644
--- a/net/bluetooth/l2cap_sock.c
+++ b/net/bluetooth/l2cap_sock.c
@@ -1218,11 +1218,11 @@ static void l2cap_publish_rx_avail(struct l2cap_chan *chan)
 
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



