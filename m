Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796382602;
	b=3E8upFSJfIHVM3Qa0BSfnQVOlX3fE+GjL8lKj1tDNn2X8RspQPk/INvpeBbLhYY8R+jG
	 +oZpNYvCM7bVMKVHJNbr84eRiW19gBHvsl5b4ODlidBzXdT25RH9rkMU2zj5spQRWflDe
	 g6wxNXwp0UufsmCgEk5mQgSZkk1zbvcugiZ7gVNPu2qYOYGOg/AnsENc/jklpCJYyp/Sl
	 62Wzepvm78B7aVmss2jWNFKHZXmVgT82c36/Tvn9cwatqVuGG5877O/viYIe8ErtTr365
	 WnUDoPt1EDCD894ef0z6Aai00/zsfLRfSLc3hzKhTT7dgyqW4rpP59GtdlNeBW22qTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796382602;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=PLk63PUjoW7yQ1ppdD3uOQ12bAWO93GxyJ7s6AY9Ei0=;
	b=yVkC+3CY4EhAwXYx7ZRiZxG3YTwLOVI8zVClGTHcxxvTvRfxstgLooWsSElnVmf18vqe
	 ZsC4GUki8zqrRHBlWw3j/XX+CJs9vo9nagXfs9lMg7gV6tpK6265XA/678WlECqcwmkn6
	 amsoKs+6eLzluuoWZK9xDS7i6rTqa7ZuEI1CSUN+JMtA4PWS7PJpMZJLgnHDaBmbUqHK+
	 xiJJLlG9rFLX1oln76cH+YGh0okW5hU4wz0Aj+bBEieUYr5KPu0fiT9MLfxxZqWdOfD1D
	 0xaXrJA8A2XRyfrOMczHT5ioMHOIcJidmgusDCO7OL8odb3zMGoVBWhltqAxS9s1afQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=A0Ig7ank;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC799606A32C;
	Fri,  4 Dec 2026 11:10:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=A0Ig7ank
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B065B1F00897;
	Fri,  4 Dec 2026 11:10:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796382602;
	bh=PLk63PUjoW7yQ1ppdD3uOQ12bAWO93GxyJ7s6AY9Ei0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=A0Ig7anknaexHN5zzIBf4L1F+eUA2v81+3LTYaR+DqxkFztRBEiEbGW3N97hWiGYB
	 iUxJPsElrLdiDFpXt9yp4hDDKQmHaKbb7kUhY1NJqLJyvmAis/fcoOrTnblP7UVE0X
	 bdQiwN/mUqPwxBh5BXRnYZFJCFR/4juAKCpXWAwI=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Keith Lucas <keith.lucas@oracle.com>,
	Abhijit Gangurde <abhijit.gangurde@amd.com>,
	Leon Romanovsky <leon@kernel.org>
Subject: [PATCH 6.18 497/703] RDMA/ionic: Use a linear QID space when udma_shift is zero
Date: Fri,  4 Dec 2026 19:06:36 +0900
Message-ID: <20261204100641.022940733@linuxfoundation.org>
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

From: Abhijit Gangurde <abhijit.gangurde@amd.com>

commit 687a1e161457b267963f8334fd143896515cec25 upstream.

Firmware reports udma_shift as the log2 of the number of queues in
a queue group. A value of zero means the queues are not striped
across two UDMAs, so the QID space is linear and the device has one UDMA.

The interleaved bitid/qid transform treats bit 0 as the UDMA selector
when the group shift is zero. QID 1 then becomes bitid
1 << half_qid_shift, and freeing that QID releases the wrong allocator
index. Skip the transform and select one UDMA so QP and CQ allocation
uses the QID directly.

Fixes: e8521822c733 ("RDMA/ionic: Register device ops for control path")
Reported-by: Keith Lucas <keith.lucas@oracle.com>
Link: https://lore.kernel.org/r/20261021161651.4020222-1-haakon.bugge@oracle.com
Cc: stable@vger.kernel.org # 6.18
Signed-off-by: Abhijit Gangurde <abhijit.gangurde@amd.com>
Link: https://patch.msgid.link/20261030082402.841751-1-abhijit.gangurde@amd.com
Signed-off-by: Leon Romanovsky <leon@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/infiniband/hw/ionic/ionic_lif_cfg.c |    2 +-
 drivers/infiniband/hw/ionic/ionic_res.h     |   23 ++++++++++++++++-------
 2 files changed, 17 insertions(+), 8 deletions(-)

--- a/drivers/infiniband/hw/ionic/ionic_lif_cfg.c
+++ b/drivers/infiniband/hw/ionic/ionic_lif_cfg.c
@@ -81,7 +81,7 @@ void ionic_fill_lif_cfg(struct ionic_lif
 	cfg->cq_qtype = ident->rdma.cq_qtype.qtype;
 	cfg->eq_qtype = ident->rdma.eq_qtype.qtype;
 	cfg->udma_qgrp_shift = ident->rdma.udma_shift;
-	cfg->udma_count = 2;
+	cfg->udma_count = cfg->udma_qgrp_shift ? 2 : 1;
 
 	cfg->max_stride = ident->rdma.max_stride;
 	cfg->expdb_mask = ionic_get_expdb(lif);
--- a/drivers/infiniband/hw/ionic/ionic_res.h
+++ b/drivers/infiniband/hw/ionic/ionic_res.h
@@ -125,10 +125,14 @@ static inline void ionic_resid_put(struc
 static inline u32 ionic_bitid_to_qid(u32 bitid, u8 qgrp_shift,
 				     u8 half_qid_shift)
 {
-	u32 udma_bit =
-		(bitid & BIT(half_qid_shift)) >> (half_qid_shift - qgrp_shift);
-	u32 grp_bits = (bitid & GENMASK(half_qid_shift - 1, qgrp_shift)) << 1;
-	u32 idx_bits = bitid & (BIT(qgrp_shift) - 1);
+	u32 udma_bit, grp_bits, idx_bits;
+
+	if (!qgrp_shift)
+		return bitid;
+
+	udma_bit = (bitid & BIT(half_qid_shift)) >> (half_qid_shift - qgrp_shift);
+	grp_bits = (bitid & GENMASK(half_qid_shift - 1, qgrp_shift)) << 1;
+	idx_bits = bitid & (BIT(qgrp_shift) - 1);
 
 	return grp_bits | udma_bit | idx_bits;
 }
@@ -145,9 +149,14 @@ static inline u32 ionic_bitid_to_qid(u32
  */
 static inline u32 ionic_qid_to_bitid(u32 qid, u8 qgrp_shift, u8 half_qid_shift)
 {
-	u32 udma_bit = (qid & BIT(qgrp_shift)) << (half_qid_shift - qgrp_shift);
-	u32 grp_bits = (qid & GENMASK(half_qid_shift, qgrp_shift + 1)) >> 1;
-	u32 idx_bits = qid & (BIT(qgrp_shift) - 1);
+	u32 udma_bit, grp_bits, idx_bits;
+
+	if (!qgrp_shift)
+		return qid;
+
+	udma_bit = (qid & BIT(qgrp_shift)) << (half_qid_shift - qgrp_shift);
+	grp_bits = (qid & GENMASK(half_qid_shift, qgrp_shift + 1)) >> 1;
+	idx_bits = qid & (BIT(qgrp_shift) - 1);
 
 	return udma_bit | grp_bits | idx_bits;
 }


