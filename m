Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797442276;
	b=UDJH8VgQiJgLTStbNzLxLUGGmRULkAlysXnFmYrPwOLi7axCbeTHGwJ9pvK9i91lo0dQ
	 h/Q2ejXSzywH6ksVx4D9glSwo72vy5WNjDdKkYrWqmWrL3NPLhNsuI2tD46fjGqjqw23r
	 D1T5SQI2luDhYezg8+RT55f1r7vL/WNJicZ6wk4YSr+eeZ5e8wIBQvcxRL6spceXt98/G
	 EjdmrOfhJZTCGZmz37SYh+TWmKbeTdpz8NHey7dTh7LGGEMzt+wi+/DAGCG6dTitBxJC2
	 Q2jjjXR0XCLgFFGvnESBindqRwAXwjeJQMNfC55o/J41bFjVesz6izDDX/AQmJhOPbA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797442276;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=IGFUY0dHLF5LxUybmAoZBS4ViJCRWPeBC0Scx+E9EYg=;
	b=2a1p5gjuPMGftZIwju7LQWjGgAwRJ6RPGCTQfmKqSMCtRrkOwF6go2gfjO5uwgwm78yK
	 JOOPdLPvXpubuK5/TpspDNS5MMZEIIrMjo06tthfXKW5mlET4IWGHdnr4ZCjgBbZWjC/b
	 kmrsr/ouJDXRFpReEUT7nltEHfUONdNJxRrELR40DEJegav0Pkk7YJlQq9GMG8S+bVdmy
	 kBmVbwpJpipYrhMBMfAbh1sZjTyOIlk/PrB4bvx7UMREpiXBV7/UeFfUPihmYJSa7ooqR
	 e3GmhZmLD3kUkGCP2galINzdtBUOo5OER8fXrzCrQlQUj0pUhAbmBhGDBOkb6rrDEyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="wI/2C3iP";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93491606A320;
	Wed, 16 Dec 2026 17:31:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=wI/2C3iP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DCAC71F00936;
	Wed, 16 Dec 2026 17:31:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797442276;
	bh=IGFUY0dHLF5LxUybmAoZBS4ViJCRWPeBC0Scx+E9EYg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=wI/2C3iPL1+nbAF0lWDKA4VmRTksJAF+l/eUH3zaMSKlv1+Wll4omtHrRV7XOXDID
	 a6WEDC5tCZ6rW5T5xB31G7+mveY8vJb5Y8goYRjjdTRHu1z0w+Bch45KkJt10dzwin
	 bxcLKPiY7lqV5eJXlLKTdNXCOu8z62tygBKqiOuI=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Sashiko <sashiko-bot@kernel.org>,
	Dario Binacchi <dario.binacchi@amarulasolutions.com>,
	Peng Fan <peng.fan@nxp.com>,
	Frank Li <Frank.Li@nxp.com>,
	Ulf Hansson <ulfh@kernel.org>
Subject: [PATCH 6.12 724/747] pmdomain: imx8m-blk-ctrl: Remove the power notifier on probe failure
Date: Wed, 16 Dec 2026 15:53:14 +0100
Message-ID: <20261216145324.715936989@linuxfoundation.org>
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


