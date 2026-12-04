Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796387880;
	b=oX1fT2TCGqPshjfIMEVtuE68F4faKJbZyTf4j55e520uYgB2dnRHOImi9ACX++mmSeXu
	 fg8sAvitMoTCiOraGPFJAjBLQ0DOAK8HamUSvi7GeZi1QGfQWVfHaHxybm6itzVuMq9jj
	 rMorieHm7Y6pBjVzINrH01Yy9+iUg5FvFXhi+NaUn6fD3z8jIR/CHQ/idVjRnWZVd1UQ8
	 4R3mmlvabV+PQweUyJ7CGclR5wye5VzNeIg/8CUoE1+hiG3pAMNCeHxaXGKOCYb8d2vuO
	 tDUGU9PR0A/eoGqrQW7cCFdCm/ofPSGfojQKJA/uv1pZwbz/4EXsNbUC41/isDJ/PQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796387880;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=1zrJCq9B+HWzInYMkLiUKWYc9Z+iiO5Fl9OR0yw9jck=;
	b=rrDanQiE75ifzgoW6h6Gq0XpAh8pVgRc17ejiOt0u8x7dXlNbLFSL6DKEboTaE7Ef8+p
	 dA+XEqATCqblNLwcyUc2pDKr0XyTCN5OLWzeEs/8Cp51vXj0gNPDv+XoFa5c6zhLEtBf1
	 kxFP6PVliQmA3WAkNxG2AVrnvMKsdCd05g2xL050FzB3+/+/xHLKehtCw/3Kh0ajVc3fG
	 s5IAtma9WgN5d7AD3TS9dKmvaxCiANBsDZJzTE9bKBA/HAzqzO5Kw9UKh+X0s2J1Wuvgn
	 ciXjuQcWHEegFt5tVr0gjdFfhSLOlIewfn12Vm4vQVlLo3EuwJIMyzgxMiuGOOXIDtQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=eDejcHn6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B62E6606A322;
	Fri,  4 Dec 2026 12:38:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=eDejcHn6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7D8871F000CE;
	Fri,  4 Dec 2026 12:37:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796387879;
	bh=1zrJCq9B+HWzInYMkLiUKWYc9Z+iiO5Fl9OR0yw9jck=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=eDejcHn6M1ihAnhEmWi7Ea8V7+F+dJUvhyRGcD0GAzE8Ekoa/OjBLCFesF2IygrEv
	 0/W1h5AO6v90KzH+Hormj3BnURGdU3WlqUCuPyYIzlIkVMP7YsXaWPxKKiGXFT/TSL
	 3Jh8EzcJ9eGSnG7kma1tBGouSH2pcVXVXGPFlUb8=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Pengpeng Hou <hppiscas@163.com>,
	Thomas Gleixner <tglx@kernel.org>,
	Radu Rendec <radu@rendec.net>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 0395/1059] irqchip/mst-intc: Validate the DT interrupt range
Date: Fri,  4 Dec 2026 18:58:46 +0900
Message-ID: <20261204100654.544471396@linuxfoundation.org>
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

From: Pengpeng Hou <hppiscas@163.com>

[ Upstream commit 16f25d326e5d3b9fd51bc5e3916ecbffbca63e7b ]

The driver takes an inclusive interrupt range from the device tree
without checking its endpoints. A reversed range wraps the unsigned
count calculation, and a range larger than MST_INTC_MAX_IRQS exceeds the
controller capacity used by the driver.

Reject these ranges before calculating nr_irqs or creating the domain.
Check the difference after ordering the endpoints so the validation
itself cannot wrap.

The issue was found by our static-analysis tool.

Fixes: ad4c938c92af ("irqchip/irq-mst: Add MStar interrupt controller support")
Signed-off-by: Pengpeng Hou <hppiscas@163.com>
Signed-off-by: Thomas Gleixner <tglx@kernel.org>
Assisted-by: gpt 5
Reviewed-by: Radu Rendec <radu@rendec.net>
Link: https://patch.msgid.link/20260920034236.16229-1-hppiscas@163.com
[ sashal: Kept the branch's kzalloc(sizeof(*cd), GFP_KERNEL) context line instead of upstream's kzalloc_obj(*cd), with the added range check otherwise identical. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/irqchip/irq-mst-intc.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/irqchip/irq-mst-intc.c b/drivers/irqchip/irq-mst-intc.c
index f6133ae281556..e30c91ab4790f 100644
--- a/drivers/irqchip/irq-mst-intc.c
+++ b/drivers/irqchip/irq-mst-intc.c
@@ -259,6 +259,9 @@ static int __init mst_intc_of_init(struct device_node *dn,
 	    of_property_read_u32_index(dn, "mstar,irqs-map-range", 1, &irq_end))
 		return -EINVAL;
 
+	if (irq_end < irq_start || irq_end - irq_start >= MST_INTC_MAX_IRQS)
+		return -EINVAL;
+
 	cd = kzalloc(sizeof(*cd), GFP_KERNEL);
 	if (!cd)
 		return -ENOMEM;
-- 
2.53.0



