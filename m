Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797444546;
	b=NtkFoPFyycn4GT8w3Aq/cztDbRz2/UBCVz/fi8XS08qVo84/NHf8fYUqv0+OTVzBrIJt
	 AT9mzw+y76f5gzkYF/FQLhQfhcMtJcbAMqoQ5Cldil2/pju+irrSLJhvHdCMayNxLSQqb
	 KFiTGm6Nm6gdSFQqn0s99rKGwzetKUjD1XNNYWgp2aXxx9+//nFM6lu+7B4mCFNXVEuKO
	 ECCSf4g5QZbPV6aAPQbhMsu5EFnMlub5IvtPVrUntdynjy87TdNPVkDNtfks2Da5JQTTT
	 IfyxCTpUXVc1QrdIIlqC+o4xs+w7SyRdgfbRJCn9b7MPLz+uXlICxJno5dLFZGDsrdQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797444546;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=iIJYofpOb9K52QxDCrlscvjvYkd63zktxbGcltP0+Co=;
	b=dCM0J98goujwWHNLQlSSiHhBy4Efb32QdbQHzFVcRQkX0z1RLP15jO7nAy/X1PsvvHhV
	 7VzKC11xDOdeN8KHadZ6zJJ+0oH5fI+8XpaXeh9jyXQ9P5iM7F38vDG02KxSAeRorDnkm
	 ZIGGl7C7z162r8DFH9CbXHnsUyAiLLmI0mNDQRLqp4T7dpuJv+Oqz5PMSaN5Vy+nF3aah
	 oJ0dx9veEl21WnMVJxyMptUMuwnhVuUYxDXfVHrxWALISou/NZP+u7GGQj/h1ynmtQDMe
	 /LuqgZdMmBIh0bKo41aqGMFn8cElT0hnYqEJaDyvi0IAfzQg0udG6uxWm4qIBqRqZHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=vBqC8j2Z;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7886606A31D;
	Wed, 16 Dec 2026 18:09:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=vBqC8j2Z
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 16FEC1F00936;
	Wed, 16 Dec 2026 18:09:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797444546;
	bh=iIJYofpOb9K52QxDCrlscvjvYkd63zktxbGcltP0+Co=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=vBqC8j2Z4EsV44gXHk+IcUc/5NMJX5vpN/GzD+yZqMT6ZldEharOPtrEiEcOR75lT
	 vDwHGxoKqJK7bbtDD2RT0cscPFhmChSYkCHpc4r09bK0WNrGZfYg/iuE8813O3QLms
	 FnBvwcOP5Cqzh1avDZtQOQTlOCCF+/rOGYSl/lLM=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Wang Haoran <haoranwangsec@gmail.com>,
	Li Ximo <lixicaicai@gmail.com>,
	Leon Romanovsky <leon@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 147/540] IB/usnic: fix wild pointer dereference in usnic_ib_qp_grp_dump_rows()
Date: Wed, 16 Dec 2026 15:46:44 +0100
Message-ID: <20261216145250.249867106@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145245.998752809@linuxfoundation.org>
References: <20261216145245.998752809@linuxfoundation.org>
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

From: Wang Haoran <haoranwangsec@gmail.com>

[ Upstream commit 289ea23b7bdeea303d3ac16a0f24a684cb48bdca ]

While auditing list_first_entry() users we found that
usnic_ib_qp_grp_dump_rows() calls list_first_entry() on
qp_grp->flows_lst without checking whether the list is empty.
list_first_entry() never returns NULL: on an empty list head->next ==
head, so container_of() yields a bogus non-NULL pointer derived from
the list head address. The function then dereferences it twice through
"default_flow->flow->flow_id", which reads a garbage pointer out of
the enclosing structure and dereferences that in turn, almost
certainly causing a kernel oops.

The empty-list state is reachable on a normal path: transitioning a QP
group to IB_QPS_RESET via usnic_ib_qp_grp_modify() calls
release_and_remove_all_flows(), which empties flows_lst, while
disable_qp_grp() only disables the hardware queues and does not
release the VNIC resources, so res->owner still points at the qp_grp.
A later usnic_ib_create_qp() on the same VF unconditionally dumps the
whole VF via usnic_ib_log_vf() -> usnic_vnic_dump(), which invokes
this callback for every res->owner != NULL - including the reset
qp_grp with an empty flows_lst. The existing "if (obj)" guard does not
help because obj (the qp_grp itself) is non-NULL; nothing checks the
flow list.

Fix it by switching to list_first_entry_or_null() and printing "N/A"
for the flow ID column when the qp_grp has no flow, mirroring the
existing all-"N/A" formatting used for a NULL obj. This was found by
code audit; we do not have Cisco usNIC hardware to reproduce it, but
the triggering sequence (create QP, modify to RESET, create another QP
on the same VF) is a plain libibverbs flow.

Fixes: 256d6a6ac52e ("IB/usnic: Port over usnic_ib_qp_grp.[hc] to new usnic_fwd.h")
Reported-by: Wang Haoran <haoranwangsec@gmail.com>
Reported-by: Li Ximo <lixicaicai@gmail.com>
Signed-off-by: Wang Haoran <haoranwangsec@gmail.com>
Link: https://patch.msgid.link/20261023073349.1287022-1-lixicaicai@gmail.com
Signed-off-by: Leon Romanovsky <leon@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/infiniband/hw/usnic/usnic_ib_qp_grp.c | 13 +++++++++++--
 1 file changed, 11 insertions(+), 2 deletions(-)

diff --git a/drivers/infiniband/hw/usnic/usnic_ib_qp_grp.c b/drivers/infiniband/hw/usnic/usnic_ib_qp_grp.c
index 59bfbfaee3255..a9cab1893d93f 100644
--- a/drivers/infiniband/hw/usnic/usnic_ib_qp_grp.c
+++ b/drivers/infiniband/hw/usnic/usnic_ib_qp_grp.c
@@ -78,8 +78,17 @@ int usnic_ib_qp_grp_dump_rows(void *obj, char *buf, int buf_sz)
 	struct usnic_ib_qp_grp *qp_grp = obj;
 	struct usnic_ib_qp_grp_flow *default_flow;
 	if (obj) {
-		default_flow = list_first_entry(&qp_grp->flows_lst,
-					struct usnic_ib_qp_grp_flow, link);
+		default_flow = list_first_entry_or_null(&qp_grp->flows_lst,
+							struct usnic_ib_qp_grp_flow,
+							link);
+		if (!default_flow)
+			return scnprintf(buf, buf_sz,
+					"|%d\t|%s\t|%d\t|%hu\t|N/A",
+					qp_grp->ibqp.qp_num,
+					usnic_ib_qp_grp_state_to_string(
+							qp_grp->state),
+					qp_grp->owner_pid,
+					usnic_vnic_get_index(qp_grp->vf->vnic));
 		return scnprintf(buf, buf_sz, "|%d\t|%s\t|%d\t|%hu\t|%d",
 					qp_grp->ibqp.qp_num,
 					usnic_ib_qp_grp_state_to_string(
-- 
2.53.0



