Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797439833;
	b=Xp69mcEKNSd8zjwVkmnp+XSI6vch0exutj1zFy8tmeok/RWHLMFxfdMzEfDu/haYijsy
	 upr3U6lSujBHlAIfn1UI+9PyZ2ZRnqtnTw2pdbgxbrfJUW6I2vgXD2Iawt7/M7kilI5Z4
	 Cw4r+vddE1KhdVzNjKVMYE0pNqkxM9IDOnQUihRKXowzhm2j4CBnMUfU4pKxeL+48P3a2
	 klvuczxhJEATy7aWdJL8kFF2hq5xgPaAfMhO5W/1anxkq8wODl5b/kU4HDprRXCnan5XZ
	 ofVjPtXou3YHiANuMYnbXgZ5SPmhDJ0Y8l4CmoTwU3txtUZFgfa/zSO1owd+69IX+BA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797439833;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=u+b7/DIQcMVmwm1+D4JdUrEIytaWIYtYezBvXSSBqHM=;
	b=BkiTJO8JIHOI/2LDkb58OWt2suyBqMxVakqhsekH+6+SheNB/fsz7qjbIBgFPzBe/iXg
	 UoyuQWMIL9r+ohT0GSeTYYUAZJ/emiY8WyFgDZsc/fJmaH7mSmmfz9eOrtz8/MO7SO/nE
	 iCZZeHUqM8Tmk4e/Hn0JEnSqiNFGnzQGeoq4BV70bFxL0lPWkNigcwlycs8ffmzYgVItS
	 /Qlh+WoneoHF42nk9UW5YGVEJm/YsAJIdY1Dp6rr7YSPnc0sPXtEvcqMkx0CQ6lZt2nQO
	 TJ2QI9k1fp/aeT8z/tL2Jl18ffrw9cq6+ojl6TDJwSV3SzHU1FPJNpXxSR5SQd302RQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="MlXxv/WZ";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25D0F606A31D;
	Wed, 16 Dec 2026 16:50:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=MlXxv/WZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7954A1F00936;
	Wed, 16 Dec 2026 16:50:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797439833;
	bh=u+b7/DIQcMVmwm1+D4JdUrEIytaWIYtYezBvXSSBqHM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=MlXxv/WZSk66w28fvPn/hCZ8iq8rjo+PYlpGrQKKL+ICf+m0MoFCL+HdVu7WfW/h3
	 NhNqKtH8PE2B7dj6flEN+vatfXvbO2sAg9IOMFqHsd8tXzAkurcD5UEPwepbadr2Jz
	 Q251HOoYymfh61UiAEWPYTWUEa62dT1rmQm/PkXY=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Sashiko <sashiko-bot@kernel.org>,
	Dario Binacchi <dario.binacchi@amarulasolutions.com>,
	Peng Fan <peng.fan@nxp.com>,
	Frank Li <Frank.Li@nxp.com>,
	Ulf Hansson <ulfh@kernel.org>
Subject: [PATCH 6.18 836/986] pmdomain: imx8m-blk-ctrl: Remove the power notifier on probe failure
Date: Wed, 16 Dec 2026 15:51:35 +0100
Message-ID: <20261216145348.962064302@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145329.350441726@linuxfoundation.org>
References: <20261216145329.350441726@linuxfoundation.org>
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


