Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796910963;
	b=KQn1f8Ve9x+brITBgSOC3R+sUsYEGofJ+tpIDzXIpO7qB8kLzOp+ZH8zzZhxr/Ubk2Xc
	 7ECJyX86LsSx8E/MI/ASbDBOMJYckNIB1A9PL+RtSfRxzldaYyAjQP4cdUpi2peOAzC7s
	 EFqLDHt68AEXeKpR4dWByUsQlpjdj8bOCD64rzIGaR27CcVc6i9Tf3FlTER3hHLBkYOcB
	 83ZFyskmdlvqs40DXP4XHyizTwutzHOX0UxLI4hPRVqqeobj2OlMhNkuKvKWywAAxk0cE
	 lJPdkr9O42OS7TUzBBhmdMq9mBvJ+2RmGlo2ta2nGbD8HyI9rwNREM7SU9OH9Hj5m6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796910963;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=5hc2xAzvNE5bMZ7J0w0aXj9F1PUCvmiZuAyl3jE6pqk=;
	b=Vc/h1FSMR/dShzhERoC9UYqgOpEk30/BiRYdMVq6WBP5K16K7GKv6KV0NkErgMwL5K6N
	 tWkBm20W440klv6gaN7g42TFVSBlqueAfgTkLG2aVz/uDPi1bI2T/V5Dr+Cfvc7+YdOQH
	 Zzq1LbzI0ln2EqSGjQwI/ib7gZD9Vx6mrfbUQpWXUiSFhGj3b1gTxSZ52lsCN8OhCf4AK
	 J5mLoMGmvYrG+yjr1cuI34N1r22BYj0jAB5pSNSpw8R1C5vOllmVrmi+/DA70F6VBJnYE
	 +FH7sV/3edWADRFEdLaCUVKUByRMV4azFte2oU4vrXixmkc7srodohnvhblm3alyQEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=YJdpSSzQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3FD6606A32D;
	Thu, 10 Dec 2026 13:56:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=YJdpSSzQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 223991F0092B;
	Thu, 10 Dec 2026 13:56:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796910963;
	bh=5hc2xAzvNE5bMZ7J0w0aXj9F1PUCvmiZuAyl3jE6pqk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=YJdpSSzQJJp38+9zd8i11jrwmyhsrDEd5llH+8w7A/luzq1DRPqlsM9KOC5lTFnN0
	 bQRqEoi/2x1Ipu+R63q3ntGow/KxJAcrIBmy8nR5SEFyTh1B7qMXNkU1m3yQhkjNLA
	 HHlz5mmklxRNC6Y605HkgHYQfGlNpY5/8jPOclY4=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Tariq Toukan <tariqt@nvidia.com>,
	Jianbo Liu <jianbol@nvidia.com>,
	Willem de Bruijn <willemb@google.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 300/509] net/mlx5e: TC, Fix parse_attr leak on branch attr alloc failure
Date: Thu, 10 Dec 2026 14:37:27 +0100
Message-ID: <20261210134031.304365285@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134023.226654407@linuxfoundation.org>
References: <20261210134023.226654407@linuxfoundation.org>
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
index 38dbda82c7496..ec38f15e17ea1 100644
--- a/drivers/net/ethernet/mellanox/mlx5/core/en_tc.c
+++ b/drivers/net/ethernet/mellanox/mlx5/core/en_tc.c
@@ -3915,7 +3915,8 @@ alloc_branch_attr(struct mlx5e_tc_flow *flow,
 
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



