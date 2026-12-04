Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796384705;
	b=TegQAcIo2VlyXfnLccVoIcu6wwqXayCqen3y9qznSGMAekBuMJXB5BTlp1AJa7OWPvqW
	 Pfa5rmmbA2L1MdxALZWEkpXSC0+jwf1Y/Hc5N56IYLySlZlLk0heftzi4lNizOVdrDH5B
	 WYxKQbVpAIjMvHQI8vwWRdYeW+si7LGiFD0Mm/PNfUSFCLWsH09DYtF8TkZlXsY+gJTXc
	 5UeA40yzlj+7MfJSePs2Bxb/W0s3l4Hfkm1TRiAdry8Q9jZcUMFg+M4BvOZphO5B8tTIp
	 tNrwU2CWblJm5SKir7xAujN/jWZpIXaas0Vi4dL+5U+0FIxNdgJ4zXBrpnxOPWPO4tg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796384705;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=+Fx7FDB7z75Eg8WCMnNoxJsx26Qc0oqdglwoFM3qTCk=;
	b=Sa7YMoEq50OuUjVUnbbFwOYtm94iev6C4wDKF/SKWEyNdg9rtszHh/WkW3hpnhdOH89O
	 e/dRvtQxnf1ogfGeinl+n2Wqngh7kVWQbw+W3GAfpOzU3++6NupL6v9RmU6KBE7GSbSjh
	 MbTSLu9I3gjcioU2BJdXzvYpJD5Q5E6CsEd2R+P0j8DaLjEOJGXJpVQ6CONLVZ/FTT960
	 jNm8J6p9/EKu8SpqZ73kO9H5NvUX8iyyBRblXO28QeGaAJwbuVivLw9ALjlF2wVcqb4go
	 dLFuYb4WoG3+fLL84AtCkL9n+Nk1axv6/CnkhPsEhEetXSk1F4CUQdtIDI1t0QkS4cQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=NdNevELs;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1E64606A322;
	Fri,  4 Dec 2026 11:45:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=NdNevELs
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2879C1F000CE;
	Fri,  4 Dec 2026 11:45:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796384705;
	bh=+Fx7FDB7z75Eg8WCMnNoxJsx26Qc0oqdglwoFM3qTCk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=NdNevELsYwiYP84weq/dFJX2lzWdBn2W9GfwNJNTkOrbBURU3abWB8Xng5x3mbkQE
	 6mO9Ga2q605g7vRfjv0P8XtVTmnDtUehSlPqRRWL2QPW4md4ds6VuTzn8jxAKE7yVn
	 q8Hw/7dSLU9PHpoo9vioeeHPPT9U3TFSYQmjbhYM=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Uri Dar <udar@nvidia.com>,
	Shay Drori <shayd@nvidia.com>,
	Tariq Toukan <tariqt@nvidia.com>,
	Daniel Machon <daniel.machon@microchip.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 0258/1167] net/mlx5: Lag, Return error when enabling MPESW without LAG support
Date: Fri,  4 Dec 2026 18:54:45 +0900
Message-ID: <20261204100708.784866689@linuxfoundation.org>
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

From: Uri Dar <udar@nvidia.com>

[ Upstream commit a532a7049ba23edeb2e16f7bb5929314f2e47ca0 ]

When firmware reports a function as not LAG capable (lag_master=0 or
num_lag_ports < 2), mlx5_lag_add_mdev() creates no LAG object for it.
Enabling multiport E-Switch on such a device returns 0 from
mlx5_lag_mpesw_queue_work(), so
"devlink dev param set ... esw_multiport value true" reports success
although nothing was enabled, and a following "devlink dev param show"
still reports false.

Return -EOPNOTSUPP instead. mlx5_lag_mpesw_disable() ignores the return
value, so disabling keeps its current behavior.

Fixes: a32327a3a02c ("net/mlx5: Lag, Control MultiPort E-Switch single FDB mode")
Signed-off-by: Uri Dar <udar@nvidia.com>
Reviewed-by: Shay Drori <shayd@nvidia.com>
Signed-off-by: Tariq Toukan <tariqt@nvidia.com>
Reviewed-by: Daniel Machon <daniel.machon@microchip.com>
Link: https://patch.msgid.link/20261110114350.2639891-1-tariqt@nvidia.com
Signed-off-by: Jakub Kicinski <kuba@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/net/ethernet/mellanox/mlx5/core/lag/mpesw.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/mellanox/mlx5/core/lag/mpesw.c b/drivers/net/ethernet/mellanox/mlx5/core/lag/mpesw.c
index 8a07fdf295056..7d7b0b83435ff 100644
--- a/drivers/net/ethernet/mellanox/mlx5/core/lag/mpesw.c
+++ b/drivers/net/ethernet/mellanox/mlx5/core/lag/mpesw.c
@@ -157,7 +157,7 @@ static int mlx5_lag_mpesw_queue_work(struct mlx5_core_dev *dev,
 	int err = 0;
 
 	if (!ldev)
-		return 0;
+		return -EOPNOTSUPP;
 
 	work = kzalloc(sizeof(*work), GFP_KERNEL);
 	if (!work)
-- 
2.53.0



