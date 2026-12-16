Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797433404;
	b=LLeEcvqO8Z/bdwB3lMUWSKQzZ48Y/gDsPsQKC3MWph+1ZG27yIPTKRQobFo7t/WhSiBd
	 QMomyTndIBfSoSHxw/t1HxaOfK1B9JR8BIhE59t+kJxWnQiB/Ik7jdjg9tqR8+GXejD6N
	 RoTmQ3Hzf86p14P4c8vlTyfoc2vhbaYjsEI7e+Ij4qbIgn6TwFRdk26bTkFDxWwyYsVKq
	 9b2YNaJe5YKjGnkLH6QU6uJws7MWB6MUzhqN0SGFXpS+HMBkIAoqwxK+g1tehCjzI9l6u
	 Bt8JeCzxFjiGosTCnJbjhTlwJY1q0RfQ6S7FSmPPT/x8S5H81F3zfeF7Vcno6GsbtVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797433404;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=LeGo8YkMjvGx1TABecNXLL09xjIFWnbW+/dCPwv74cg=;
	b=PKKaL92D8j18gFPC2vxgOVzUOtq0Vxm236HwpOtLq+KrYbjiDUrLa2Urj6W8SOxspr4U
	 ZSm0Mjg7I3dTB4wwm3/vcA+cwj7NAx9vAm6k9AsmTKK8Ne+jO+SVsunEbBLuExgjdIofZ
	 grhXkUrQNs2WAPz90SiK+Q6JSuqp8KDhdU/ZHy3GQ23nNdQatRKxw2rH747xqUyU6ckE/
	 YL9rXn7sSAeZSae/GbAEtYatCczPnFke/QqeVj9ZDQt3blT8dId6YwNLQ0Q9M7g1vlsid
	 B8e5bXJBCTvBY1GperjMskRZ44HTH6OBiAqQR75BzAn620p1179qfluF1quZoysOMmA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=VDeRSVkj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26C30606A31D;
	Wed, 16 Dec 2026 15:03:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=VDeRSVkj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7A2E21F00936;
	Wed, 16 Dec 2026 15:03:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797433404;
	bh=LeGo8YkMjvGx1TABecNXLL09xjIFWnbW+/dCPwv74cg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=VDeRSVkjz7mHfgro22Bjtfd4PjfkklUOeP1AmE3n2k4b4r/SlUsZYXA28EpTR6ELu
	 vgEzmIAjNfgUVEDemrteIVBW+IIw0tXkAbcmUA6019WjWrTC/gGLAimAaB+K4GNEV0
	 3vWcXVHZtE++WmTelwXTCllhLDKpCNXhV69ipjRs=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Selvin Xavier <selvin.xavier@broadcom.com>,
	Leon Romanovsky <leon@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 0191/1124] RDMA/bnxt_re: Bound FRMR page list by max_num_sg
Date: Wed, 16 Dec 2026 15:38:52 +0100
Message-ID: <20261216145347.325983887@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145342.712504757@linuxfoundation.org>
References: <20261216145342.712504757@linuxfoundation.org>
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

From: Selvin Xavier <selvin.xavier@broadcom.com>

[ Upstream commit ac39883b95322df170461d980953b0fcbf993332 ]

bnxt_re_set_page() checks against frpl->max_pg_ptrs, which is rounded up
to a power of two, while mr->pages[] is allocated with max_num_sg
entries. For a non-power-of-two max_num_sg, ib_sg_to_pages() can write
past the end of mr->pages[].

Track the allocated size in mr->max_pages and bound against it. Also
reject max_num_sg of 0.

Fixes: 1ac5a4047975 ("RDMA/bnxt_re: Add bnxt_re RoCE driver")
Signed-off-by: Selvin Xavier <selvin.xavier@broadcom.com>
Link: https://patch.msgid.link/20261028113404.33289-8-selvin.xavier@broadcom.com
Signed-off-by: Leon Romanovsky <leon@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/infiniband/hw/bnxt_re/ib_verbs.c | 5 +++--
 drivers/infiniband/hw/bnxt_re/ib_verbs.h | 1 +
 2 files changed, 4 insertions(+), 2 deletions(-)

diff --git a/drivers/infiniband/hw/bnxt_re/ib_verbs.c b/drivers/infiniband/hw/bnxt_re/ib_verbs.c
index 03e33c0fd8344..d41d13d38d998 100644
--- a/drivers/infiniband/hw/bnxt_re/ib_verbs.c
+++ b/drivers/infiniband/hw/bnxt_re/ib_verbs.c
@@ -4554,7 +4554,7 @@ static int bnxt_re_set_page(struct ib_mr *ib_mr, u64 addr)
 {
 	struct bnxt_re_mr *mr = container_of(ib_mr, struct bnxt_re_mr, ib_mr);
 
-	if (unlikely(mr->npages == mr->qplib_frpl.max_pg_ptrs))
+	if (unlikely(mr->npages == mr->max_pages))
 		return -ENOMEM;
 
 	mr->pages[mr->npages++] = addr;
@@ -4583,7 +4583,7 @@ struct ib_mr *bnxt_re_alloc_mr(struct ib_pd *ib_pd, enum ib_mr_type type,
 		ibdev_dbg(&rdev->ibdev, "MR type 0x%x not supported", type);
 		return ERR_PTR(-EINVAL);
 	}
-	if (max_num_sg > MAX_PBL_LVL_1_PGS)
+	if (!max_num_sg || max_num_sg > MAX_PBL_LVL_1_PGS)
 		return ERR_PTR(-EINVAL);
 
 	mr = kzalloc_obj(*mr);
@@ -4602,6 +4602,7 @@ struct ib_mr *bnxt_re_alloc_mr(struct ib_pd *ib_pd, enum ib_mr_type type,
 	mr->ib_mr.lkey = mr->qplib_mr.lkey;
 	mr->ib_mr.rkey = mr->ib_mr.lkey;
 
+	mr->max_pages = max_num_sg;
 	mr->pages = kzalloc_objs(u64, max_num_sg);
 	if (!mr->pages) {
 		rc = -ENOMEM;
diff --git a/drivers/infiniband/hw/bnxt_re/ib_verbs.h b/drivers/infiniband/hw/bnxt_re/ib_verbs.h
index b7b33f6acf910..d12cadaef10c5 100644
--- a/drivers/infiniband/hw/bnxt_re/ib_verbs.h
+++ b/drivers/infiniband/hw/bnxt_re/ib_verbs.h
@@ -124,6 +124,7 @@ struct bnxt_re_mr {
 	struct ib_umem		*ib_umem;
 	struct bnxt_qplib_mrw	qplib_mr;
 	u32			npages;
+	u32			max_pages;
 	u64			*pages;
 	struct bnxt_qplib_frpl	qplib_frpl;
 };
-- 
2.53.0



