Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796380494;
	b=uFM+IUMb+DG4mKzOsq12RbB6Uv/vjcThuvVhX9W1lQGkIRFrHf+HHPqAwSX7yRTXFh/H
	 kpLec95yPTq95dcY1laEx5DKf4v7EJxP4ekl75ZABA/gKFMF7ivY4W6bM3q/Q1Z4fRjX/
	 5rcxwx3uBOdT+OMcofQD+NGse+TpJW3TAOKrzC2hDtKJU5sYbpnVaeDmNKarw1c8hyVBX
	 h17IqVG1DP1FsSQhPQN+vF+eVYmtsNkn5JHdHfHH6/PdWRZ9XvBpkrcFYV0yDTeIyil+p
	 GoyA5JulO+R8DnZN/FG9Pk2f4hf2236KMRINcWlq7JDM43pvl5uRsKsLjcwQiWOHTmQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796380494;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=HSfz4G0+hxuoxlLzG0UGBq7ZqC0aNKuTIRAxY7ukvpE=;
	b=yIYS+OypkUStlvyOQOmyo4YYLCbC4JZpED42Eoti9HdqCOAkV8sHUTSwJZZhuem0KUwR
	 fyjQA0TfQwoHV189ew68uU+FeoO0BZJAoe/RZ52zYOPknPAFIMwCgPwVu6SGuH0ut7cMq
	 6VGYCUEQDxIMWSTPJXZ7gnl0DJsWwP1qia/AHt92sT1FTCT9kG/fD9ta6MoBj0xctb3+G
	 4nT55IAhG/pXt9PESmFdBLvm0odYxYaoVeYtxGLgWOa82ed3Y6e0lINkdGDF9HSJZKQ8H
	 ciHstNcsMt7vvIRs94Kgwh/KfNSGjHutEgL0H6XKHhuQFtFWwiyp0h2U3ud6wEtpLhw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=fYqh2pDW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D309F606A339;
	Fri,  4 Dec 2026 10:34:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=fYqh2pDW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 509E31F00931;
	Fri,  4 Dec 2026 10:34:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796380494;
	bh=HSfz4G0+hxuoxlLzG0UGBq7ZqC0aNKuTIRAxY7ukvpE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=fYqh2pDWw4x3munW826KdURS1xB+RpT4NAik85rrmnlcRzZ5HwVRYRuyJMfe3R1sf
	 6otQsY0EWoV5mIRE98mED7jYX5Iaavvn5UaIMNnwjZ4iSjin0ep5DhV8rGAj0k2GqS
	 jMEstwjTwW9Cr/LjmGvGjNnGyUFLB3VaieKQGJ70=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Alexei Starovoitov <ast@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 297/742] bpf: Fail loads from a network header that was not set
Date: Fri,  4 Dec 2026 19:02:41 +0900
Message-ID: <20261204100642.929361882@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100635.034361255@linuxfoundation.org>
References: <20261204100635.034361255@linuxfoundation.org>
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
index 94bbdb948ab02..f05e12b38038d 100644
--- a/include/linux/filter.h
+++ b/include/linux/filter.h
@@ -1021,6 +1021,15 @@ static inline void bpf_restore_data_end(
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
index 90eba581fcef4..307c0a1d854e2 100644
--- a/kernel/bpf/core.c
+++ b/kernel/bpf/core.c
@@ -81,6 +81,8 @@ void *bpf_internal_load_pointer_neg_helper(const struct sk_buff *skb, int k, uns
 	u8 *ptr = NULL;
 
 	if (k >= SKF_NET_OFF) {
+		if (unlikely(!bpf_skb_has_network_header(skb)))
+			return NULL;
 		ptr = skb_network_header(skb) + k - SKF_NET_OFF;
 	} else if (k >= SKF_LL_OFF) {
 		if (unlikely(!skb_mac_header_was_set(skb)))
diff --git a/net/core/filter.c b/net/core/filter.c
index 96a3a208b575b..9f0cfb0b52357 100644
--- a/net/core/filter.c
+++ b/net/core/filter.c
@@ -232,7 +232,8 @@ static int bpf_skb_load_helper_convert_offset(const struct sk_buff *skb, int off
 		return offset;
 
 	if (offset >= SKF_NET_OFF)
-		return offset - SKF_NET_OFF + skb_network_offset(skb);
+		return bpf_skb_has_network_header(skb) ?
+		       offset - SKF_NET_OFF + skb_network_offset(skb) : INT_MIN;
 
 	if (offset >= SKF_LL_OFF && skb_mac_header_was_set(skb))
 		return offset - SKF_LL_OFF + skb_mac_offset(skb);
@@ -1862,6 +1863,8 @@ BPF_CALL_5(bpf_skb_load_bytes_relative, const struct sk_buff *, skb,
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



