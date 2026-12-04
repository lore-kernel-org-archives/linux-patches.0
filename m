Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796384541;
	b=FhXwc3AuCzKqrj7nT2/ejxi0PzcMUtknXOlvMiwe67Yp+PLDsr+nVDg113eIWTil1tMD
	 P+q/dfvugiNBRy+NO2yu86eNqJqLT3Cis0Kz7QvWIQ/eWXL5V+Tn2LXD1iD24wkacnDHn
	 KdAarr+uW3D1LNKpoHGkVCKe4Fysgl9ZotFwyduOiklvykG5GtSH3ZaZdgt7cHSdpZFJx
	 5wrmQsXcxU5bTYy2DJ2lTDY2OFCh4wPogHVyPiV6BxNbi3TsYdoKxx+/BfQNvD+mEThlt
	 0ChoxLI/BxkQZNkpKz7m2rReYSukP5+IJY4bCcmuOMiCosA2V9yfI0RO96bwQW1tjyQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796384541;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=VAiLJluI9OXTxdEfsVXuS0Ov4SLUEoxI95HNuw0fqd4=;
	b=l8rYfsBMrKw8noBVeUDfO+Uk50fRLvMYflx8RiU9Tzz6IrN9BxLsHp3zsZvXKtNoIati
	 4guiXn+NY0jfoHfefoq+ZRNvUMC4KqTMyf1O5ytdJrQ/0X0meOEK5y7bC2CZf8U++a9ji
	 UvjrYGBSWOTc8daFTw1LevaLxxeCd1JiMGmUbOBsq72xSYrmzlrZw1d4W0CnzoKX8738e
	 5hz9M7Tm+cJ2edPLbGLSxhSakoppXTRv59v2FOvCg3BoIPMSww8/UrGdPXrtnY8hLIbDB
	 Ow6orA9OHMfmGSBTqfvPInQuYzvr4Evd3MgFYGv0I8LWfGrFUcqIRUqYxTMOPPc8Cdw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=psczqac+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C4D8606A32C;
	Fri,  4 Dec 2026 11:42:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=psczqac+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DF3C01F000C2;
	Fri,  4 Dec 2026 11:42:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796384540;
	bh=VAiLJluI9OXTxdEfsVXuS0Ov4SLUEoxI95HNuw0fqd4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=psczqac++RoxMh5TAoH1N7V66CZC/8O0SQCP5BLsD253Bd8xIs4hoxJKkd2/JFYqY
	 UpyHg7lmHfZ53I29Ehiu2S0NOfdOXmoTu43TuXteZXEZXB3U0ylirhvSjfFA82Mxq2
	 wc5V7elNgeYYzpUWIjjVK95cZwpNYrppi9vKVNP0=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Thomas Fourier <fourier.thomas@gmail.com>,
	Tariq Toukan <tariqt@nvidia.com>,
	Dave Miller <davem@davem-thinkpadp1gen8.ibmlond.csb>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 0191/1167] net/mlx5e: TC, Fix double free of branch in failure
Date: Fri,  4 Dec 2026 18:53:38 +0900
Message-ID: <20261204100707.037912824@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100702.047403948@linuxfoundation.org>
References: <20261204100702.047403948@linuxfoundation.org>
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

From: Thomas Fourier <fourier.thomas@gmail.com>

[ Upstream commit 31f9b43a3bb3d2201eadd147440252d0912dab21 ]

When allocating the false branch fails in parse_branch_ctrl(), the
already allocated true branch is freed but attr->branch_true is left
pointing to it. The caller parse_tc_actions() fails the flow, and
free_flow_post_acts(), mlx5_free_flow_attr_actions() which calls again
free_branch_attr() on attr->branch_true.

Clear the pointer after freeing it.

This bug is theoretical and was compile tested only.

Fixes: f86488cb4685 ("net/mlx5e: TC, initialize branch flow attributes")
Signed-off-by: Thomas Fourier <fourier.thomas@gmail.com>
Reviewed-by: Tariq Toukan <tariqt@nvidia.com>
Tested-by: Tariq Toukan <tariqt@nvidia.com>
Signed-off-by: Dave Miller <davem@davem-thinkpadp1gen8.ibmlond.csb>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/net/ethernet/mellanox/mlx5/core/en_tc.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/net/ethernet/mellanox/mlx5/core/en_tc.c b/drivers/net/ethernet/mellanox/mlx5/core/en_tc.c
index 8c52bbeabb7e0..00e269b2bc86a 100644
--- a/drivers/net/ethernet/mellanox/mlx5/core/en_tc.c
+++ b/drivers/net/ethernet/mellanox/mlx5/core/en_tc.c
@@ -3893,6 +3893,7 @@ parse_branch_ctrl(struct flow_action_entry *act, struct mlx5e_tc_act *tc_act,
 
 err_branch_false:
 	free_branch_attr(flow, attr->branch_true);
+	attr->branch_true = NULL;
 out_err:
 	return err;
 }
-- 
2.53.0



