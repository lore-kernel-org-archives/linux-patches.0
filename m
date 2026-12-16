Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797442898;
	b=SIAG7uBTAj1LWux/iRNyUowgctlP1Zf4zBtRerLxdP36F7kIvMvwMu1OyDjUMCU/Z0Ty
	 0L4qpp+iMUbx1rycgWsn1BHKGktJgfGVe09HzNjXfb+/o8GvT1yBgvxAoPqd/xJGAlwDP
	 aZN3uQB4+p2jCbXfHTiTNFrv2Ft4aOkp7tb3tCmmKq3bxE6UdHksSa3juWmruhONMPW/i
	 qZNjNH8o5oI5cD4sItXAsyTPzsHXyoBh0sfjNqxivDjXJ6tH4on7yzHj7byCEvpYRnphH
	 q4dDbYXQKXC2LgweuKVX8e5zWknCRrwibST4EiIPmb5gIxvNJqF7CX+e7M5VyZz3aFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797442898;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=B8ZTZdfmHMFUwbzozK/Z4f6cv6lb2tc6f2cAbruWFAM=;
	b=DNWBuoTmZ4My8Oe0X9ahDzpKTkqKzOvKRP/FirK0MJHmLJMOIKGCVsG9gZhn/YZ/k3vk
	 CmlXiEYEorSpz7RovsIqtI8A8bF1G+zz5Xb5ygxKYl7vrMfjtqv3Jc4fZbD+SRu1Hz6cK
	 y1eRevQEZ+XBD+3eSfQ6v0Il9BNod97SYVImHbj3J01pVWchtvurW/6sDH71COrxgAZ2V
	 F3v3nzjPH8RV7D8ZfcpzB/TPvMv9v8LVCku8dkN6Vg81cb8NudruvotAONwqd3NstVPgP
	 2IRoUwMPZb+pYmthQPBu4Ihlh3bwg2qUg3SJOLodjgUe5R6AReUiHmrSYLP1YjHggMQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=dV0yUvXB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D94E606A68B;
	Wed, 16 Dec 2026 17:41:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=dV0yUvXB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E2DD81F01565;
	Wed, 16 Dec 2026 17:41:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797442898;
	bh=B8ZTZdfmHMFUwbzozK/Z4f6cv6lb2tc6f2cAbruWFAM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=dV0yUvXBonuWacMCHvn8cT7PLq1vy25QzbYuc4lzZDUB6H2xcrEX/LrU4li+8hhpd
	 nMtO8J1KCvmY89NwOi49KRexb6Zi6pRyp46jU4bgjz+PkjNvNdYDP581VdVpdwD4CW
	 FLEn0CVpHPdfnHgj4zPKUkHk5M0o9ZhZ5lPEV+mo=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Jacob Moroni <jmoroni@google.com>,
	Leon Romanovsky <leon@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 162/631] RDMA/irdma: Do not allow rereg_mr to revive defunct MRs
Date: Wed, 16 Dec 2026 15:45:38 +0100
Message-ID: <20261216145258.444799330@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145253.832805489@linuxfoundation.org>
References: <20261216145253.832805489@linuxfoundation.org>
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

From: Jacob Moroni <jmoroni@google.com>

[ Upstream commit 6b5c8236e3008f7795ce558a9235c38f829a94a4 ]

An MR can become "defunct" if a previous rereg_mr happened
to fail in between deregistering the old MR in HW and
reregistering it (e.g., due to ib_umem_get_va() failing
in the IB_MR_REREG_TRANS case).

In this case, the MR is left in a state where the umem may
have already been released.

If rereg_mr then runs again, but without IB_MR_REREG_TRANS,
it will end up reregistering the MR with stale translation
info.

Fix this by rejecting any attempt to reregister an MR that
has previously failed during rereg_mr after the point where
the MR has been deregistered in HW.

Fixes: 5ac388db27c4 ("RDMA/irdma: Add support to re-register a memory region")
Signed-off-by: Jacob Moroni <jmoroni@google.com>
Link: https://patch.msgid.link/20261029133121.1204636-1-jmoroni@google.com
Signed-off-by: Leon Romanovsky <leon@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/infiniband/hw/irdma/verbs.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/infiniband/hw/irdma/verbs.c b/drivers/infiniband/hw/irdma/verbs.c
index 75ae203147ecf..2b28317824b7a 100644
--- a/drivers/infiniband/hw/irdma/verbs.c
+++ b/drivers/infiniband/hw/irdma/verbs.c
@@ -3265,6 +3265,9 @@ static struct ib_mr *irdma_rereg_user_mr(struct ib_mr *ib_mr, int flags,
 	if (ret)
 		return ERR_PTR(ret);
 
+	if (!iwmr->is_hwreg)
+		return ERR_PTR(-EINVAL);
+
 	ret = irdma_hwdereg_mr(ib_mr);
 	if (ret)
 		return ERR_PTR(ret);
-- 
2.53.0



