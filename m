Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796385411;
	b=yqAkhKyB1NifvphQk2DxvVHPbM7izA/aF9sUQaAZKgFO0srnSfyLJr2o3OYt3PxaT+ze
	 h2GqoOWc2WxcNtLAPxCbrG39q2CaFwHaMS0cQefGXCNjVpem8n4CXN9+q6pq2L0BCzH9k
	 l7cUOHarr0zKSpPSS1Vhskdh4O4AwHwlRM3BqQNAWNOxNgBUN82G+Ozubu0aYmqG5eePX
	 x6A0gsXHlS3NDmKRt62i4BTUQDfbMbMUYLDB142AmOaWOFrarzuy2yJajpGHg21XswSQC
	 d9QwIFM0LBbjBDkiMPhWpoxYfEWae85CHvvHNNgEdA1FdWVlvpVSBLP7rEzkSir3g+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796385411;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=0sRGr1kjeQF687Pn3OX9kQSFAgzarfAXOwGofYhqTaU=;
	b=1JVXsYf0w9viLYLGWBPrFfunlzdT6S/gAPUOukMRJYU0d0MbZLV+e3z6OliTEAw18o32
	 HJVMDn0rV0BV92lAUxPFAm+zzZLFIcEKk0Nscfymc/JypD3YcbfPNT8OCHJrDQTUj3k5L
	 X5Z0eUSThKpt94cXcjDwYwxwqGSNApQ2iZOrTPmkxGsWW6vqcWRLhxh3ikOYH+0kFIbOV
	 k3oRDsPw5VHOWBnEHdUM/gb+zjaxJkO9EchGLYAjW0WznVaHWosFTzNmGqodjPde8ST/Y
	 tNUKa4ubJJQnmIX/7bWX5zHMMp0JAfRl9WsT7sdIJfvwx6Xw2RYbIrBcCs8Vz1CBzLg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=xjZezql6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65F53606A322;
	Fri,  4 Dec 2026 11:56:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=xjZezql6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DBAE61F000C2;
	Fri,  4 Dec 2026 11:56:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796385411;
	bh=0sRGr1kjeQF687Pn3OX9kQSFAgzarfAXOwGofYhqTaU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=xjZezql6zYEoLGlNWSED+nDi+GA8lSuyX621tX6TaC2WF4tGE+ugXukjt+nUDxK2M
	 OxnFSPqeabtsTfYP7obMKKZAgfH1UlW/C1fLE2kjahBGQpnRuRLD8rE+HY/ZiBepsQ
	 QziEr+mngbjcogGq24P5SpPT4qMNBp4lYdBfFdPk=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Kyle Zeng <kylebot@openai.com>,
	Dave Miller <davem@davem-thinkpadp1gen8.ibmlond.csb>
Subject: [PATCH 6.6 0505/1167] macsec: reject frames that decapsulate into runt Ethernet frames
Date: Fri,  4 Dec 2026 18:58:52 +0900
Message-ID: <20261204100715.216555270@linuxfoundation.org>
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

From: Kyle Zeng <kylebot@openai.com>

commit 1d5e2c57e9ffc134e14b3f837c8d7c53b508bd22 upstream.

When an SCI is unknown and the C bit is clear, macsec_handle_frame()
removes the SecTAG and the default ICV without checking how much of the
frame remains. A short frame can therefore become an skb shorter than
ETH_HLEN. eth_type_trans() cannot pull its Ethernet header, and a second
stacked MACsec device can copy stale skb headroom into a packet delivered
to a packet socket.

The matched-SCI path has a related hole: macsec_validate_skb() accepts a
short_length of one, so a frame that passes the existing length check can
still become a 13-byte Ethernet frame.

Require enough bytes for the MACsec overhead and a complete Ethernet
header before decapsulating an unknown-SCI frame. Apply the same bound
in macsec_validate_skb(), using the selected SecY's ICV length, to cover
the no-SA, synchronous-decrypt and asynchronous-decrypt delivery paths.
Leave other unknown-SCI handling unchanged.

Fixes: c09440f7dcb3 ("macsec: introduce IEEE 802.1AE driver")
Cc: stable@vger.kernel.org
Signed-off-by: Kyle Zeng <kylebot@openai.com>
Signed-off-by: Dave Miller <davem@davem-thinkpadp1gen8.ibmlond.csb>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/net/macsec.c |   15 ++++++++++-----
 1 file changed, 10 insertions(+), 5 deletions(-)

--- a/drivers/net/macsec.c
+++ b/drivers/net/macsec.c
@@ -399,8 +399,10 @@ static bool macsec_validate_skb(struct s
 	int len = skb->len - 2 * ETH_ALEN;
 	int extra_len = macsec_extra_len(!!(h->tci_an & MACSEC_TCI_SC)) + icv_len;
 
-	/* a) It comprises at least 17 octets */
-	if (skb->len <= 16)
+	/* a) It comprises at least 17 octets. The SecTAG and ICV must
+	 * also leave a complete Ethernet header.
+	 */
+	if (skb->len < ETH_HLEN + extra_len)
 		return false;
 
 	/* b) MACsec EtherType: already checked */
@@ -1322,9 +1324,12 @@ drop_direct:
 nosci:
 	/* 10.6.1 if the SC is not found */
 	cbit = !!(hdr->tci_an & MACSEC_TCI_C);
-	if (!cbit)
-		macsec_finalize_skb(skb, MACSEC_DEFAULT_ICV_LEN,
-				    macsec_extra_len(macsec_skb_cb(skb)->has_sci));
+	if (!cbit) {
+		len = macsec_extra_len(macsec_skb_cb(skb)->has_sci);
+		if (skb->len < ETH_HLEN + len + MACSEC_DEFAULT_ICV_LEN)
+			goto drop_nosc;
+		macsec_finalize_skb(skb, MACSEC_DEFAULT_ICV_LEN, len);
+	}
 
 	list_for_each_entry_rcu(macsec, &rxd->secys, secys) {
 		struct sk_buff *nskb;


