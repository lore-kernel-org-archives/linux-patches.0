Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797444627;
	b=O1uhCluJLUcrMoXI/5i7on4FOcK4hN+vMcPDE/xH2eWMjM/Qr0u8CIEW6oWvIdXKhSdD
	 KQHR4m6cmz21TPsHNaa79T2EbuhwK5Cw8pbMytmuNUPNLpwcjFJ/KMdl3UgI44dLydE8+
	 zXRjJw+ORSDm76toGg9uEnE8TUUyWuv5PS+v/HeVf/KKXcE9wK4V/yvraQBiIFxk8ZUvm
	 wLm3kcQzD/A01JZl5oekvmRkblAD2HOANgfeBaaQ6prR5Yh+pD4y5PkJ8/Y44AmmYusPg
	 ehdjOtdB44fSdjzKizNiOpFCFH0yB1MbEB7jZIDN/tPvFSCGi3FMHHav8MeIm79uWWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797444627;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=++VZAE3feQeZbLzKmxccaKQdN1zwZ+YZQ+uHi4hQ1f8=;
	b=45ENKN6H3S1OSJrv9tJniwkaShJtYuTHzzSDcpWN5XSS1ALPFqpX9q8+7QHhHIZr9L1b
	 1+uNH/neuYiqUc/4K4Gjyd1an4X3vpMzqoIfl9CsfcZAFYooj85qmuisyMoCXr+M9hVnU
	 LpGzAbiuHxVZCWIq2BumdulFceLbQ2RHI9zr71+8EOI85UMiMYhrzyOFCQfgkZCl6F06T
	 BOWia1AnA0shcK9r47rD6FvNht/2Pfyto4GUei+oGL/zL/5jPBXh8I2XsrG++1P9kIg2b
	 /xZLOGN6Sa6og2bSuIsxezLqNdeJZyRCQIwpJa5h8GxKJml0yCvJ8kJcRgF+UOsym0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=nwe2dNTK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EDF4F606A32D;
	Wed, 16 Dec 2026 18:10:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=nwe2dNTK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 02A581F01565;
	Wed, 16 Dec 2026 18:10:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797444626;
	bh=++VZAE3feQeZbLzKmxccaKQdN1zwZ+YZQ+uHi4hQ1f8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=nwe2dNTK94/Wi7a/Q5xj9+AoJPVok+9q+nl+0YxsVQdGh3c1MMjtXhtFL4zeqc4Ks
	 2WH7hAPsGIhXkwlHF6p90tuRD+zILi1AirqRUyNlq2NzP4jDLu8FZBZjOMQd2Nc9LC
	 Vvg3dPHntLn3EJGvNx1AxXZZH5S3oRyBSluLYILE=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Joas Antonio dos Santos <joasantonio108@gmail.com>,
	Luiz Augusto von Dentz <luiz.von.dentz@intel.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 176/540] Bluetooth: L2CAP: validate MPS and MTU in ECRED connection response
Date: Wed, 16 Dec 2026 15:47:13 +0100
Message-ID: <20261216145251.023050851@linuxfoundation.org>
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
index 09cc47fcfcc8a..783f51d331843 100644
--- a/net/bluetooth/l2cap_core.c
+++ b/net/bluetooth/l2cap_core.c
@@ -5505,6 +5505,16 @@ static inline int l2cap_ecred_conn_rsp(struct l2cap_conn *conn,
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



