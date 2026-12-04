Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796389037;
	b=aoXNSZN2wN6L4EV3N+TACXB5sSKSYXyDDIq7BtTl29uAg6wOkLT6NRzJKe66PDBuuZ9w
	 IG1sY6huOcD4t65SH+wCocyrSTYnpSZpbIkrA6eNRzynRHjc3D1gqObuL6BotY726Tg8A
	 SbtUed+I0Oszb4xyE+1vs0FbTIN1UufUqJ0X0rAqBZjLr76vXcuC2y0hkANSF9Gm8z5Oy
	 463FgdkacZxul5/d1efRTzRGSEFxkN47y3UuLWJWQL2OuluRR/Tfq3na9+vVFT8VRZzi/
	 GIlwAaxgOAAsBOOuTyV6RdYTOFpFawUdQ/8/mT1oCTiGMXCVI8pzTZ92UXEeK0441FA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796389037;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=xdD0yjMbrP6U/5ni4VTkC9tg+8fGc7ORvKaKPwC1+0w=;
	b=DUWCLubZPq/vLlYAlo2uPLBuaWJRFowPNOChwnRSMH/07+I4DWhuHAhKd1Z0p00sRn0Z
	 leKLecArKqc73Z1EQH3qQ5y9bvyfIOgVo/fr2ggBFcN5s44cO+r+7s00ts//M9n5K9dg5
	 PMJ/5vRxvcvPtrjM5/cckDE0xsTZ4z208euXNFR69hWwKJaSt28qKE1RdUHcOtkdmM87O
	 FgJSYvEIwCg9um108Ef3ZOF7cFuFkCjzkRNHh+URmozChXi3CPA0AwWBlu5ojfImqOms8
	 pEI72FrXlo9dX30AEw/eSLF7TSGl4LMjbwWknNGBmc4SDxntm0eUxGqbDBw7mqXkODA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Ii0qyzDW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44532606A335;
	Fri,  4 Dec 2026 12:57:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Ii0qyzDW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 91D151F00934;
	Fri,  4 Dec 2026 12:57:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796389037;
	bh=xdD0yjMbrP6U/5ni4VTkC9tg+8fGc7ORvKaKPwC1+0w=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Ii0qyzDWY+RqttI74Q4OciSjhhbTdqtHjqj9fCq/E1rzjNo/qBDQJT7q2IRLFUO3L
	 FRqkvfOea0hu2vfMesl7Xee9qUfygLspgrbFBOzS1P2Xh2vo4acJcMIwbgowfjz8Tb
	 V6FDVO43065k2jH/sadL2rtEjDUJP7xkO+AF7yF4=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	ChanWoo Lee <cw9316.lee@samsung.com>,
	Stanley Chu <stanley.chu@mediatek.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	"Martin K. Petersen" <martin.petersen@oracle.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 0841/1059] scsi: ufs: ufs-mediatek: Remove unneeded code
Date: Fri,  4 Dec 2026 19:06:12 +0900
Message-ID: <20261204100705.809840040@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100643.980430235@linuxfoundation.org>
References: <20261204100643.980430235@linuxfoundation.org>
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

6.1-stable review patch.  If anyone has any objections, please let me know.

------------------

From: ChanWoo Lee <cw9316.lee@samsung.com>

[ Upstream commit 541555285339313e831f8e446c03a7994c604d65 ]

Remove unnecessary if/goto code.

Signed-off-by: ChanWoo Lee <cw9316.lee@samsung.com>
Link: https://lore.kernel.org/r/20221118044136.921-1-cw9316.lee@samsung.com
Reviewed-by: Stanley Chu <stanley.chu@mediatek.com>
Reviewed-by: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Signed-off-by: Martin K. Petersen <martin.petersen@oracle.com>
Stable-dep-of: 71b5da0b45fb ("scsi: ufs-mediatek: Restore the M-PHY power state when va09 disable fails")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/ufs/host/ufs-mediatek.c | 2 --
 1 file changed, 2 deletions(-)

diff --git a/drivers/ufs/host/ufs-mediatek.c b/drivers/ufs/host/ufs-mediatek.c
index 3dbcb30e610fc..e4fc86ed537ec 100644
--- a/drivers/ufs/host/ufs-mediatek.c
+++ b/drivers/ufs/host/ufs-mediatek.c
@@ -441,8 +441,6 @@ static int ufs_mtk_mphy_power_on(struct ufs_hba *hba, bool on)
 		if (ufs_mtk_is_va09_supported(hba)) {
 			ufs_mtk_va09_pwr_ctrl(res, 0);
 			ret = regulator_disable(host->reg_va09);
-			if (ret < 0)
-				goto out;
 		}
 	}
 out:
-- 
2.53.0



