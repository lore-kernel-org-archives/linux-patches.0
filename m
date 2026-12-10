Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796911638;
	b=JVOe3SJW4e4eD1zBNUrKNniT2cMn9CxPTV0I11kGWw6DL4gLeG0ByBW88FmCCiQvDGPj
	 wO7hDdlxqAmDf1prSE2x4nCNdGHviWvXJYsSipI3uoJaoG5Asa+T3zW/wuKDJE4hEmMKW
	 TXvRKCql1IBDkoQQfyOxj7/DPKCoFc7OhepXzN5TS5V2SolE6Srjh9uh6xp2sOfYtX4Mi
	 BBxkE5gEIcRsgwtyirOvtSq8OjfmU0oz6pSOn7ni5pwRrDKXwjAfQR+eIj8hZS2K3YIMA
	 wx4HSnA6WD4UnyezVKkc7B9cFkVwNjVeICZ7F6QPX5tMbB4txqJisq9WhzaygvU+iaw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796911638;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=CNaS42sj6vy44pLtuUwOp4SkvuO5UszLw8dvqx5iO0o=;
	b=PoRgmksebrtXQWbrEaHDE4mKlzP1BYYDRNjI1May7K3vzfazK7as2sPk1zXu6Xu5dmq/
	 JB47MckMVRuVYzRPhUGujXMZZXbQwgaDknqwDIYkycdUjhiLMUg5NRuhERN1k3zx/N6UL
	 ooJdsBpNjmBufHOkEyrqkCWwrxhmnapjK7rNk/EZ5lNoJbbLbkgsJHlniVNCSkv5xHRyk
	 gIWU8bNALO9kXuf16yU56g2JGJThMWomkkB7y6ZOSMx48Dse5pjO15OvZBH1axgxyzg2A
	 Bpu0FPjQecQyPjUJf2DLCdOPHPq8bRtC9hbZUeTzI6n9Pw8HEc5u84yjBwlufXL0p9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="BZWLWd//";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80369606A31A;
	Thu, 10 Dec 2026 14:07:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=BZWLWd//
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D588A1F0092B;
	Thu, 10 Dec 2026 14:07:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796911638;
	bh=CNaS42sj6vy44pLtuUwOp4SkvuO5UszLw8dvqx5iO0o=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=BZWLWd//k2jUvfiB4KXXe8nX0bKcTPYpk4ZmJm37eqWH8BKMPYnuELLUfegEcApjr
	 3coPSGSEv/dliasVDgnRIFMNszYHighLP8aCbJC+kGfwfYDVh1Aox3cO3ONZriC0uf
	 WriACFynug2eD/KwNDO3GtYqvOXBzqweOxXjBMYU=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Stefan Teodorescu <fane@google.com>,
	Marc Zyngier <maz@kernel.org>,
	Damiano Melotti <melotti@google.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 031/588] irqchip/gic-v4: Contain VMAPTI vINTID to the expected boundaries
Date: Thu, 10 Dec 2026 14:31:43 +0100
Message-ID: <20261210134032.805305697@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134031.977578958@linuxfoundation.org>
References: <20261210134031.977578958@linuxfoundation.org>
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

From: Marc Zyngier <maz@kernel.org>

commit 6ddf1c750857c66c25bf1e7d13b29bcfd06634f5 upstream.

Do not blindly trust the vINTID field coming from KVM, and reject
anything that is out of the boundaries that the hardware ITS is
configured to support. These LPIs can still be injected as purely
virtual interrupt.

Fixes: d011e4e654d7f ("irqchip/gic-v3-its: Add VLPI map/unmap operations")
Reported-by: Stefan Teodorescu <fane@google.com>
Cc: stable@vger.kernel.org
Signed-off-by: Marc Zyngier <maz@kernel.org>
Signed-off-by: Damiano Melotti <melotti@google.com>
Signed-off-by: Marc Zyngier <maz@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/irqchip/irq-gic-v3-its.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/irqchip/irq-gic-v3-its.c b/drivers/irqchip/irq-gic-v3-its.c
index 9fb9c06b9242e..5ee061bb4ba5d 100644
--- a/drivers/irqchip/irq-gic-v3-its.c
+++ b/drivers/irqchip/irq-gic-v3-its.c
@@ -1922,7 +1922,8 @@ static int its_vlpi_map(struct irq_data *d, struct its_cmd_info *info)
 	struct its_device *its_dev = irq_data_get_irq_chip_data(d);
 	u32 event = its_get_event_id(d);
 
-	if (!info->map)
+	if (!info->map || info->map->vintid < 8192 ||
+	    info->map->vintid >= BIT_ULL(LPI_NRBITS))
 		return -EINVAL;
 
 	if (!its_dev->event_map.vm) {
-- 
2.53.0



