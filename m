Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797442870;
	b=aOBj/dP0l+fWV1UDhotKGr/fGHLM3F3zYSno8UES8bhjtfvW23uXIOsjNApzZzAFmc6Z
	 lFUV4OjndTZug54qfIb1tAtNhohh4/5o60QB1bHeifkQmNRti5jrFQCL4GdShVH96UaqA
	 yruj8sDneJkDIQIgnudF6n/S4tkgSLcMcxYpIfGVOWvTULaR8TwkTitRUmgmE1SWC2rOc
	 9ZQuiBPjF3FgVfg3V7T5gcGIbvVSbIHapqFb0lgTHVMnhCuMRYlZLUkFk5FjQ1ctBnOJ4
	 pxwSEWpmtScwfaI0X9BxIlPNK/KKruyt2jMBS5a9VgZ3i+wwQQXhEnfDcg0hsDkDlCg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797442870;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ctG4mj/1Mmw8MoVtQDC5OFvidEGS8bvzAchlEJBZBpA=;
	b=z1FNw85ejGTCIjOWqEkqt/coEtBGlJzUc9QxP8aK/t2bUEUgKMcBzkIV6blgqZIUUAol
	 VZn6uqR8iUqWjwmzjduAi1/DUSsDjJaxMEjQ5jmEJPMqEtjaKG9eiQiJAFnCKeJSNDTKC
	 cN8QhEn2eISraP7Kf+8SuOL3xZxzRlbf90hdWII3JG8NLu3xb0uaI/Otjm50zgPMwRs7O
	 j6mBt03gcQONY5rBHwWHTtbCN9FLnWurfrFj/quKDfZmlqDKowOjGLrhZbslqDKvKRXyM
	 6QibnXqBHRSPuA78+DppPJkLavmOcMwM3foLdnt5BAmkg61NXko23jdTIfuuOFlBZhw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=hN1UmLTX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC4BB606A320;
	Wed, 16 Dec 2026 17:41:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=hN1UmLTX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2C87F1F01562;
	Wed, 16 Dec 2026 17:41:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797442870;
	bh=ctG4mj/1Mmw8MoVtQDC5OFvidEGS8bvzAchlEJBZBpA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=hN1UmLTXi6Nz69RtK0aYGexyzYsboOTTLCMLUVUe12U3/WMYOGz/XYYx6lWTiwTws
	 JehKeRdrDDxr/MzUye6Z46h2ZmLV9e7gScBzjuJLk+brUS+cte86oxFrX2wli2C0mQ
	 BFn97LP1kh/dmqLMN0F/mikvVhfXwWC7BwM7+9uI=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Joas Antonio dos Santos <joasantonio108@gmail.com>,
	Luiz Augusto von Dentz <luiz.von.dentz@intel.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 189/631] Bluetooth: L2CAP: validate MPS and MTU in ECRED connection response
Date: Wed, 16 Dec 2026 15:46:05 +0100
Message-ID: <20261216145259.170753791@linuxfoundation.org>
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

From: Joas Antonio dos Santos <joasantonio108@gmail.com>

[ Upstream commit 1645edfa8c29e43239cca615cefcb19959d3aa36 ]

l2cap_ecred_conn_rsp() stores the MTU and MPS from the peer without
checking them against the minimums required for enhanced credit based
channels.  The other LE and ECRED handlers (l2cap_le_connect_req(),
l2cap_le_connect_rsp(), l2cap_ecred_conn_req(), l2cap_ecred_reconf_req())
all reject values below the minimum.

With an MPS below L2CAP_SDULEN_SIZE, the pdu_len computation in
l2cap_segment_le_sdu() wraps:

	pdu_len = chan->remote_mps - L2CAP_SDULEN_SIZE;

pdu_len is then clamped to the SDU length, which l2cap_chan_send() has
already limited to chan->omtu, so nothing is over-allocated and there is
no memory safety issue.  The result is that the whole SDU is sent as a
single PDU, larger than the MPS the peer announced, and a channel is
established with parameters the specification does not allow.

Apply the same L2CAP_ECRED_MIN_MTU / L2CAP_ECRED_MIN_MPS checks that
l2cap_ecred_conn_req() uses and drop the channel when the response
carries smaller values.

Found by LLM-assisted manual code review.

Fixes: 15f02b910562 ("Bluetooth: L2CAP: Add initial code for Enhanced Credit Based Mode")
Signed-off-by: Joas Antonio dos Santos <joasantonio108@gmail.com>
Signed-off-by: Luiz Augusto von Dentz <luiz.von.dentz@intel.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/bluetooth/l2cap_core.c | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/net/bluetooth/l2cap_core.c b/net/bluetooth/l2cap_core.c
index e118910ea48aa..64e14c9244056 100644
--- a/net/bluetooth/l2cap_core.c
+++ b/net/bluetooth/l2cap_core.c
@@ -5464,6 +5464,16 @@ static inline int l2cap_ecred_conn_rsp(struct l2cap_conn *conn,
 				break;
 			}
 
+			/*
+			 * Validate MPS and MTU per BT Core Spec
+			 * Vol 3 Part A Sec 10.2
+			 */
+			if (mtu < L2CAP_ECRED_MIN_MTU ||
+			    mps < L2CAP_ECRED_MIN_MPS) {
+				l2cap_chan_del(chan, ECONNREFUSED);
+				break;
+			}
+
 			chan->ident = 0;
 			chan->dcid = dcid;
 			chan->omtu = mtu;
-- 
2.53.0



