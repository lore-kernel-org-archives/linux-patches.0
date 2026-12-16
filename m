Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797436268;
	b=dYwR90McZ1Gh97RksdiZl2pp/BAmoqZ1st7vihKvAi6Pj5+mp8eXYPqZ//r4HAWfW5Vr
	 ymKAw1vpp0G9eluYYUSUm1QIcjsWoYelWmi4Z3gp1jKHw3boQbDoA39a1NJGmAd40cEyr
	 yjjgpz/8tfI6Jk/J74jNfB8Qmgr7h6We9XwsIE+ufnpc1PRMAyWNLDHjKz4cUkFsETUnX
	 pelv32ABjo+CNgKiHEsRNvD5+BooiICRKAuxth2PZD7dXNN1TRYf3B0egsghKnXPsABfP
	 R8BWxZuqn9FVVSxE50k2LvTYKvT194bf7kpIhU6pe/T0ysCTxJ8W9GdI2anQEOe99Ow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436268;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=/ZbEJs6dU21cYaR2S8WTDOW9LePFiqw71jAmZLrgQtw=;
	b=eEQJtIfJn7bG67Gx5XbCdeD/B/QHIS95Y/NfWBYyr3PP6ukBL+N9U0obE4RfqmsDuqQY
	 KdV24Vz/hqEFGMKcftjou3/LlIeom8J3aMw7sOPKC73hdIBy9Lhe8UEqWUYeOUBu4l/AV
	 AhINb8Edi2bcZCSwhe9p0stivksCdxr2Pfno4OzsdAwOnft5vsmGzCr07revHBZazmtK1
	 BCcA8+apTDzn/BDYincbcbigeHkBQA1Uqff3U12HKag+gKlwc7htwG6bxCOA9QL2ZoL5W
	 lZzJ1utvhZNfbGESmH4xArsBfg9FbgUI/CPe8mlk2ouKmM7oectpQ9HaaYqZj3pXeCw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=f3uTgKVs;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89CD4606A31D;
	Wed, 16 Dec 2026 15:51:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=f3uTgKVs
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E18331F00936;
	Wed, 16 Dec 2026 15:51:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797436268;
	bh=/ZbEJs6dU21cYaR2S8WTDOW9LePFiqw71jAmZLrgQtw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=f3uTgKVsfCGDBA7Lwc4GQK9t66WCMvukJKtF98rBA3kLnDKWFEg40sIAH7NWFz/GG
	 SQK7y5drvEqUj28/Rh9sAwwKyFiJigoET3iNC72RRUoqxh+lDS5rRHotlZ3UJmuHgt
	 fvmB+NSOV+480Fr17tXE7Ce3v+VrKVvFvjJgFZ48=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Sashiko <sashiko-bot@kernel.org>,
	Dario Binacchi <dario.binacchi@amarulasolutions.com>,
	Peng Fan <peng.fan@nxp.com>,
	Frank Li <Frank.Li@nxp.com>,
	Ulf Hansson <ulfh@kernel.org>
Subject: [PATCH 7.3 0996/1124] pmdomain: imx8m-blk-ctrl: Remove the power notifier on probe failure
Date: Wed, 16 Dec 2026 15:52:17 +0100
Message-ID: <20261216145407.734331401@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145342.712504757@linuxfoundation.org>
References: <20261216145342.712504757@linuxfoundation.org>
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

From: Dario Binacchi <dario.binacchi@amarulasolutions.com>

commit 4ea9ccc93ed7c3e220541a668da49d2d3c4c9a04 upstream.

If devm_of_platform_populate() fails, the probe returns leaving the
power notifier registered on the bus power domain, while the memory
holding it is released. Remove it.

Fixes: 9cb6d1b39a8f ("soc: imx: imx8m-blk-ctrl: Scan subnodes and bind drivers to them")
Cc: stable@vger.kernel.org
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://lore.kernel.org/r/sashiko-outbox-227073@kernel.org
Signed-off-by: Dario Binacchi <dario.binacchi@amarulasolutions.com>
Reviewed-by: Peng Fan <peng.fan@nxp.com>
Reviewed-by: Frank Li <Frank.Li@nxp.com>
Signed-off-by: Ulf Hansson <ulfh@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/pmdomain/imx/imx8m-blk-ctrl.c |    4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

--- a/drivers/pmdomain/imx/imx8m-blk-ctrl.c
+++ b/drivers/pmdomain/imx/imx8m-blk-ctrl.c
@@ -347,10 +347,12 @@ static int imx8m_blk_ctrl_probe(struct p
 
 	ret = devm_of_platform_populate(dev);
 	if (ret)
-		goto cleanup_provider;
+		goto cleanup_notifier;
 
 	return 0;
 
+cleanup_notifier:
+	dev_pm_genpd_remove_notifier(bc->bus_power_dev);
 cleanup_provider:
 	of_genpd_del_provider(dev->of_node);
 cleanup_pds:


