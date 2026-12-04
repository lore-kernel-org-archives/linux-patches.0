Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796382136;
	b=PJ9Id9MqGCoAZm9itbTrEO4dasO1MiRgpUoF3YudbGwRk1x/Fe/urBQ2Thy9ah3jmcYp
	 OhU1LnkjC5ZdrTPBUPNFrvPeV1dEuw/k8s6NDsyVbAu8UxQzbZut8Y3uhwizITrAPVovm
	 y0/UH+VstmCneJx5pxcOxADROfSxsa0DB0stHv40k2ev3/60mUOqF9OlEP76mxeoQuTsn
	 f0XaFNwGUIemEidnJ++g/vaR6EUynAdnLtskg/3TJtgOZXsVRvn+TI/Fv17ME663xuQz5
	 Nk+lB0fOQun1i2+ltY5DU4kjeJRCebLTh7cD3u7TxoUFLLkxMZ2CddnTJCnJFmpyVFQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796382136;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=6ZymyVjwhok3GjupCqdFfH0QxrswpMH8TlhB4e+JKUs=;
	b=julUUHjRvdnPn2OjWH6jXFpkiljfqFcc1jtQjZvdQg8/h+kHRf62U5jt/f0LyTvWb8BQ
	 aC8zT7//yqGjIPHxQLBHVJq5vUxgrOuJqXocVO2Ld2vQdqExoRTKKk4/SnmlUaYM8muHa
	 97of7X6V8j/ymOGtaxEoErwElvddizM+kKlszaE+VxD6O9Q9/GJV1x0wlSHXkF6lnssox
	 bkD1jVHskoTV0JWhBHaA8mxCRuk/HyajjiJA8eQ2PzEsSjXcRWSPP2gLLJLEVmKlZ9Hs3
	 WZP5F9vFKjLIJLPrRAjrhMuOd1fkjlUrzfw8VENgIEyYDuJQxjEmlqtY/EWzvrTquIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="ftEkDD/M";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 668D6606A32C;
	Fri,  4 Dec 2026 11:02:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ftEkDD/M
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D39A21F000C2;
	Fri,  4 Dec 2026 11:02:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796382136;
	bh=6ZymyVjwhok3GjupCqdFfH0QxrswpMH8TlhB4e+JKUs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ftEkDD/M8HMM2a6GNj12FW63S6+mkLxgxNC2GnTS/W3Cr1ZISVbJadjjyRGAIvc/p
	 dq5/A9Q3+ytFD0P0vFX6akTMhN8rUoeZqQv456359uyVAOwOC9GrtK2afZo8XlUa7R
	 QwgaDF23odjnC/X1y5T66rAhDCSdlL4Oczf9AXU0=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Alexei Starovoitov <ast@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 317/703] bpf: Fail loads from a network header that was not set
Date: Fri,  4 Dec 2026 19:03:36 +0900
Message-ID: <20261204100636.210757924@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100627.522266145@linuxfoundation.org>
References: <20261204100627.522266145@linuxfoundation.org>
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
index 59a029db56059..623092e20305e 100644
--- a/include/linux/filter.h
+++ b/include/linux/filter.h
@@ -976,6 +976,15 @@ static inline void bpf_restore_data_end(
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
index 14d468049b6c2..f6caaa1014e3e 100644
--- a/kernel/bpf/core.c
+++ b/kernel/bpf/core.c
@@ -80,6 +80,8 @@ void *bpf_internal_load_pointer_neg_helper(const struct sk_buff *skb, int k, uns
 	u8 *ptr = NULL;
 
 	if (k >= SKF_NET_OFF) {
+		if (unlikely(!bpf_skb_has_network_header(skb)))
+			return NULL;
 		ptr = skb_network_header(skb) + k - SKF_NET_OFF;
 	} else if (k >= SKF_LL_OFF) {
 		if (unlikely(!skb_mac_header_was_set(skb)))
diff --git a/net/core/filter.c b/net/core/filter.c
index 3f5a9831e7ca4..e0a280cec411d 100644
--- a/net/core/filter.c
+++ b/net/core/filter.c
@@ -233,7 +233,8 @@ static int bpf_skb_load_helper_convert_offset(const struct sk_buff *skb, int off
 		return offset;
 
 	if (offset >= SKF_NET_OFF)
-		return offset - SKF_NET_OFF + skb_network_offset(skb);
+		return bpf_skb_has_network_header(skb) ?
+		       offset - SKF_NET_OFF + skb_network_offset(skb) : INT_MIN;
 
 	if (offset >= SKF_LL_OFF && skb_mac_header_was_set(skb))
 		return offset - SKF_LL_OFF + skb_mac_offset(skb);
@@ -1864,6 +1865,8 @@ BPF_CALL_5(bpf_skb_load_bytes_relative, const struct sk_buff *, skb,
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



