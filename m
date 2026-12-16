Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797442674;
	b=pgrppguo7my7kp461eHLhSi3ncsIDIO9bryOqmLXvBiH27veGlQdcJ9kCN7plvXjkK9m
	 2CPj6VOEIPqtAfNnM4t1oJ2Rhg3Dg+vUrD6JyeqP7TZ9v/NC8C/8gOt4GpKhXHFQ9xTpb
	 PYViUq0wxGF0ShzLowaO5F7sTYqaANyJlw1Zikxx8c4TTRHybhX7z0BsNup/Fpc6dlsgl
	 UvY/FOLkNvneaqA1cON8vWvcnJgKMuhne/zoGq6kCODjiwtYchJEZO0ht0PjW9chKH7Ag
	 /kBMgrKbR/OsB/NPBqyFjE2GnC0nDZmadZ9Dj5G+M7xM+mD9Vpg0MeLYM/cvdAph60Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797442674;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=SeA23SkjyRfAGKJu2hLlSJE90CNC7Si+q46jmyJSDRk=;
	b=erhb5E/8GINYT8ssMP/sbG2OG0826kUpNP7uAUwLxa2cc3leAwpKov0MNs3m6XzaLL4Y
	 JLyvgyR4SYy7bSSLSSzbYIJZWFEGpXcghNhOiBUntow9TCpqgvVuRO4DwFNLKXCeSdYy4
	 xrO55NoCOXs7z28kvbxg3ni8g3rv0dm4hxJZ+sASE2yHRQtFkMHEq6EfQuD/R8t3ubaeh
	 ZyUlngYrDx7uhtiTBLVcSbhu+7Mm/ITJoRT+1bUGizazkzMgzgDKecduYAutzjQNSvK9d
	 cbyRqF6P+S19x/xp3SkvdVq8/KMjtU0QpiZjxUcQ//uYS4Hen9Isr7eLJ4G44WWeX3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=K4r8m44P;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 346B8606A31D;
	Wed, 16 Dec 2026 17:37:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=K4r8m44P
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4AF131F00936;
	Wed, 16 Dec 2026 17:37:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797442673;
	bh=SeA23SkjyRfAGKJu2hLlSJE90CNC7Si+q46jmyJSDRk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=K4r8m44PTlx2BiwfjAPgMY0wKDGJf01FNzSHvv1v5lbHZKjplsjmTgp2YCCSGMH5w
	 JnAU6zlC8EpcrdDQE3KH34U2jw0qh1Z0IeSlhUC+EuSd47ePd5aV7CEfgIjiRBLIAP
	 PAgVFi02cEm+ni/0O9Og2CwkEA5dV6l08QLN4JZs=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Xiangwu Lai <laixiangwu@cmss.chinamobile.com>,
	"Martin K. Petersen (Oracle)" <mkp@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 082/631] scsi: ufs: ufs-sprd: Fix vdd-mphy regulator leak on probe failure and remove
Date: Wed, 16 Dec 2026 15:44:18 +0100
Message-ID: <20261216145256.236946933@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145253.832805489@linuxfoundation.org>
References: <20261216145253.832805489@linuxfoundation.org>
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

From: Xiangwu Lai <laixiangwu@cmss.chinamobile.com>

[ Upstream commit 4be084ac36f95f95e21a1e39207e87326967a73d ]

ufs_sprd_n6_init() enables the vdd-mphy regulator, but nothing ever
disables it again: the driver has no .exit callback and no other path calls
regulator_disable(), so the power rail stays enabled after a failed probe
as well as after driver removal.

The UFS core calls the vops .exit callback from ufshcd_hba_exit(), which
runs on probe failure and on remove, so an .exit hook is the natural place
to release the supply.  All other vendor drivers in drivers/ufs/host/
already provide one.

Fixes: df7320bac37e ("scsi: ufs: ufs-unisoc: Add support for Unisoc UFS host controller")
Signed-off-by: Xiangwu Lai <laixiangwu@cmss.chinamobile.com>
Link: https://patch.msgid.link/20261110065457.1280-1-laixiangwu@cmss.chinamobile.com
Signed-off-by: Martin K. Petersen (Oracle) <mkp@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/ufs/host/ufs-sprd.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/drivers/ufs/host/ufs-sprd.c b/drivers/ufs/host/ufs-sprd.c
index 2bad75dd6d589..debe8eab0aad9 100644
--- a/drivers/ufs/host/ufs-sprd.c
+++ b/drivers/ufs/host/ufs-sprd.c
@@ -269,6 +269,13 @@ static int ufs_sprd_n6_init(struct ufs_hba *hba)
 	return 0;
 }
 
+static void ufs_sprd_n6_exit(struct ufs_hba *hba)
+{
+	struct ufs_sprd_priv *priv = ufs_sprd_get_priv_data(hba);
+
+	regulator_disable(priv->vregi[SPRD_UFS_VDD_MPHY].vreg);
+}
+
 static int ufs_sprd_n6_phy_init(struct ufs_hba *hba)
 {
 	int ret = 0;
@@ -397,6 +404,7 @@ static struct ufs_sprd_priv n6_ufs = {
 	.ufs_hba_sprd_vops = {
 		.name = "sprd,ums9620-ufs",
 		.init = ufs_sprd_n6_init,
+		.exit = ufs_sprd_n6_exit,
 		.hce_enable_notify = sprd_ufs_n6_hce_enable_notify,
 		.pwr_change_notify = sprd_ufs_pwr_change_notify,
 		.hibern8_notify = sprd_ufs_n6_h8_notify,
-- 
2.53.0



