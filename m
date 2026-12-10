Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796914552;
	b=YMJjRPVtdkSRJGuP+bjg/bDbDbTI19vft6KTRAAbCoDYoEt+B11WO0YSwI3Cgj8YjWZo
	 9sPiB+WKvlxrF504uzKJnWCHaRL03EJERoBjk/+NjCitqVwFhi4udEyhc5aMOp/E9vDXH
	 N2BrC8MzMzcQXSbvyeXy/0fUy8qrxd8XECLbNOqGx22cDl9cjKrc/gt0Mnoh+pBV7xd6k
	 8a0ntZUPGG//qXEoRh8v7U2YEs0pgIybJ4ZnnwSKV+w5pDp9oWzn6axL9k9xtmfgHmMLk
	 l9MzVuv+kd5zrNDR/ACHgmyEwgf2aT6FjFOvPW02mxZpgPRxwSUwgp9zx8ENXW2S7Fw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796914552;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=85vc7UNx5TMayvdxE82rfupsb5DlLsyj76j56h42ovE=;
	b=TZ1AEZ11ikGSyzCB5F4jPEbNBtWlGGF82eyNPhIshhVazydpPar0l0QGl1ig81AZ3Aaa
	 CavVSHk54d6evGpidVOk1+gvNnGk8et2zY6Nd6m2eBeAWQrrz1dM7Yh7TgZ1pSwwASuf6
	 IR2NKWK5xM/6yk9f3vzY4GieYEzMOFJB458exlDmMRi0HXfwRGoIJFyaGakJVh+5skZzV
	 RPaCuyjjnJJqCyLOED9nX42FmpQnNxcrP1cqtPbkdY4O78fu31IlwsXbZc9VgYoKByL/J
	 1Sq0iWuTH+jMPcGsCXACS4NqO9nys2gMemXHLlJGBY2TJYVQq5ODkzrCaTzfggau8EA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Sv3Mmuq9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0356A606A32D;
	Thu, 10 Dec 2026 14:55:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Sv3Mmuq9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 57E9E1F00A04;
	Thu, 10 Dec 2026 14:55:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796914551;
	bh=85vc7UNx5TMayvdxE82rfupsb5DlLsyj76j56h42ovE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Sv3Mmuq99EfwxPL9oqDyNI+gLn1xokzFSTMYTOMFYl54p+6sxx435TpsqJ3x8wtOk
	 VFwzgXIB2FbKb11aM55IWBMvf8t+g+9isLVYfX+KnWZTJncTiyWG3YrSuyYUFB7urt
	 ETfbGTMJkpaGfnsALV5PdK1arKwOLau7wiAn8rBw=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Tariq Toukan <tariqt@nvidia.com>,
	Jianbo Liu <jianbol@nvidia.com>,
	Willem de Bruijn <willemb@google.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 269/592] net/mlx5e: TC, Fix parse_attr leak on branch attr alloc failure
Date: Thu, 10 Dec 2026 14:35:40 +0100
Message-ID: <20261210134039.303322987@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134032.263532301@linuxfoundation.org>
References: <20261210134032.263532301@linuxfoundation.org>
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

6.12-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Tariq Toukan <tariqt@nvidia.com>

[ Upstream commit ce0791c3406eebf7e969c635da3b2feb30c302b5 ]

alloc_branch_attr() gets the branch attribute from
mlx5e_clone_flow_attr_for_post_act(), which also allocates its
parse_attr. When the branch action cannot be offloaded, the error path
frees the attribute but not its parse_attr, leaking it.

This happens, for example, when a police action's conform and exceed
actions are both jumps: the exceed action fails with "Cannot offload
flows with nested jumps".

Free the parse_attr too.

Found by LLM-assisted code inspection, while reviewing a fix for a
double free on the same error path.

Reproduced on ConnectX-6 Dx in switchdev mode, with kmemleak, by
failing 50 times to offload such a filter on the uplink representor:

  tc filter add dev $UPLINK ingress protocol ip flower skip_sw \
          dst_ip 192.0.2.2 action police rate 1mbit burst 20k \
          conform-exceed jump 1 / jump 1 action pass action drop

Without this patch, kmemleak reported 29 unreferenced 4096-byte
objects, all allocated by mlx5e_clone_flow_attr_for_post_act() from
alloc_branch_attr(). With it, kmemleak reported none.

Fixes: f86488cb4685 ("net/mlx5e: TC, initialize branch flow attributes")
Signed-off-by: Tariq Toukan <tariqt@nvidia.com>
Reviewed-by: Jianbo Liu <jianbol@nvidia.com>
Link: https://patch.msgid.link/20261126122316.599831-1-tariqt@nvidia.com
Signed-off-by: Willem de Bruijn <willemb@google.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/net/ethernet/mellanox/mlx5/core/en_tc.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/mellanox/mlx5/core/en_tc.c b/drivers/net/ethernet/mellanox/mlx5/core/en_tc.c
index 05a4d791d21b2..f1c7d12e11e0b 100644
--- a/drivers/net/ethernet/mellanox/mlx5/core/en_tc.c
+++ b/drivers/net/ethernet/mellanox/mlx5/core/en_tc.c
@@ -3919,7 +3919,8 @@ alloc_branch_attr(struct mlx5e_tc_flow *flow,
 
 	return err;
 out_err:
-	kfree(*cond_attr);
+	kvfree(attr->parse_attr);
+	kfree(attr);
 	*cond_attr = NULL;
 	return err;
 }
-- 
2.53.0



