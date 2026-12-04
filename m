Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796380322;
	b=d5ohluC/q9qg/9uiE3zsPzYEmXwJVaIniTMeR1aoGslnQgHzNATI5MZ96jMDYqBmn6p+
	 MTHRPPLNAElqn7asyfOHgk+9+ujJ1L0LBnwQ6Kth3GnRq8tGBl7cCJDAL2JJdnuBa2K67
	 IoZmscT/7GINZmo5iqQxvloPP79kVT5Qail8NkGYVo39TxXUXc8pwxJ/AhFfr83Hy3v8M
	 uaTQqbtTe4u3ZtfMyakJMbKPmo7JNE13wgwF9cNGuAKJYHc6PbsVuTYb7LAR9wLl9eHkm
	 qqOoUTeTYJCsAg7MD4UXEHXLFW7R6F3m+VHjLlvLa5Lvh99OJBo0rh7mwQ6k+B585Ng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796380322;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=8UVbrnFNHFcCz9pkB78AtvERBqkXoyGK6umrVXywxqg=;
	b=yZkqv3aAO2kpLK+GkKkcgCICWxE6j/Avl5KB9DEFPd9fz1aJQhXXGaEE2OmkpirwFXrS
	 9i5NYm34BXFmrOTAYkRiJxPbPBvB8zFcZmFzsTNjnYKjXcyDyvZV4d0qhdYa8YVHeHC9W
	 kVRHhv8FkUb8SZUNh5DviimLTqDAKFzLR1/JWE9iB7ZblHonLZTaa9sEdMoM68PYcVaH2
	 jR3kmxbOS9D0EP/w42YTTf1RIGUnTqhQ8PeeGQazUq+fEH3cTVS1j0w1IOb35dwB7IGFo
	 1j4BGRpVAOSJ0HgjbXZT/pRrxoeBXmXDNItyEQt7cVYtSh664A1WWSLJzPTXY+MV0SQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=bebsXaso;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0623606A322;
	Fri,  4 Dec 2026 10:32:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=bebsXaso
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5818D1F00897;
	Fri,  4 Dec 2026 10:32:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796380321;
	bh=8UVbrnFNHFcCz9pkB78AtvERBqkXoyGK6umrVXywxqg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=bebsXasoS+7Zt9ixcTBaht+T3DNocwVLByl9kFLfc4US9+8bWOXdM22TU8qhh1KjR
	 2PJ+/ot9RrSkdn9YstaQfRW9rwpbiOt2VRwpatwhkoDGaZo2FmmgsGgFPPrsq323OI
	 AHTNatRrFhgqTZ2vnS5AJ3ja64H2VLQJK2hFaElI=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Peter Wang <peter.wang@mediatek.com>,
	Xiangwu Lai <laixiangwu@cmss.chinamobile.com>,
	"Martin K. Petersen (Oracle)" <mkp@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 182/742] scsi: ufs-mediatek: Restore the M-PHY power state when va09 disable fails
Date: Fri,  4 Dec 2026 19:00:46 +0900
Message-ID: <20261204100639.915928223@linuxfoundation.org>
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

From: Xiangwu Lai <laixiangwu@cmss.chinamobile.com>

[ Upstream commit 71b5da0b45fb83b590f1ec3df5361c7754b0e113 ]

In ufs_mtk_mphy_power_on(), the power-off path tears the M-PHY down in two
steps before regulator_disable() is called: phy_power_off() puts the PHY
PLL and its clocks down, and ufs_mtk_va09_pwr_ctrl() asks the firmware to
drop the VA09 supply.  If regulator_disable() then fails, the M-PHY stays
physically off while host->mphy_powered_on is left set, so the next
power-on attempt bails out through the !(on ^ host->mphy_powered_on) check
and never powers the M-PHY back up, leaving the UFS host with an unpowered
PHY (I/O timeouts, controller lockups).

Simply forcing mphy_powered_on to false would trade this for two more
problems.  First, the regulator core drops the consumer enable count only
after a successful disable, so the count stays at 1, the next power-on
raises it to 2 and it never returns to zero: va09 is then never physically
disabled and the devm-acquired regulator would hit WARN_ON(enable_count)
again on release.  Second, when the power-off fails during
ufs_mtk_suspend(), the error recovery in __ufshcd_wl_suspend() runs
ufshcd_host_reset_and_restore() without powering the M-PHY back on, which
would run against an unpowered PHY.  (Both points were raised by the
Sashiko AI review of v2.)

Since the va09 regulator stays enabled when its disable fails, restore the
M-PHY power state instead: power the PHY back on through
ufs_mtk_va09_pwr_ctrl() and phy_power_on() and leave mphy_powered_on set.
The next power-off attempt then retries the full sequence and the enable
count stays balanced.

Found by code inspection while reviewing the va09 error paths of the
driver; the failure has not been observed on real hardware.

Suggested-by: Peter Wang <peter.wang@mediatek.com>
Link: https://lore.kernel.org/r/sashiko-outbox-220026@kernel.org
Fixes: cf137b3ea49a ("scsi: ufs-mediatek: Support VA09 regulator operations")
Signed-off-by: Xiangwu Lai <laixiangwu@cmss.chinamobile.com>
Reviewed-by: Peter Wang <peter.wang@mediatek.com>
Link: https://patch.msgid.link/20261119071611.117-3-laixiangwu@cmss.chinamobile.com
Signed-off-by: Martin K. Petersen (Oracle) <mkp@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/ufs/host/ufs-mediatek.c | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/drivers/ufs/host/ufs-mediatek.c b/drivers/ufs/host/ufs-mediatek.c
index 1a854a706c9ba..4f5a396dd795f 100644
--- a/drivers/ufs/host/ufs-mediatek.c
+++ b/drivers/ufs/host/ufs-mediatek.c
@@ -541,6 +541,16 @@ static int ufs_mtk_mphy_power_on(struct ufs_hba *hba, bool on)
 		if (ufs_mtk_is_va09_supported(hba)) {
 			ufs_mtk_va09_pwr_ctrl(res, 0);
 			ret = regulator_disable(host->reg_va09);
+			if (ret) {
+				/*
+				 * The va09 regulator stays enabled, so
+				 * bring the M-PHY back up to keep the
+				 * software state in sync with the
+				 * hardware.
+				 */
+				ufs_mtk_va09_pwr_ctrl(res, 1);
+				phy_power_on(mphy);
+			}
 		}
 	}
 out:
-- 
2.53.0



