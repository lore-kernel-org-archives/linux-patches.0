Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796912438;
	b=OTpfxX2PKO7QlOwMWs88aE5lmlJFg4Og+JzDj8PCr81C7U1XOS0U7X8HsyjGL0UcQwQO
	 GInJLcc1WN3iJPI+PvEZEJ7MbpO34eoZx3m7MS6Bat3fS9m0xtosyZ3dSu4s8qK7HWApT
	 ITMI0NG9/Moi53HGVjePwzHEcpI7nJb57JGZqE1EuM81I5cabHzWdEWAryjJ1Dnd2T5oO
	 Ctqztn1k5bUShQjzu328xv5y1YOpGuOWH64HYVpwDRlxKL+SENJQVY8Lcxc9Oemwnq8zB
	 7TTAID+aVONegMrxOudIt1qR/sJlEmubfIxRqcBo8VLPkCqoP1SGQG2U2jjOqafkJsQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796912438;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=g5nY3YrVBOjdM4m3x1H4CbZog0kHmXIq96pbhRgx8Vw=;
	b=KuTQtwQTSVI3vGLgECAGlew5i76M55cePt4YcoFI/soRY8qN3GMzjgsqD8xCMOTKxjKh
	 U5B32c9iYAUXTGhC4WyWTt74Tjn2FBy0yjQZGfkRu/q/uHPvmo6XmkN+nEVryhP88uCxp
	 yiTKHppGKO8YUQMsAT1RG7RoN4PPI78tuPpUxUdVbEtubtjaDjCNX8Ng/LXLt13qB21z4
	 0fLcx9GlmqJ3YRUkHBkOKyWc4R0hAAYpZRqcxft6mrRm71X71iFlEDtK6mzy2EM5SD00w
	 1N1prd77R3jgUcemN0+isIHUMDQip8XBEvm6EpPCIUDj3Mh/v9fKq5FB7JP+IWPtTcA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=kVvIMyiy;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 873C9606A31A;
	Thu, 10 Dec 2026 14:20:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=kVvIMyiy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A0EDD1F00A11;
	Thu, 10 Dec 2026 14:20:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796912438;
	bh=g5nY3YrVBOjdM4m3x1H4CbZog0kHmXIq96pbhRgx8Vw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=kVvIMyiy5kwu0efOK7W4BOF/oTRFHJWPpKnK4l/qoEBn4/YA1BuPYOifggfkAn0oc
	 zT0DdrNsvgqUWDEKlN1lycUpM+LFWq7nUZ8jq3cSA2aIqV3ClL8T49XfgAeP1vYDIF
	 I1e3UAFkTcrqBv8AWUMNiKg7VUpgw8uSYTCiWRLs=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Tariq Toukan <tariqt@nvidia.com>,
	Jianbo Liu <jianbol@nvidia.com>,
	Willem de Bruijn <willemb@google.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 266/588] net/mlx5e: TC, Fix parse_attr leak on branch attr alloc failure
Date: Thu, 10 Dec 2026 14:35:38 +0100
Message-ID: <20261210134038.939537660@linuxfoundation.org>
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
index 9308fb8da7d71..948b1bc6b33a8 100644
--- a/drivers/net/ethernet/mellanox/mlx5/core/en_tc.c
+++ b/drivers/net/ethernet/mellanox/mlx5/core/en_tc.c
@@ -3923,7 +3923,8 @@ alloc_branch_attr(struct mlx5e_tc_flow *flow,
 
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



