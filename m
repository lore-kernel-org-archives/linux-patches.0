Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797433579;
	b=O7y/JF/PaFe0oPUeUkdsWcbQnhx4Q7F6HilrDnurHuur8JZavmfW3XE9m7kxeWIYbMCG
	 TVdGzR73cIACstt0u8egxp1tkOVBWSPkaZI5fGmXgL7VfyWP066His8rrmfEmqAkDTtwA
	 MFXcZAZH2SrzZ8sRA/MDJfZ+gdr63M1xWz0cFujWC2EK9SpV6OmbKQg12X3gnItaZsgF6
	 wMukdJdYFGSkVQLqHLTKpbBi9jwWyT1OK4QsjdXla6/aAyIOI4gpiVWHMCk6kMq0qyqDy
	 4nygUOv4ORLt5gso3AhWn74oGw1FZK/2b+tBd7Wcz0EKTADbojoASge9PO/97T4nHmw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797433579;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=x42/OjvG4IwiDMHUmNrvmzjMbsWZo9jE2FVwQCUwDJQ=;
	b=Yc6e14YyLoN2MlxVh/YAQmk/4PS1q2IodLnGZRyR/3fMr33A0GVrmgrMh6gZPx6+Hc41
	 DWrl7/N1BlWm+NpvwaUTeOmPwLP60k5cdsb4XTj3K/ILr5Sm41OtALZbX8ETmxzlWShqz
	 DaqBpU3ZdfviejljELLCezs5yq1cKeAAkh8Whpg73TntiU+r2o9j2fV/sEfI6QWNG+sTu
	 s2cpPRDkLlVek1JmvZfG4LLRJ6rCTFwMT7v5RbiBrnD9r7/RB4KwJQCBz3rKwU1vrfls4
	 dXjxd8Lyc8LqBLlWXp+kQHPHnL2zd18tnF46+CMRHa3CvLFeRy1X2KxhjSGhH5Khx+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ktVbhvWE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1AC1606A32D;
	Wed, 16 Dec 2026 15:06:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ktVbhvWE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 02F6B1F00936;
	Wed, 16 Dec 2026 15:06:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797433579;
	bh=x42/OjvG4IwiDMHUmNrvmzjMbsWZo9jE2FVwQCUwDJQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ktVbhvWE0EpMcRr81LTSonFvmvp4uTtJ8MPzbkHnUV+f4WwoISNuMM8vUKZY+g2BY
	 bvO1en6ugp/LOrG3IxscQMHxY+KYQOWkyMTzOfo4OzkiyghcjiPHFxIdhW1UB8+MpV
	 dTGjo8b9+SBglSgp3xB5h0hbTd8ddxCTphTOCMdU=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Amir Abudubai <amirabudubai@gmail.com>,
	Luiz Augusto von Dentz <luiz.von.dentz@intel.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 0256/1124] Bluetooth: L2CAP: Fix size check for receive buffer space
Date: Wed, 16 Dec 2026 15:39:57 +0100
Message-ID: <20261216145348.889575886@linuxfoundation.org>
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
index c7fe12445df42..cb35370310300 100644
--- a/net/bluetooth/l2cap_sock.c
+++ b/net/bluetooth/l2cap_sock.c
@@ -1229,11 +1229,11 @@ static void l2cap_publish_rx_avail(struct l2cap_chan *chan)
 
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



