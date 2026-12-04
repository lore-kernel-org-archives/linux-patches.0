Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796384290;
	b=4fVl4SpRsYFZoo1bQepfXdljULUvLfzivxOy2LRm49yzcbILbek0Aks9vY8uf2uSQdb0
	 xT2po8UxFt8PPu/JS3Y4kTMrGzhJYtLbs9HODhrQE9KbcN7tqhDew4YVdD05Rb58//vfy
	 QsKz/xjVlspwgAEhl69O6b/liioq1Ji46Qkh+hvDeIIOn0zib+OkAdPoLRoWAor9yngbH
	 mXiQRfwDaZrdwOLrX/n3aQuECv5tQdZVjkQML23lKFZZ9ZuGctXCvUKoLcWybHU/+Bv3R
	 1hgKc0lfTnZTCB9Lljh5TEg4mUA3xwtIti29zJMR55exKoujZOJUfMDApQY2SjpLXAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796384290;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=/1p1A2BR4yviqs/sbGFd4wGa/0pPS+j25WmpyGZFtDE=;
	b=WMcRyzO2tcnNYqRCGnLDx01bLHFEx2/xl4GwdgCmEHMyVU4NaUElAs69emgTjbibDaEv
	 rgupB7IOVbbGRiO8yWuL0RNLlpWjtLebKbaFUXncZ1J8V3K+l63KoKa53aNsShZM9pbdt
	 BX3Wr5Wgq1UW21nmpdJHDjBjrh0XJZQT8HHzedsHrP6ZNnemM6RAS9BGBBZ/sXoaicPzL
	 pjk4DQP+ADzuDe5EMBtImyciGaLPADsWTChyX69EeaBUJjXg5sbg8B6nyPCn1cPPKKL9I
	 oreD+71NBPfAysLTLGc3e6shyja8B0ngcbVbxYc/3cmaTEYCEhKoR4dSwrAuCz8W4xg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Ia+d+sVQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53B1B606A322;
	Fri,  4 Dec 2026 11:38:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Ia+d+sVQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C33A81F000CE;
	Fri,  4 Dec 2026 11:38:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796384290;
	bh=/1p1A2BR4yviqs/sbGFd4wGa/0pPS+j25WmpyGZFtDE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Ia+d+sVQymWPxXbqfoOP7guLi4+Ow4P/JKSV/TeXj77P/Y4HNtmua2yO+YgVNHorj
	 cm7jkMeRdDVIbDLc/UsE9Qz77TrSSOLBcopzR1KjCE3iD96auIVSxqpl/ODKKlmcmk
	 XwoESlhXRb9UoJK3G93U2toVsIRJNVrR/JV0PWY4=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>,
	Paolo Abeni <pabeni@redhat.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 0088/1167] net: stmmac: copy XDP metadata in AF_XDP zero-copy RX
Date: Fri,  4 Dec 2026 18:51:55 +0900
Message-ID: <20261204100704.388755506@linuxfoundation.org>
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

From: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>

[ Upstream commit 41d78e9ac0984f0e9577e5312e62400b5a6760c8 ]

stmmac_construct_skb_zc() reserves headroom for the XDP metadata and
records the length reported by the XDP program, but only copies the
packet data starting at xdp->data. The bytes in
[xdp->data_meta, xdp->data) are never copied into the new skb, so the
skb advertises metadata that is not there: after eth_type_trans()
anchors mac_header, data_meta points at uninitialized headroom instead
of what the program wrote.

Copy the metadata together with the packet data starting at
xdp->data_meta, leaving skb->data at the start of the frame and the
metadata immediately before it, and record its length. This keeps
data_meta valid for the stack and TC BPF after eth_type_trans() anchors
mac_header.

Fixes: bba2556efad6 ("net: stmmac: Enable RX via AF_XDP zero-copy")
Signed-off-by: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
Link: https://patch.msgid.link/20261027-stmmac-xdp-fixes-v2-4-10eae8a093a8@oss.qualcomm.com
Signed-off-by: Paolo Abeni <pabeni@redhat.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/net/ethernet/stmicro/stmmac/stmmac_main.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
index 0e81bc73a9341..c3ba4c5f81754 100644
--- a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
+++ b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
@@ -4989,7 +4989,8 @@ static struct sk_buff *stmmac_construct_skb_zc(struct stmmac_channel *ch,
 		return NULL;
 
 	skb_reserve(skb, xdp->data - xdp->data_hard_start);
-	memcpy(__skb_put(skb, datasize), xdp->data, datasize);
+	__skb_put(skb, datasize);
+	memcpy(skb->data - metasize, xdp->data_meta, datasize + metasize);
 	if (metasize)
 		skb_metadata_set(skb, metasize);
 
-- 
2.53.0



