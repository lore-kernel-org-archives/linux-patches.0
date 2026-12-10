Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796912452;
	b=M/k8zb9MSh6r71Z331EjfFjKKjdfpfmQVIS/mgiEdi6yeKrjP6ocauAspHMli0KEckTy
	 P+Q+XOuo3yBZWRfk/hGpLv/jtgHWFOI94Bfuwfsa1p1poNnmOM9QFrEyzr6pLtyFPjEmL
	 tJaC786W7P9Id+6CQlJ8pEWGkxDFBQMbFefHFiSwwOI7QUFlcD6Z1JOK0H8hZQxc+PRO/
	 GTz0Rq7+Vdre9zoUg76yM82F1NXFFmXXx54WYaz1LDWNvHjHsxLJdXCLEdjDJAT0rVNiQ
	 erboRtIIwMr6rPGeZ5Tp55m4INQk3eq4ZKrGSbf4rOhhxSm7dd87WGN4y3cZAHgE7Mg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796912452;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=cBrzsVGYGTtGxmI9Zz5J28JXwMg9H/oi0L0+IRlqC3o=;
	b=vMqaTpNT9/HCY4RZs6D/SFT4k4zyyg3Apayz2bYoqWe9jwM/o4uXcW9tyU2vbwPP6a97
	 qhg/32QYUdt0S+Bnntj8cmh5KBy5e4/syLpUg0Rf/CLFyOCIM0DNPeDFKthqI/Qp4U7FD
	 Yt82DQkLE9XElahTijmIP0uLSkDIIBUVqkLvr2TRzajgPAvCVer0Lx1FBXOhyM/BVvVqo
	 iOvOmzn+ihOrkIVuEd/Fdy8l+uyn0i/I2Ax/RoMd+0PGHmYRul9y7TrJ989s3N/tqdybS
	 vzxAP6Ue5Lh72siRaggQMl+A+eOKjHGr+fm7wSSQGeb9DCKORtYX/yhAGKdPcHQgeaQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=TRydWf77;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54B41606A31A;
	Thu, 10 Dec 2026 14:20:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=TRydWf77
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8BFB21F00A04;
	Thu, 10 Dec 2026 14:20:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796912452;
	bh=cBrzsVGYGTtGxmI9Zz5J28JXwMg9H/oi0L0+IRlqC3o=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=TRydWf770YMJbDBALNt/1c/jZh+5jZe4mzCvzpbCnCcMwnr4NRIe+3/+PlWrM3/Bg
	 2MdM0QBnq4Ekf2bHbt2elsQ8Rw8UilXM7OyjXJGE3TZsPKqIAWDgfMHRHSilNtLLT6
	 74p12J4XE3X5fRYE/mox8CXOq7rByX3c53AMyIMI=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Kang Yang <kang.yang@oss.qualcomm.com>,
	Baochen Qiang <baochen.qiang@oss.qualcomm.com>,
	Vasanthakumar Thiagarajan <vasanthakumar.thiagarajan@oss.qualcomm.com>,
	Jeff Johnson <jeff.johnson@oss.qualcomm.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 320/588] wifi: ath12k: set MSDU payload correctly
Date: Thu, 10 Dec 2026 14:36:32 +0100
Message-ID: <20261210134040.235689008@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134031.977578958@linuxfoundation.org>
References: <20261210134031.977578958@linuxfoundation.org>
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

From: Kang Yang <kang.yang@oss.qualcomm.com>

[ Upstream commit fe74d991f3387febfd57b65c7383d2d49e14e19a ]

ath12k_dp_mon_rx_merg_msdus() mistakenly passes head_msdu to
ath12k_dp_mon_rx_msdus_set_payload() while iterating over all MSDUs in
the chain.

As a result, skb_pull() is applied repeatedly to the head MSDU, whereas
the remaining MSDUs are never adjusted.

Pass the current MSDU instead so each MSDU is processed exactly once.

Also rename the helper parameter from head_msdu to msdu since the helper
operates on any MSDU in the chain.

Tested-on: WCN7850 hw2.0 PCI WLAN.HMT.1.1.c7-00108-QCAHMTSWPL_V1.0_V2.0_SILICONZ_UPSTREAM-3

Fixes: 1cf514fdc790 ("wifi: ath12k: use different packet offset for WCN7850")
Signed-off-by: Kang Yang <kang.yang@oss.qualcomm.com>
Reviewed-by: Baochen Qiang <baochen.qiang@oss.qualcomm.com>
Reviewed-by: Vasanthakumar Thiagarajan <vasanthakumar.thiagarajan@oss.qualcomm.com>
Link: https://patch.msgid.link/20261020-msdupayload-v1-1-1ca9a5936727@oss.qualcomm.com
Signed-off-by: Jeff Johnson <jeff.johnson@oss.qualcomm.com>
[ sashal: Replaced struct ath12k_pdev_dp/ath12k_base context with this tree's struct ath12k *ar arguments; the changed lines match upstream. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/net/wireless/ath/ath12k/dp_mon.c | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/drivers/net/wireless/ath/ath12k/dp_mon.c b/drivers/net/wireless/ath/ath12k/dp_mon.c
index 2cb4e0bb0221a..47815546c295e 100644
--- a/drivers/net/wireless/ath/ath12k/dp_mon.c
+++ b/drivers/net/wireless/ath/ath12k/dp_mon.c
@@ -1974,7 +1974,7 @@ ath12k_dp_mon_fill_rx_rate(struct ath12k *ar,
 }
 
 static void ath12k_dp_mon_rx_msdus_set_payload(struct ath12k *ar,
-					       struct sk_buff *head_msdu,
+					       struct sk_buff *msdu,
 					       struct sk_buff *tail_msdu)
 {
 	u32 rx_pkt_offset, l2_hdr_offset, total_offset;
@@ -1988,7 +1988,7 @@ static void ath12k_dp_mon_rx_msdus_set_payload(struct ath12k *ar,
 	else
 		total_offset = rx_pkt_offset + l2_hdr_offset;
 
-	skb_pull(head_msdu, total_offset);
+	skb_pull(msdu, total_offset);
 }
 
 static struct sk_buff *
@@ -2046,7 +2046,7 @@ ath12k_dp_mon_rx_merg_msdus(struct ath12k *ar,
 		head_frag_list = NULL;
 
 		while (msdu) {
-			ath12k_dp_mon_rx_msdus_set_payload(ar, head_msdu, tail_msdu);
+			ath12k_dp_mon_rx_msdus_set_payload(ar, msdu, tail_msdu);
 
 			if (!head_frag_list)
 				head_frag_list = msdu;
@@ -2081,7 +2081,7 @@ ath12k_dp_mon_rx_merg_msdus(struct ath12k *ar,
 		msdu = head_msdu;
 
 		while (msdu) {
-			ath12k_dp_mon_rx_msdus_set_payload(ar, head_msdu, tail_msdu);
+			ath12k_dp_mon_rx_msdus_set_payload(ar, msdu, tail_msdu);
 			if (qos_pkt) {
 				dest = skb_push(msdu, sizeof(__le16));
 				if (!dest)
-- 
2.53.0



