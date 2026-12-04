Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796380234;
	b=D45k67r3skQ0RFZSzYozAyiGiQ2v0GxUSP4+igh2i9acl4wDMcMkxBUnNJ8r5p1HgF8+
	 J469rgBb1RtNw7THJW+ApTlMBdrH1k74Sulk0FBGsszE32RRIgzfe/Aeg3bob+jIdawu+
	 D0P0lFnYhKlaDaTfusHaxj90mW8fNe/d9IM4EoCThbeCOJnP3nd4A4LMFaChDr/L4i6Fb
	 sNxcJXpTvwzW7CHqFxPuUlTWGdoWlqS4CpFeCO7kO1WXdAdXi2X5DyKssexmKR7dKvKg5
	 Zi7DUMghKVp26TNa4Z0z/xcbrGcJT4+VdW8PBmhr4vxwyCrGLWaK7wIASGCz5Q6nYKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796380234;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=qOMQbUnXfgXA5+31rPtLrpUn2cPqkkxNi6UApGz9R4Q=;
	b=QHLn01SB37Rq3D/D9qRWsysiV0ltb3s7SFDiDd1I37xqqxG7FP0aEUzpLYtcJVuqcFeW
	 KxylFSUis5guzomhM1H6eyGKbSP5vkvL++UxHimA7g+iTCuGQ8EyX0Nua0RUXyqbEZNgS
	 g3yhzWAcMpGlIxHBSHNvRjq+Kc3XaZ/eywqQ1LBVK5+uFLPZ/jL8WQuYGd5rZ+04KY6AB
	 46R0KsoIu5zAtjXRIP5obqyEhTIrNIqpWervnqD4KClkI3La1QPOTlDyy/sXg1Wne28Uh
	 3QyZBqaQXgJA4LJclK4bsxfvYvT8MihxjsKsqcMZX+m4OGl3o+1AMR/GDctMiCPBDfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=L2wP233Y;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9BBA2606A322;
	Fri,  4 Dec 2026 10:30:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=L2wP233Y
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1BADB1F00897;
	Fri,  4 Dec 2026 10:30:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796380234;
	bh=qOMQbUnXfgXA5+31rPtLrpUn2cPqkkxNi6UApGz9R4Q=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=L2wP233YiGW/ODdbWRrFGnFYn4VqnByFxzulD8vO2bNz7/BXHOE5Ec9MtLy6N9CmK
	 JRY6hxvj3kQxmeCYpCG56cs8ir0lkec/nu+w8iMiPA3QP1gJFXGwyz2z1RhetpclO+
	 LIucJq/FpktUZjA6AvhW/GkELKUDo17KicUIlySw=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Uri Dar <udar@nvidia.com>,
	Shay Drory <shayd@nvidia.com>,
	Mark Bloch <mbloch@nvidia.com>,
	Tariq Toukan <tariqt@nvidia.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 186/742] net/mlx5: E-Switch, skip vport change work for disabled vports
Date: Fri,  4 Dec 2026 19:00:50 +0900
Message-ID: <20261204100640.021520016@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100635.034361255@linuxfoundation.org>
References: <20261204100635.034361255@linuxfoundation.org>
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

From: Uri Dar <udar@nvidia.com>

[ Upstream commit 890f23ba87a7ca1aba97c8320770a686e3b689fb ]

A vport change work can still be pending when its vport is disabled.
For an SF, the vport is then freed in FW and the work's query fails
with syndrome 0x29d722. A disabled vport has nothing to sync, so skip
the work.

Fixes: d970812b91d0 ("net/mlx5: E-switch, Add eswitch helpers for SF vport")
Signed-off-by: Uri Dar <udar@nvidia.com>
Reviewed-by: Shay Drory <shayd@nvidia.com>
Reviewed-by: Mark Bloch <mbloch@nvidia.com>
Signed-off-by: Tariq Toukan <tariqt@nvidia.com>
Link: https://patch.msgid.link/20261118165155.1946097-1-tariqt@nvidia.com
Signed-off-by: Jakub Kicinski <kuba@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/net/ethernet/mellanox/mlx5/core/eswitch.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/mellanox/mlx5/core/eswitch.c b/drivers/net/ethernet/mellanox/mlx5/core/eswitch.c
index 07bea6b0e3d68..c9f057b9f6a95 100644
--- a/drivers/net/ethernet/mellanox/mlx5/core/eswitch.c
+++ b/drivers/net/ethernet/mellanox/mlx5/core/eswitch.c
@@ -758,7 +758,8 @@ static void esw_vport_change_handler(struct work_struct *work)
 	struct mlx5_eswitch *esw = vport->dev->priv.eswitch;
 
 	mutex_lock(&esw->state_lock);
-	esw_vport_change_handle_locked(vport);
+	if (vport->enabled)
+		esw_vport_change_handle_locked(vport);
 	mutex_unlock(&esw->state_lock);
 }
 
-- 
2.53.0



