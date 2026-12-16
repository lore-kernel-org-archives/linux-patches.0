Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797439888;
	b=esvR50JdZhdXTUhHurf2IP7qukse0Cnngfi8EH6F6pEldjG5LqrZRaEt/XTCdPCvROIr
	 YV9B/6Ylnh4TxXoTA1Lm3/DfpmLOMu/ssctUtObgvLyJY1jWPFls9AGiyKPGyEzOFs1BC
	 YH3Mf8rQE/KIB17Qo+3a80PQyt1C9gN1ukirOTrYeZCFgOG+gZmkJmrwVrlQulIplbrS4
	 YQf9YfEMJe8eZZwqk6uRHvOdlZJfdhwx/MvrgLXO7FPzHmec2rVcwkVqGgjBwqx+ERNVP
	 Vh0VYf4a6fRH0XBh4RHDJZorvdpaaaey8belZ+caraCCxhbmsifL8rJjO8GKKfoURaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797439888;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=zcbpAad4s7q1F5/DxtxKQovg4DMQ2g5BxQ8DMniiWio=;
	b=4i3EhUZrVAdUYlpmlPMSKTIT+wtm9L6096Ef7Al20c2UpA5Cq7obRM92Kobhy5Iclywj
	 mR7q0UCBuR4DAG59/vqHoTRfw3ZDgu4LKcb/I0A3zDxCBxk1yK4a7JQytTu/fU3T/BBV2
	 QhSiHOUxKIjAtAhy3/91ALPYM3HBiIqsJ3OEo2gQNYUJqXWhV9iuVOspBJZmTaa5FwTHi
	 cLoqoCG+wibJdV0+fvlU9K2Nu9z6LK3YOISBuOnwgUWUKvVAHjZ2t+Bmv7o3zWPlGhcaY
	 SYI3KSjRNoazqbAnjzlMXV3u+hmumeiE+5X3VN/AUDnfTRr+wMMi9N7GLxY44M43qgQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Y9Q+0XY+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB07C606A320;
	Wed, 16 Dec 2026 16:51:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Y9Q+0XY+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 279621F00936;
	Wed, 16 Dec 2026 16:51:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797439888;
	bh=zcbpAad4s7q1F5/DxtxKQovg4DMQ2g5BxQ8DMniiWio=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Y9Q+0XY+8L5R3dGj3PdJ+cNSG21r4fKcAUvA34GXWqSUwBPL4gCwa7I874y3SDOYr
	 uBF6qfOm0jXSGz9CEpJbV7EyCskq4BnDB5/BiVRX3TyNZymkiq+6w0GlYcmIppHMvV
	 JbCOe0ofxhzR06ieU3qBltCH0JruzHrpwUYwRw8c=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Yuwei Chen <2522445001@qq.com>,
	Ulf Hansson <ulfh@kernel.org>
Subject: [PATCH 6.18 840/986] pmdomain: samsung: fix device node leak in exynos_pd_probe()
Date: Wed, 16 Dec 2026 15:51:39 +0100
Message-ID: <20261216145349.056188958@linuxfoundation.org>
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

From: Yuwei Chen <2522445001@qq.com>

commit 249b101e717607a60904d46101916133997e3ceb upstream.

exynos_pd_probe() looks up the parent power domain by calling
of_parse_phandle_with_args() but never drops the reference to the OF node.
Let's fix it.

Fixes: c09a3e6c97f0 ("soc: samsung: pm_domains: Convert to regular platform driver")
Cc: stable@vger.kernel.org # v6.6+
Signed-off-by: Yuwei Chen <2522445001@qq.com>
Signed-off-by: Ulf Hansson <ulfh@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/pmdomain/samsung/exynos-pm-domains.c |    1 +
 1 file changed, 1 insertion(+)

--- a/drivers/pmdomain/samsung/exynos-pm-domains.c
+++ b/drivers/pmdomain/samsung/exynos-pm-domains.c
@@ -153,6 +153,7 @@ static int exynos_pd_probe(struct platfo
 		else
 			pr_info("%pOF has as child subdomain: %pOF.\n",
 				parent.np, child.np);
+		of_node_put(parent.np);
 	}
 
 	pm_runtime_enable(dev);


