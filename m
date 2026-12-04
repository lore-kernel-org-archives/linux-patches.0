Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796386465;
	b=VrqsCRcx26YouYx4NURuN0ZEwLvmmMNt6eUiL7oc3DtWrPPx/gaTkQRDttbiBGAQPi1D
	 pZkjKPd0Q99O/FZ8BLnL9jmp7feF1yLgkZeb6KbPcaeR0WLSaS9UCPx336q3OdOp/Cvjw
	 qZn+oi19+njgF4zEFJeuYdYaiIYhMMQX+N2xNuW/agsA0mSmvdCTJu/vmaXSoTSDikf54
	 +BxR+58p7xjFDLkspcvonQPq9gvgaliLk+vh8f8/jMPjMN8oy/8FLU13ZbJ5Yf2YXfMgz
	 m9p5tU4HEe9y1TZy/b11WtYza0zQeFyCNGIcEqbFQcovzB1DYZ1l0dUQNOCkZjVfrpQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796386465;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=KUFyfmP0S/6v+KJyM5J5ByBTMsO+JuXkJM2mL3B/UR0=;
	b=Hvg5KwOz+8txOwmYNcIo+Ni8V7cCdjycRzYSTmQI5Ic/5MD0sEpxgLXFjhj55JUXGPw5
	 9DRtj21C4A8HyRFofHx7GbgDt8ZW+6/Tp7GUwY6uSvJblU4+2rIWjRSyxWAIY45+jtwVQ
	 W9uxEYmP3R/2Bc/x9Snc8IIKBIDPiRDdkaA9XtWC59mNtXzZtdVKHcq1X+o/0dqfZTUqn
	 EWgzkeRURtZwWHVhBHLgVx5NipRiDiKUq2Ror8w6S1A/UAGyc40B8rMszClaPf2DGhi4U
	 pJtlMinnzId4F4LxEJHndq32tcxhngMLzptB8fGnC+zM5FM8BbEMUDp/54+L1J9W0BA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=viYScltE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10433606A322;
	Fri,  4 Dec 2026 12:14:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=viYScltE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 78B9E1F00935;
	Fri,  4 Dec 2026 12:14:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796386464;
	bh=KUFyfmP0S/6v+KJyM5J5ByBTMsO+JuXkJM2mL3B/UR0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=viYScltE87bKGGRAqbDRu6DwfSU8sWGNwTqwe12ZRrq5jHWIQEU35v0HeFgUM9TKN
	 DbNNbzk8OexK1qkGNbS4vlHGLbyMPnPoPepNpDyrXO+eDi03+hO/RKUBrc/8/ZvfFE
	 NzDn+KBGES4Djk2SN/mnbhbJX32y+hUrQvoi+cCA=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Alexei Starovoitov <ast@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 0973/1167] bpf: Fail loads from a network header that was not set
Date: Fri,  4 Dec 2026 19:06:40 +0900
Message-ID: <20261204100727.534357618@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100702.047403948@linuxfoundation.org>
References: <20261204100702.047403948@linuxfoundation.org>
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

From: Alexei Starovoitov <ast@kernel.org>

[ Upstream commit 766907cdaeefb57faddc5d09a49bdd4ce20a6272 ]

skb->network_header is 0 until something sets it. Loads at SKF_NET_OFF
and bpf_skb_load_bytes_relative() start at skb->head then, and read
headroom that nobody has written. qrtr and AF_XDP in copy mode make such
skbs.

Fail the load, like for the MAC header. A network header at skb->head
counts as set when skb->data or the MAC header is there too. CAN and
6LoWPAN make such skbs.

Fixes: 2e07fa9cd3ba ("[SK_BUFF]: Use offsets for skb->{mac,network,transport}_header on 64bit architectures")
Fixes: 0f5d82f187e1 ("net/filter: Permit reading NET in load_bytes_relative when MAC not set")
Signed-off-by: Alexei Starovoitov <ast@kernel.org>
Link: https://patch.msgid.link/20261125032938.670542-40-alexei.starovoitov@gmail.com
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 include/linux/filter.h | 9 +++++++++
 kernel/bpf/core.c      | 2 ++
 net/core/filter.c      | 5 ++++-
 3 files changed, 15 insertions(+), 1 deletion(-)

diff --git a/include/linux/filter.h b/include/linux/filter.h
index bc6ea33171202..1b9f026debadc 100644
--- a/include/linux/filter.h
+++ b/include/linux/filter.h
@@ -731,6 +731,15 @@ static inline void bpf_restore_data_end(
 	cb->data_end = saved_data_end;
 }
 
+/*
+ * If nothing has set the header, it points to headroom that was not written.
+ * The packet starts at skb->head when skb->data or the MAC header is there.
+ */
+static inline bool bpf_skb_has_network_header(const struct sk_buff *skb)
+{
+	return skb->network_header || !skb->mac_header || !skb_headroom(skb);
+}
+
 static inline u8 *bpf_skb_cb(const struct sk_buff *skb)
 {
 	/* eBPF programs may read/write skb->cb[] area to transfer meta
diff --git a/kernel/bpf/core.c b/kernel/bpf/core.c
index fb22830ddcee0..87ce54a81dceb 100644
--- a/kernel/bpf/core.c
+++ b/kernel/bpf/core.c
@@ -77,6 +77,8 @@ void *bpf_internal_load_pointer_neg_helper(const struct sk_buff *skb, int k, uns
 	u8 *ptr = NULL;
 
 	if (k >= SKF_NET_OFF) {
+		if (unlikely(!bpf_skb_has_network_header(skb)))
+			return NULL;
 		ptr = skb_network_header(skb) + k - SKF_NET_OFF;
 	} else if (k >= SKF_LL_OFF) {
 		if (unlikely(!skb_mac_header_was_set(skb)))
diff --git a/net/core/filter.c b/net/core/filter.c
index fd0e0303c0c98..c6e60b7a01458 100644
--- a/net/core/filter.c
+++ b/net/core/filter.c
@@ -217,7 +217,8 @@ static int bpf_skb_load_helper_convert_offset(const struct sk_buff *skb, int off
 		return offset;
 
 	if (offset >= SKF_NET_OFF)
-		return offset - SKF_NET_OFF + skb_network_offset(skb);
+		return bpf_skb_has_network_header(skb) ?
+		       offset - SKF_NET_OFF + skb_network_offset(skb) : INT_MIN;
 
 	if (offset >= SKF_LL_OFF && skb_mac_header_was_set(skb))
 		return offset - SKF_LL_OFF + skb_mac_offset(skb);
@@ -1855,6 +1856,8 @@ BPF_CALL_5(bpf_skb_load_bytes_relative, const struct sk_buff *, skb,
 		start = skb_mac_header(skb);
 		break;
 	case BPF_HDR_START_NET:
+		if (unlikely(!bpf_skb_has_network_header(skb)))
+			goto err_clear;
 		start = skb_network_header(skb);
 		break;
 	default:
-- 
2.53.0



