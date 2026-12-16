Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797441032;
	b=IIyoGcpQ+Ko21p5lZ3uFznwnTzfZ3SbFB9LzMCJABqKhMHkPw3jCdDk/3R1UYkjfsyZA
	 kqxkWgNUsWEUjjUYGXo4wi7mYMo4mFFw1qRSr63CS2q05S9FqBrpoT/MLVYH9cMgJcIDW
	 Ak8CX1r9C9xyDJFNx3G1GrYZVoNN3nI5LlKhz5ZY+0zZJ+5c+dpOVQG9CZXL8clcbqFQH
	 6VwKrsyRGsTraNzTqDi4yjo8Pyd1qTkxegClitcHMjhCoWfDixAt8ID0WLbG4tNzySJlF
	 dh4SygjdDYhGYHWaT8/cae/ijntW7mx53EwhDDy5Gj+flllG/oQ8ze5SuAtO0g6gx3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797441032;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=fZk8RBdfiDLioqzwYxhzhpHyTGUhChq/oNiqGu0M7LE=;
	b=hD+lGBKalHdHCLJQZXCHOhZOqXVRysJs5HhX1+5VdNz4GmKC5KdTHWdVPZdjvU+UScqB
	 58a8HW/wK+V6JOLp7WodfsLT3xOCkTHFng7SmyQvJCwLbQ3WfiTtQWtTc7oNOnSnON/Va
	 PqdIiu1fFLSivF1RFJGffV7bocE6S86yvGtcnrBsU6SVkRyV3f0icu97zAp4zUSPKDt7W
	 NIVqzx11QNExadvkNs7cXGHSNlLWffIQZZd9WQPhodWz/0bAzf+fkVR/d3s8k3i1XR99n
	 1pMpM8Ut9UaeoStt0S+RSoA8LepmylJ5TVpXSB58f+YFBh7purMwqTrUmNLc5zwjHag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=VFsSoJx6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F323A606A32C;
	Wed, 16 Dec 2026 17:10:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=VFsSoJx6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 56DE11F00936;
	Wed, 16 Dec 2026 17:10:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797441031;
	bh=fZk8RBdfiDLioqzwYxhzhpHyTGUhChq/oNiqGu0M7LE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=VFsSoJx67v8GavZGTlsitTVgWtgKsROQElsg8PJOsqBZtLhxm6x/crP9OPnkY4tTG
	 ciKjUs6Dmfm2UH+F80FIkTN8qzxmSfLvtOnMcweh4bo173TmgOoX9yHHG/WGZEDM47
	 l1BrS9vMjHyLN6UW5DWllkYgyXGmtasUP9/jKd1I=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Shay Drory <shayd@nvidia.com>,
	Mark Bloch <mbloch@nvidia.com>,
	Akiva Goldberger <agoldberger@nvidia.com>,
	Tariq Toukan <tariqt@nvidia.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 280/747] net/mlx5: IFC, enlarge active_port field to support 8 port LAG
Date: Wed, 16 Dec 2026 15:45:50 +0100
Message-ID: <20261216145313.474368814@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145305.510565757@linuxfoundation.org>
References: <20261216145305.510565757@linuxfoundation.org>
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

From: Shay Drory <shayd@nvidia.com>

[ Upstream commit a2239d5dbbda3a61b6323df8836f605921a29f7f ]

active_port is a bitmask with a bit per LAG port. The cited commit
enabled 8 port LAG, but active_port remained 4 bits wide.

Enlarge active_port to 8 bits, as defined in the PRM.

Fixes: e0e6adfe8c20 ("net/mlx5: Enable 8 ports LAG")
Signed-off-by: Shay Drory <shayd@nvidia.com>
Reviewed-by: Mark Bloch <mbloch@nvidia.com>
Reviewed-by: Akiva Goldberger <agoldberger@nvidia.com>
Signed-off-by: Tariq Toukan <tariqt@nvidia.com>
Link: https://patch.msgid.link/20261112182940.3655773-1-tariqt@nvidia.com
Signed-off-by: Jakub Kicinski <kuba@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 include/linux/mlx5/mlx5_ifc.h | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/include/linux/mlx5/mlx5_ifc.h b/include/linux/mlx5/mlx5_ifc.h
index c0864fa3883b8..0f8da3202f340 100644
--- a/include/linux/mlx5/mlx5_ifc.h
+++ b/include/linux/mlx5/mlx5_ifc.h
@@ -11850,8 +11850,8 @@ struct mlx5_ifc_lagc_bits {
 	u8         reserved_at_18[0x5];
 	u8         lag_state[0x3];
 
-	u8         reserved_at_20[0xc];
-	u8         active_port[0x4];
+	u8         reserved_at_20[0x8];
+	u8         active_port[0x8];
 	u8         reserved_at_30[0x4];
 	u8         tx_remap_affinity_2[0x4];
 	u8         reserved_at_38[0x4];
-- 
2.53.0



