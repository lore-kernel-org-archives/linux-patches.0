Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796386230;
	b=XRPS1q6KfW5dgnLhsBUVcsFJ1vFo+pw5sDQfFPcl85aIlBmSj8mS6ZbLiK33p+XPUA9s
	 JEqW+GN/6skAp7BVEQMTX1qLdQSUhhvOI1zYE7twV7GrHz0xR8pRo9D81G6HImpdP1YOF
	 ktwG6kAVuEK/tL1dyV44XXGAXBfTnohGDm36MxGxKYrL/Pg7rrmURSTqDHatch7RM5p6f
	 vH0tlUkOLrX1iW7dMp4hlnOfkBZylvtzW7qAxyYfAk3dZO6gQtnQfMecczidHeXEesefo
	 4cPCYAtQ5NBYveCDIFoPrPKryCIG3VjYNbNTKxLlbBQ6YYrV5ArVhndflm6FaVSQa2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796386230;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=6RpR3PSpOLTK38f4toADiheMWC9NQdFKM9MqqLjBFNs=;
	b=pG4XIfS8x0IDkPAFS7j1VjN0dbQfiakNgrgg5BIwNaEJASiad42GE8YkM7JTzcQNj4wg
	 pEoFQknskuoV28eHo3YLPwXdxJ/OzM53/L37GYem+tchtjRdZ8+nwAmxdK9Ba0Yexi2uk
	 g82TCbTPFiVeBzmto05LoeKWhHpNvOgDNueouvGOpvMQ3bHc7UQcy5Y6VCmYWOEYvY+iZ
	 7ab5HZLJZyEywnV8BnDhvpbSkKO+L7k1E9EElCgaTl4YuI+g073HYef/rALvGWpvTQtvs
	 EYk/D3T27Ti4lCdSEusJEh5F05sLUDih4j8KPcZ2XvLgNuY7hyR9R0hyjgtxjiA0WRw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=fqzobZpj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C3A5606A337;
	Fri,  4 Dec 2026 12:10:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=fqzobZpj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E78491F0093B;
	Fri,  4 Dec 2026 12:10:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796386230;
	bh=6RpR3PSpOLTK38f4toADiheMWC9NQdFKM9MqqLjBFNs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=fqzobZpjP1oV8UkWPXDeCakX3Vdjx2q3AROQ/t83qSOCTdimaWpthAr7qW8B3wEML
	 MJQBeJPtXiaw7akqJ8VZ1bhQsGOucczwEPr325LsdkQVdrF6qUZRNGXrxGQPkP9PE4
	 JgRJugKZ5qJ48wk5sdb2PcOPDxUJ02vDLQBoONO8=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Kunihiko Hayashi <hayashi.kunihiko@socionext.com>,
	Sudeep Holla <sudeep.holla@kernel.org>,
	Philipp Zabel <p.zabel@pengutronix.de>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 0852/1167] reset: scmi: Set the device for the reset controller
Date: Fri,  4 Dec 2026 19:04:39 +0900
Message-ID: <20261204100724.311732359@linuxfoundation.org>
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



