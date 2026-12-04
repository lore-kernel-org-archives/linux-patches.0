Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796379956;
	b=e9hoBgOUvy+6PiU88G6lkLe68SWhZUZH4n3U+UI+zVy1+soxhKJF7mKoYY4u9qVDxAho
	 6r+cl9dGXV5ZEsTXl+G7BvP8uGL1cmeMkW7G10eSipSFBLvvrSKkj/1wqsw+yfP3uwoGy
	 OhjJMuwvWLGZYEDcA+L+GZzXH0t1vFi5WOH6f5Z9T0bLjzINT0kQnHOxClnK/K/8bNaNd
	 Z5/iFFdG5kXcmsHunLwEdiouPmcqCiuG0t2nn+UW5ni6FWjikAgfMm+fpHnbIcI6jjiuT
	 NfoYf3vfu2B/D0QPj7wnnnFZ8iGXpKwONFNQYiHHdXjxBZoYi7z3vCqV3Mb490848yw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796379956;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=9W8sCquVIdd/5RmN1gOaZ58iD7f6KjgI8QbFlPWE6M4=;
	b=dPnhHiirB6+nfFFkpfHg2HkNoAS24zT+iWEHuNafWS2wkhtawrHNYmTQRnyVfW4sQ/ld
	 alNuIWsAOi/D9mt4mbVoGCnvg4W1Efy0b17JiBCC11UjYply2wMErkyds3HX03YKu1NTV
	 lMAYu7QKO4nz0q36ZzWtfjbHAtgzG6eBHz5gW9Zcvi+gIn20o/9mM58KTs5BDfEeWs6a1
	 lHn8cYwkEt0AyYmg6XnXBhlrcVaXhbCoddO6A1hPa2pMBOMcu+yj46jycw5gNxZTxCIbh
	 5FDz8yuVkJIZXMknx4FMcTZnOUkdsMgws8OTuqL7pOzdA7ltXjbVz0S9Egv+wXJ4URQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=nXXbzaZo;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A302606A322;
	Fri,  4 Dec 2026 10:25:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=nXXbzaZo
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A1E031F000CE;
	Fri,  4 Dec 2026 10:25:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796379956;
	bh=9W8sCquVIdd/5RmN1gOaZ58iD7f6KjgI8QbFlPWE6M4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=nXXbzaZoSvAdU3Fg7whnBtwIlEsFKFLq6AlJd6eqGKGW5swRvJkyPUiqCvULYANvw
	 +YlxmYY2DKVuMHGLkSKJ7qR2mKHSMDPxUpGjdiEdp2QXFg3jKER6TF6q96iq16etuG
	 7WAx8s9xDe21fazFoN23mFiZnd0UXbXcwyALFYfg=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Kunihiko Hayashi <hayashi.kunihiko@socionext.com>,
	Sudeep Holla <sudeep.holla@kernel.org>,
	Philipp Zabel <p.zabel@pengutronix.de>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 067/742] reset: scmi: Set the device for the reset controller
Date: Fri,  4 Dec 2026 18:58:51 +0900
Message-ID: <20261204100636.857979101@linuxfoundation.org>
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

From: Kunihiko Hayashi <hayashi.kunihiko@socionext.com>

[ Upstream commit e3e068a457cebe2e475535685c325d5ca305f44a ]

SCMI reset driver does not set rcdev.dev when registering its reset
controller.

If rcdev.of_node is not available, the reset core tries to obtain
the firmware node from rcdev.dev. However, rcdev.dev is also NULL,
causing a NULL pointer dereference.

Set rcdev.dev to the SCMI device.

Signed-off-by: Kunihiko Hayashi <hayashi.kunihiko@socionext.com>
Reviewed-by: Sudeep Holla <sudeep.holla@kernel.org>
Fixes: c8ae9c2da1cc ("reset: Add support for resets provided by SCMI")
Signed-off-by: Philipp Zabel <p.zabel@pengutronix.de>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/reset/reset-scmi.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/reset/reset-scmi.c b/drivers/reset/reset-scmi.c
index 4335811e0cfaa..0fdf593b09e24 100644
--- a/drivers/reset/reset-scmi.c
+++ b/drivers/reset/reset-scmi.c
@@ -107,6 +107,7 @@ static int scmi_reset_probe(struct scmi_device *sdev)
 
 	data->rcdev.ops = &scmi_reset_ops;
 	data->rcdev.owner = THIS_MODULE;
+	data->rcdev.dev = dev;
 	data->rcdev.of_node = np;
 	data->rcdev.nr_resets = reset_ops->num_domains_get(ph);
 	data->ph = ph;
-- 
2.53.0



