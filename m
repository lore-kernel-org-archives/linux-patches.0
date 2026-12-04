Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796389289;
	b=GqFSpdkQCFrIHOkYWT7RpfKdoHrRSnlnK4ta0zgbxjSA+R6qd52eWK72zQorSK5hNNU5
	 8YvQZWCu1o75FhbH6tiSK1Aekpr6opCpac8xImDf4VDCH6uspm0PUAfhOIZlXb2f9ooOX
	 DgfcC+9YbZG7yD65YrqspJ2TveqhojHm9OQyq5qkFZPynC1J6ou+Lu3AsIIykXTr45Fv1
	 XZM98OXdXGkrXWVS3u1p4nLNhfIer9dzQ/QwQTCOEkzwiEmnYJSgXiyBLPhYHvfY1pBKK
	 9sleR6mGQ4OfsSVhSU9/0ADaDBeq19jGnG/xGUNufAEA6+yrPNY7VmBjz6R6OqCjisg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796389289;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=b6fiJEW41We8m1R2Pb5ikobMx5y4JgMFytdCpNaYQe8=;
	b=YUq4cfQSvX3e/gqpDokoJEW8Oivdzfi2v79uc+lKwdNGIBR0u4JzRUKABAR38R5vQSsT
	 S3iymqxwUiwpKmtdsCLAfV8HeRtWpSmhP/I4P5tocBj4a9Ni5nuoDnVqSTDjAhZh47pbk
	 8Uv7XeHB7RY5CWE2HRofM2zY7KXjxxm6XjglVYJHJePJvar5WE+eL4Ggb83HUzUSx/0JX
	 +si4uMdgL/4Pz1Jyvx6qsYZa8C+k9ZbaXlYdFhnUUKsuI6a0prhioIoUdWwiAN4cqhujs
	 Ktg4xbDENYUSmlS5qhA77Lqerd3ou7cHN/3WdbDdv5CGNocEYa/kA5hT2CH4HvZscXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Pk7LchMQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DBC54606A322;
	Fri,  4 Dec 2026 13:01:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Pk7LchMQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 00FD11F00937;
	Fri,  4 Dec 2026 13:01:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796389289;
	bh=b6fiJEW41We8m1R2Pb5ikobMx5y4JgMFytdCpNaYQe8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Pk7LchMQrQRdmmN5GfjeSavW1w0DIB7JKvCiFqHh+abCW9lU/KoAaRegNIcIEhg5C
	 3UTXR0itOAUsPuZgdGI4jz4rRT13Kj1frb5Ce+u5NVJG/uoPY6c3iqUIArsbr12HUk
	 4tQEAupfxIjgzay+HRyy6L4YbEjwCgbLgokajHiU=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Alexei Starovoitov <ast@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 0886/1059] bpf: Fail loads from a network header that was not set
Date: Fri,  4 Dec 2026 19:06:57 +0900
Message-ID: <20261204100706.963122677@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100643.980430235@linuxfoundation.org>
References: <20261204100643.980430235@linuxfoundation.org>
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
index 673aef4e1465a..ce6237f5d1db9 100644
--- a/include/linux/filter.h
+++ b/include/linux/filter.h
@@ -722,6 +722,15 @@ static inline void bpf_restore_data_end(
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
index b73a6df03016b..3470ec89042eb 100644
--- a/kernel/bpf/core.c
+++ b/kernel/bpf/core.c
@@ -71,6 +71,8 @@ void *bpf_internal_load_pointer_neg_helper(const struct sk_buff *skb, int k, uns
 	u8 *ptr = NULL;
 
 	if (k >= SKF_NET_OFF) {
+		if (unlikely(!bpf_skb_has_network_header(skb)))
+			return NULL;
 		ptr = skb_network_header(skb) + k - SKF_NET_OFF;
 	} else if (k >= SKF_LL_OFF) {
 		if (unlikely(!skb_mac_header_was_set(skb)))
diff --git a/net/core/filter.c b/net/core/filter.c
index b176ab515d737..d4a3da83d33d2 100644
--- a/net/core/filter.c
+++ b/net/core/filter.c
@@ -218,7 +218,8 @@ static int bpf_skb_load_helper_convert_offset(const struct sk_buff *skb, int off
 		return offset;
 
 	if (offset >= SKF_NET_OFF)
-		return offset - SKF_NET_OFF + skb_network_offset(skb);
+		return bpf_skb_has_network_header(skb) ?
+		       offset - SKF_NET_OFF + skb_network_offset(skb) : INT_MIN;
 
 	if (offset >= SKF_LL_OFF && skb_mac_header_was_set(skb))
 		return offset - SKF_LL_OFF + skb_mac_offset(skb);
@@ -1826,6 +1827,8 @@ BPF_CALL_5(bpf_skb_load_bytes_relative, const struct sk_buff *, skb,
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



