Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796387194;
	b=xCv3B28upi6RRGJAVC6l/Uc1/Yd/xVcwk6NRVABw08duQlotjIiwoPnjnfH7viX1vo0d
	 Ob+yMpkgznZoeVC0SnXz0WNNJxJJtQfH7SuYmbWItLk6Rrn2Y89gRQK+FZS/UR8v58Oxd
	 P03H5/CblQMqvvtOc8XyV4Xo7HzOMwFlFVjB9iOL6KUc8t/SQT+LMxm+tUW8231ZWi3TY
	 9/sJIwIp4WI8ZOZKLYdq9U9MxPJMdaTwKHRZAhGqvUeuk1H21s/4KaPOdeoRK50cb5qEd
	 H2E4/SGhcRWDnXe7Q53FlxDJ9wOwFIofsmL6W6qOWRANY17Ohgb8LDbovYb6FMEc74A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796387194;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=nfmQjGtrnJ+WtWEWFuxwpZBQ9p0ekMOuXSw6kcpbAvc=;
	b=zUqp/tg4qDH9LJ9DTtKppA8hxlbn1rb0WS561Rl7DX3lvbOfx4J0P25Txmg+6QvcSPwi
	 /xhja1xzuzJ0SEcVJPBfOWQYIkggPa+xEx7eTd/oyUvbUQAspqBavILEui3oeDn7lQdVB
	 IdcHQteFdwpJZcC4SNEv7gV9bt6n8HuA6Vm+mQL2M7C/4pReHIonCefnD+zvLPN9bP3cm
	 siNMiUZgDM4KcBAQG/TqbrD962Pt84g5nWuQNqMg73Ib2lN6voaOcOdtuBljQDpIt/3Jj
	 mXM6YkPzYxPQhKYfyWYMkcFPPtajYefFTM7x0Fw/jOYTR+NJc7b1fmHiYOW0ctZYr6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=pQ8dz82m;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9DA25606A32C;
	Fri,  4 Dec 2026 12:26:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=pQ8dz82m
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 131C51F00931;
	Fri,  4 Dec 2026 12:26:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796387194;
	bh=nfmQjGtrnJ+WtWEWFuxwpZBQ9p0ekMOuXSw6kcpbAvc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=pQ8dz82mli+x6wAF3sMSD/IpORTXEZ8SZL6T92F68arzP1H+/8oTHdW0iAsu+5MEl
	 opiiHrxBS58U+bVOKpw9HCVYLr9CSvZgfzyMQinAkA5+GqbSBnM7A/pXV5veXntoh2
	 vKoOUbqdtCOgnF4iFY9Bu/nS8GwRRcSLwRF4EDUs=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Florian Fainelli <f.fainelli@gmail.com>,
	Thomas Bogendoerfer <tsbogend@alpha.franken.de>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 0140/1059] MIPS: SB1250: Validate and update IRQ affinity
Date: Fri,  4 Dec 2026 18:54:31 +0900
Message-ID: <20261204100647.845128940@linuxfoundation.org>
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

From: Florian Fainelli <f.fainelli@gmail.com>

[ Upstream commit 456c965ca46c59a4a241c755e6565fd883a522f4 ]

sb1250_set_affinity() selects the first online CPU in the requested
affinity mask without checking whether such a CPU exists. If the
intersection is empty, the resulting CPU index is invalid and must
not be passed to cpu_logical_map().

Reject affinity masks containing no online CPU with -EINVAL before
accessing the CPU mapping or interrupt mapper registers.

Also update the effective affinity mask to reflect the single logical
CPU selected as the interrupt target.

Fixes: 421d1563c662 ("mips: Validate online cpus in irq_set_affinity() callbacks")
Signed-off-by: Florian Fainelli <f.fainelli@gmail.com>
Signed-off-by: Thomas Bogendoerfer <tsbogend@alpha.franken.de>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 arch/mips/sibyte/sb1250/irq.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/arch/mips/sibyte/sb1250/irq.c b/arch/mips/sibyte/sb1250/irq.c
index 2f08ad267a11e..d7a656cd7ec0c 100644
--- a/arch/mips/sibyte/sb1250/irq.c
+++ b/arch/mips/sibyte/sb1250/irq.c
@@ -76,6 +76,8 @@ static int sb1250_set_affinity(struct irq_data *d, const struct cpumask *mask,
 	unsigned long flags;
 
 	i = cpumask_first_and(mask, cpu_online_mask);
+	if (i >= nr_cpu_ids)
+		return -EINVAL;
 
 	/* Convert logical CPU to physical CPU */
 	cpu = cpu_logical_map(i);
@@ -103,6 +105,7 @@ static int sb1250_set_affinity(struct irq_data *d, const struct cpumask *mask,
 		____raw_writeq(cur_ints, IOADDR(A_IMR_MAPPER(cpu) +
 					R_IMR_INTERRUPT_MASK));
 	}
+	irq_data_update_effective_affinity(d, cpumask_of(i));
 	raw_spin_unlock_irqrestore(&sb1250_imr_lock, flags);
 
 	return 0;
-- 
2.53.0



