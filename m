Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797444805;
	b=u87hI/hUSF1XXIMu0f5Ct8u3qCUj1gnw5LXjelym/ljqKDnsTfFZ59ZuwOnns8smgNr1
	 BodIkwJeGUHg6S+FSFVCNqcyOt+hx+lby2EfXx2vNCThpNVv/xsFCis7EQJ+YBHF+oWvL
	 cYWyG50szVq4ZCTYZNeHb4mUfa1XEH8CJDnyGISfbrDq9NqdAV2ExjBQlmwHGr4Ej8Bwb
	 lLuZFvhitOw1ZziMDxfAtZlF4LOVtvsGJb2MkSOJKbDCX+9po0MJCuTx3k1KH+rJWh0G8
	 yuUWb4/8Y9e7U0dpBoBHdsU3hOwzQYHPG9paqy0GV+KlnXTo6cckJYejJ6wyFMIh+lA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797444805;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=mFS4Aa8Hjql+tWetR0DsEU/ST/ac15rPWPSptvs6S5s=;
	b=fx0UpgQwja2f8ZHdwG24YscyiFtDK7O0PN/lpJXfQ93fWjDpu/Kxa0FliLkNNlxGbFAR
	 zVcnObL6Ri2404ugtu//z12erbPLltwYVxTc1IVDKO9CWk/jAtilt7FPzf3Hi/38VI4YQ
	 N/h7Flt8xnhLZUk5M+dyx502KhGSh95Clgn0fq5i+I/3+PVReJc5VuOYWC+qyiwjsFSRF
	 zJODDd7oSeO2S27+Q644JVRpyiSPfj5JtJWT3Hlh+Ct5fP9+NqZAGjKxf2bXEcrGlaDTe
	 h57gOxODE7q8PMds7a55McWRQ5OXLnt0IPKdiNw9ON/rLsN1AGXxhCW5zp/4d2E76Fg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=lZABtlIh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79DC5606A336;
	Wed, 16 Dec 2026 18:13:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=lZABtlIh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CD03C1F00936;
	Wed, 16 Dec 2026 18:13:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797444805;
	bh=mFS4Aa8Hjql+tWetR0DsEU/ST/ac15rPWPSptvs6S5s=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=lZABtlIhWD9T7itswzfrPzrB9OaWGQL0uIv7KXWeKJFbisMySzl+jKMEyH4OxI/C/
	 2eyLUSt2MmOKzMeadaVcbC0XqaNlO0/7mi2iNpXLjau0zzmgzriXfD/4mNo1/9oT4o
	 wvEORHhP3o2PXfM02E2MhJ/nueRAIiBeUKP/oGUw=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Carolina Jubran <cjubran@nvidia.com>,
	Yael Chemla <ychemla@nvidia.com>,
	Cosmin Ratiu <cratiu@nvidia.com>,
	Tariq Toukan <tariqt@nvidia.com>,
	Kalesh AP <kalesh-anakkur.purayil@broadcom.com>,
	Paolo Abeni <pabeni@redhat.com>,
	Dickson Wu <dickson.wu@certik.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 236/540] net/mlx5e: Avoid WARN_ON when configuring MQPRIO with HTB offload enabled
Date: Wed, 16 Dec 2026 15:48:13 +0100
Message-ID: <20261216145252.785051383@linuxfoundation.org>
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

From: Carolina Jubran <cjubran@nvidia.com>

commit 689805dcc474c2accb5cffbbcea1c06ee4a54570 upstream.

When attempting to enable MQPRIO while HTB offload is already
configured, the driver currently returns `-EINVAL` and triggers a
`WARN_ON`, leading to an unnecessary call trace.

Update the code to handle this case more gracefully by returning
`-EOPNOTSUPP` instead, while also providing a helpful user message.

Signed-off-by: Carolina Jubran <cjubran@nvidia.com>
Reviewed-by: Yael Chemla <ychemla@nvidia.com>
Reviewed-by: Cosmin Ratiu <cratiu@nvidia.com>
Signed-off-by: Tariq Toukan <tariqt@nvidia.com>
Reviewed-by: Kalesh AP <kalesh-anakkur.purayil@broadcom.com>
Signed-off-by: Paolo Abeni <pabeni@redhat.com>
[ adapted to 6.1.y: pass extack from mqprio_init through the offload ]
Signed-off-by: Dickson Wu <dickson.wu@certik.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/net/ethernet/mellanox/mlx5/core/en_main.c | 7 +++++--
 include/net/pkt_cls.h                             | 1 +
 net/sched/sch_mqprio.c                            | 5 ++++-
 3 files changed, 10 insertions(+), 3 deletions(-)

diff --git a/drivers/net/ethernet/mellanox/mlx5/core/en_main.c b/drivers/net/ethernet/mellanox/mlx5/core/en_main.c
index 6ac4194cfa3dc..7629775e91c3b 100644
--- a/drivers/net/ethernet/mellanox/mlx5/core/en_main.c
+++ b/drivers/net/ethernet/mellanox/mlx5/core/en_main.c
@@ -3539,8 +3539,11 @@ static int mlx5e_setup_tc_mqprio(struct mlx5e_priv *priv,
 	/* MQPRIO is another toplevel qdisc that can't be attached
 	 * simultaneously with the offloaded HTB.
 	 */
-	if (WARN_ON(mlx5e_selq_is_htb_enabled(&priv->selq)))
-		return -EINVAL;
+	if (mlx5e_selq_is_htb_enabled(&priv->selq)) {
+		NL_SET_ERR_MSG_MOD(mqprio->extack,
+				   "MQPRIO cannot be configured when HTB offload is enabled.");
+		return -EOPNOTSUPP;
+	}
 
 	switch (mqprio->mode) {
 	case TC_MQPRIO_MODE_DCB:
diff --git a/include/net/pkt_cls.h b/include/net/pkt_cls.h
index 7ab833b41d05f..cda1cb775e2a5 100644
--- a/include/net/pkt_cls.h
+++ b/include/net/pkt_cls.h
@@ -834,6 +834,7 @@ struct tc_cls_bpf_offload {
 struct tc_mqprio_qopt_offload {
 	/* struct tc_mqprio_qopt must always be the first element */
 	struct tc_mqprio_qopt qopt;
+	struct netlink_ext_ack *extack;
 	u16 mode;
 	u16 shaper;
 	u32 flags;
diff --git a/net/sched/sch_mqprio.c b/net/sched/sch_mqprio.c
index b99e0fe0229cf..97be58109027b 100644
--- a/net/sched/sch_mqprio.c
+++ b/net/sched/sch_mqprio.c
@@ -283,7 +283,10 @@ static int mqprio_init(struct Qdisc *sch, struct nlattr *opt,
 	 * supplied and verified mapping
 	 */
 	if (qopt->hw) {
-		struct tc_mqprio_qopt_offload mqprio = {.qopt = *qopt};
+		struct tc_mqprio_qopt_offload mqprio = {
+			.qopt = *qopt,
+			.extack = extack,
+		};
 
 		switch (priv->mode) {
 		case TC_MQPRIO_MODE_DCB:
-- 
2.53.0



