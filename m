Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796382033;
	b=1LlZpgIvW9/eOxRYhMXbytSbvS7t1TA/YgMVYyx+yfh98dGRxbRzSgFF4u6F/F/HtIy0
	 s9pVf49jVJLBIxqi5yS3HvWKLoOs+Y0iL0CX4DnVT6MPvmX0PPLc13q1wSOB/0FoZGUne
	 47vKHe9UERuVao4z7z+4/L7zULMowqCF/yc1bjK8n+75+qSTdLUIP4+W2x79Vq9KKfyCM
	 b+uo6TcfY3BHhaw+fQ+UWEifAkjh77i4tNfPB1TdnlQX1CgXsrXXIRdKt/BjGzOsuI4h/
	 d7M1yLO6a1FX42MAeONy6Ds5u3TOCyeyjhQh9oXtxQEdUhw81N/zkl8YwMz0B5Z8sqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796382033;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=FvtrC20dHszJ/4vfvqwQiN3hboz3Zg2vvlxAvAjpsVA=;
	b=EWlncjZsUohUY9/00IV/o4nRJ33YEYQQ0Q+fKZYnq5a9eyeiro4SI9qMM1SxM3gPCZRy
	 Sf1PDrbUWGICaIzH7Qt1QLMl7faPrkrgwrcVvGOLUDtJYoxCmyvJpR1WyCTm7sAn6K3TC
	 +IzRtUknDP+WpNv8nKlGGWG1a7nlTpuVunxxWW1HPkThoRr369htRBHkRBCSiBsoCGBSG
	 hCCURKNJBjCtQVRtVUFCqaM8Pm3cLBxzjEqoMLEHWc2XHVdZM1GDj/2BetkW7c8H86SUl
	 tMFnVd+6iNoB2wq7Vd63xjseCi53gguue8HcYUsMgAwH/SvZ29qDcTw4brbCDTFhA8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=fGdR0DVW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6BC5606A330;
	Fri,  4 Dec 2026 11:00:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=fGdR0DVW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 01A211F00931;
	Fri,  4 Dec 2026 11:00:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796382033;
	bh=FvtrC20dHszJ/4vfvqwQiN3hboz3Zg2vvlxAvAjpsVA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=fGdR0DVWMsUxClDv+E8zeMkpJOP96SDgXyiOxAXyqaJWE/5AiqhF7SKo9drJZlUEH
	 qUv+FBJArSHpRX2hw6r3+0NgEksjgwoH18wxz5YqTiTgjIHIyWv5NDQoCBZxrXd5M1
	 zuIS1cATxfW3WRCfBLyZ/AT+kZ7PaIt20PHC1m58=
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
Subject: [PATCH 6.18 228/703] net/mlx5: E-Switch, skip vport change work for disabled vports
Date: Fri,  4 Dec 2026 19:02:07 +0900
Message-ID: <20261204100633.891596704@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100627.522266145@linuxfoundation.org>
References: <20261204100627.522266145@linuxfoundation.org>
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
index 19d203b049512..004c3c217cc52 100644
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



