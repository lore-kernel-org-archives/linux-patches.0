Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797869603;
	b=1bepDwidJLIQNk0ou/4e5jtgNk25cHSNz/NdTK+gxxzkp2pgRb/vhK/ZTC51/Rkor2GN
	 L2LFotM8XvmVq3HxrackFS9HyY13DgOJDM8ClMyYmiyT7GjCvT9xkwZ7nvUYKlQXGY2xE
	 b88pDpdV3vcTII5QejiZpbh9JBoBB8MxKc1HaSZlb7eWs9dAB8O/AYPS46DR/4pSfSPIE
	 7AFqtbkB4PByW4AkUCN8xbpc7gwf7ei7RDme/ZN8TzjuO0tfPvNJVUY4xJu0OA2QLXUvk
	 qDZy6+cVXtFCsTX+P+GJ5Nnz7EfNKONiQme6n0bBsxLmK+JctU7iBEco8cmZD2n16tw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797869603;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=EuaTZulJm/6NkZrs6GJcmhIoX1BaXMG128Uc76tVMBY=;
	b=4nrPO7UaCynHmS0oELbzZu80ImvFYqC9KUf5a7cBz+FxP9pKq1+XujTX9tqSJRhfQiYn
	 F6Il2xnt0hvok0uQYBGDO0IlpZqYrnSIFmDUdFFxADUisNYE8LW64zBFDK6ldpF0kHFG7
	 IlctFaIlhizCHpGWR4cFa91L7Eqe3i+u3gb75+qwVG9bGHHvGI3BkH6dbVBKk7fxXFt9P
	 xwUp4qd3SmVbR16o9iMKQVW4zcLUdO9P/MQbyZT2A3MgWbVzj+b91S9m9nBrYgp3bk/Ge
	 t2a+k9WTwun4N8GubNKHZXTC8csa8QvUraL6xxu9CWxTPpNRa+pgO10rpnmVcZRUaZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=H2PFPnNF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 311B0606A31A;
	Mon, 21 Dec 2026 16:13:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=H2PFPnNF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9351A1F000D9;
	Mon, 21 Dec 2026 16:13:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797869603;
	bh=EuaTZulJm/6NkZrs6GJcmhIoX1BaXMG128Uc76tVMBY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=H2PFPnNFFEeqeCHiky1jiZc2eItG7mEp0Ngwz9eoMuXOdFDK0PyZVORK9pj6HIoJq
	 3oO16HPYohfOnDEKWrWc7k0m93Mt3w9DdsS5Oqpck9W8tYjD1vnu47TuhBsYAxb5GD
	 WZG/xNm7zigoWA7Loq0NceRZCu1Jm7p+b+gVNadM=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Shubhrajyoti Datta <shubhrajyoti.datta@amd.com>,
	"Borislav Petkov (AMD)" <bp@alien8.de>,
	Radhey Shyam Pandey <radhey.shyam.pandey@amd.com>,
	stable@kernel.org,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 102/336] EDAC/versalnet: Fix use-after-free in remove_one_mc()
Date: Mon, 21 Dec 2026 16:50:43 +0100
Message-ID: <20261221155105.705048918@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221155103.306125005@linuxfoundation.org>
References: <20261221155103.306125005@linuxfoundation.org>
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

From: Shubhrajyoti Datta <shubhrajyoti.datta@amd.com>

[ Upstream commit a95cfe28d0d96b68826498aab90e494b9f6bd22c ]

device_unregister() drops the last reference on the device and invokes
versal_edac_release() which calls kfree(dev). The subsequent call to
edac_mc_del_mc(mci->pdev) then dereferences the freed pointer.

Save the device pointer, call edac_mc_del_mc() and edac_mc_free() first, then
device_unregister() last so the device is freed only after all users are done
with it.

  [ bp: Massage commit message. ]

Fixes: d5fe2fec6c40 ("EDAC: Add a driver for the AMD Versal NET DDR controller")
Signed-off-by: Shubhrajyoti Datta <shubhrajyoti.datta@amd.com>
Signed-off-by: Borislav Petkov (AMD) <bp@alien8.de>
Reviewed-by: Radhey Shyam Pandey <radhey.shyam.pandey@amd.com>
Cc: <stable@kernel.org>
Link: https://patch.msgid.link/20261118142213.100581-4-shubhrajyoti.datta@amd.com
[ sashal: Applied the change directly in init_versalnet() and remove_versalnet() because remove_one_mc() is absent. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/edac/versalnet_edac.c | 19 ++++++++++++-------
 1 file changed, 12 insertions(+), 7 deletions(-)

diff --git a/drivers/edac/versalnet_edac.c b/drivers/edac/versalnet_edac.c
index 6013a2d276a65..07ce18fa4f066 100644
--- a/drivers/edac/versalnet_edac.c
+++ b/drivers/edac/versalnet_edac.c
@@ -854,12 +854,13 @@ static int init_versalnet(struct mc_priv *priv, struct platform_device *pdev)
 		if (!mci)
 			continue;
 
-		if (mci->pdev) {
-			device_unregister(mci->pdev);
-			edac_mc_del_mc(mci->pdev);
-		}
+		dev = mci->pdev;
+		if (dev)
+			edac_mc_del_mc(dev);
 
 		edac_mc_free(mci);
+		if (dev)
+			device_unregister(dev);
 	}
 
 	return rc;
@@ -868,15 +869,19 @@ static int init_versalnet(struct mc_priv *priv, struct platform_device *pdev)
 static void remove_versalnet(struct mc_priv *priv)
 {
 	struct mem_ctl_info *mci;
+	struct device *dev;
 	int i;
 
 	for (i = 0; i < NUM_CONTROLLERS; i++) {
-		device_unregister(priv->mci[i]->pdev);
-		mci = edac_mc_del_mc(priv->mci[i]->pdev);
-		if (!mci)
+		dev = priv->mci[i]->pdev;
+		mci = edac_mc_del_mc(dev);
+		if (!mci) {
+			device_unregister(dev);
 			return;
+		}
 
 		edac_mc_free(mci);
+		device_unregister(dev);
 	}
 }
 
-- 
2.53.0



