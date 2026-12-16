Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797433379;
	b=aw0zRnj9Aod2zlIlPlUQfZhZQJHFm6OA2/yBkURt4SnLDgO/fY5/AzJ1KLV5Fcucoryz
	 TCmcTI+zYL8K8RBCIowqm1JT5orYKu08v2uP0HO90PqmFoYYSn26LaYN9ZZ9rl/IKCl6Q
	 N+EjCgxUjTy3F11d5Np2SZ4fYx8xkiJriA0iI9U5gFeh6ZDHuxxIdpVUISxh1A/gvR5AG
	 9jLsRXkv2UkioxReRoDsZ99gZnBpnl3W5yXNkBzM+Ar8/OqxvYh5ePMlh7646Tc2yM1a2
	 K5Zd8/ePLitNZNDfJnu4eN+cuF6JMWgTbD4unByTaQHME3XWFFKS01zDXaqyDi7YYwA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797433379;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=wGXNzZpTXuXMT3l7HOtAgDbrhPfqaKObRxxJdKY+G8c=;
	b=cF9CSKth7V4FzbDtQbEycPo3CFK5O/AzyYHU/v7hiKkTZ5whqoZCBnU+M1khUuz4hnVG
	 yxzoXLzi2bJv7uzGWoSrGxVHevfKgIG/CaCzlLn6Euk4jUYjNDrcP3cm2gI2rR5bFD6pI
	 3bCOgMOd5wyfxKww//jsEN+ApheZS6UIrvluPjdhBmKmDgp92/yHlYCiLxZnOsv47ugGL
	 fEjya1OB3iPKlqZXaL9u+qFBkP5BE+N1HFVOpbDetm9UbPtHNu8DFlYVTWRLOXyO2pr+8
	 j2GN+piphltfGbSbY8ilp5ADt4Dcj8e5eCXBgZMNuFMWrzmDZW68U45PzciXluz851w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="eI01u/Sf";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4739C606A31D;
	Wed, 16 Dec 2026 15:02:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=eI01u/Sf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 56CAE1F00936;
	Wed, 16 Dec 2026 15:02:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797433378;
	bh=wGXNzZpTXuXMT3l7HOtAgDbrhPfqaKObRxxJdKY+G8c=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=eI01u/SfyyYcRZTJ9eZJh+sRosVwwnrVMFbZxkq0MV3vpuFGlGj3WIqk8xDtkvGw/
	 j0RAZJBf0tuWfey7X1/cckKD3FQ20JoUKMBhwWXwaLkUr9OCva5sQxb74JmkLsxvP4
	 XTxYf1tQeag1Ral6gUYXt45C9oaG+V7iSPeBtswo=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Wang Haoran <haoranwangsec@gmail.com>,
	Li Ximo <lixicaicai@gmail.com>,
	Leon Romanovsky <leon@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 0183/1124] IB/usnic: fix wild pointer dereference in usnic_ib_qp_grp_dump_rows()
Date: Wed, 16 Dec 2026 15:38:44 +0100
Message-ID: <20261216145347.136444320@linuxfoundation.org>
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
index a7327c7a74657..6f6aaea06edea 100644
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



