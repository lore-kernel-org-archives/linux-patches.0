Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796915963;
	b=YWr7Nmhb3FW/QMFsRRqUchp8n6LRJxP0DiwT3M8ph+/2sUGZ/lE1u6U2u+r6QnWcqduP
	 /v68QS7rMmNmm8lHWEKqWEFcK2G+aF/ueMgZQvh188NDVM3uRuu5SZFPo+i+IbUozbgwM
	 gOMFwBdP4tNYpi1S6xo19bwm7wUdgolBz98w9utCDx29wRfINwCAlmRZD6lipcG/SCwN1
	 x6+kCssgrff+VMOYw1EKCb42c4mvsWl2huDRc0c5CjzyOop3yydIgqBew1xUgVO61rpjJ
	 RLhOHmJFzPSazFifjoctpAQMyUPq/8O1xYBj2DhgKb0iZfdglxYYaT8GrTG8razURqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796915963;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Vdp8/HibusQkheALVhVtq9GfAY4TPIWAv8FhgnG8J0M=;
	b=fQ0ObC9nVAGhR0eiFmJkXzcCs+kZwzNSyYmCEJlOr4qwmJiFu3g8ajy/jBg2skH+E6CX
	 zVKldI5KZJIp6uVVyyvUHBrtdIGnwsTGNnO1+QD9w6u4bA49JVttrq+JKBh56dTEy/bTs
	 +Quptu3kuiWGxoJ1LG4V1Wqy8uJmFw0Q9UD6W/K1RDcALbcvE3ik4jmjXtId/BHPIqlQW
	 cFb/WV1UdBS8mf/rEJh8MOmPKCNIJEDNfbaszR0OcYHKUG+26tqfxGy5Xg/doLOMiDvSH
	 ClOGlfgIg1X+nVIT6uwak+gTESMSXXSULQgFziyKb7ZI+s9VRTWfxSAvo5PucmTRHrw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=zDU5aZRH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35E37606A31D;
	Thu, 10 Dec 2026 15:19:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=zDU5aZRH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 89C771F0092B;
	Thu, 10 Dec 2026 15:19:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796915963;
	bh=Vdp8/HibusQkheALVhVtq9GfAY4TPIWAv8FhgnG8J0M=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=zDU5aZRHCbl07Q5Yc3BRNcAFLsGs49MnmiNfEZjvJEr75q5S/JJPaSI/ahlr55Zw8
	 O9M4Gpvf57de9aNI6mAb6ythAhHoTxuRUQ4T2lTJpZZCeHIAS1oHlBlNvNVJcLI2eJ
	 ZdYoy57b40yth5ctEx3W/pGwLwJI0+JKpAnuwb7M=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Tariq Toukan <tariqt@nvidia.com>,
	Jianbo Liu <jianbol@nvidia.com>,
	Willem de Bruijn <willemb@google.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 213/502] net/mlx5e: TC, Fix parse_attr leak on branch attr alloc failure
Date: Thu, 10 Dec 2026 14:36:01 +0100
Message-ID: <20261210134028.864525645@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134023.102649807@linuxfoundation.org>
References: <20261210134023.102649807@linuxfoundation.org>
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
index 4953f7883407c..4a2a92d6b728c 100644
--- a/drivers/net/ethernet/mellanox/mlx5/core/en_tc.c
+++ b/drivers/net/ethernet/mellanox/mlx5/core/en_tc.c
@@ -3803,7 +3803,8 @@ alloc_branch_attr(struct mlx5e_tc_flow *flow,
 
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



