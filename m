Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796915494;
	b=LXkUlX6899IoNMrezYGEbSaJ4iojMgjfJH4BRG3i+QukK8yY7W4pgBibVrf36P/NLuDW
	 8cj75O2v26uClOZXsSoNbkOO3Tk/mDgXNONzBFRRzhcB8PXY0t8yIGe7Poq5kjpN+3CYL
	 XBLcSyKnX68hxaVY4LtYulzGsbb8U5RwnW+Sog2cDUdUTBXbtkvN3hF+w3PuaI/Y5SMir
	 dWOHbHxm72R8oQ+OYFJ/76MM4IJfV48FGpuJeRYIFGdKnoaVjamneRovWJajkXocoya+T
	 i7uhAJmDsg4c14xPxZm6suZxh1mu2o0OTd+Ee+rmEEeF0/3Ybx/1DKZsimuMSQ7lLEw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796915494;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=LTKY/8VsYwgexayndolet71xjitJXv6wH6VTAvV6O0E=;
	b=QQQUHNiqvrTp5vBwJqLnheFrtTglK7Fs7HLAH/Ck1+5UTfnX0SUwfYUf1T+aZxqCzWAu
	 8oO/t4bD9cXI3xhWmtv6AzHR4Ayv2FKyuUeAQkg3Kjwpdwju8crC4Rmqjs/oSyCU661qD
	 o/RCIsYBNvGx0Fqy4lPIcReJauU0vbXXHwCq0uG4cPxVI3KcVD1uQM7dZPHPgbXyPd8rk
	 /R+rBNFvXCkAIWKWWpi7Y563cu5pICc+4rinSBPqL/Gxu2onvetroNkxp8lmfrqOzBggK
	 VJRDkf4YSa6ve5htQqAylYWB3P2TUkud098NOENjzdfrHWn6nYRuIeC3bAd1nfYgl2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=qxWN5x+Q;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97F44606A31A;
	Thu, 10 Dec 2026 15:11:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=qxWN5x+Q
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E8EB51F00A04;
	Thu, 10 Dec 2026 15:11:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796915494;
	bh=LTKY/8VsYwgexayndolet71xjitJXv6wH6VTAvV6O0E=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=qxWN5x+Q+YHef1I6z/lYGM1MjpWtl7sXeT7dagWlOlCfLQRCD1k3P7jitX9XdsxGL
	 qwfFIzvZnruhefdFj9vUB6f33dL41of8Cg8Ct13SBTS8GTd6HwfSJ05UBx3gsWUX5B
	 1I4vq4NuFfbSj47XKvV48SKQboTac8MBVpV++mcc=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Stefan Teodorescu <fane@google.com>,
	Marc Zyngier <maz@kernel.org>,
	Damiano Melotti <melotti@google.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 052/502] irqchip/gic-v4: Contain VMAPTI vINTID to the expected boundaries
Date: Thu, 10 Dec 2026 14:33:20 +0100
Message-ID: <20261210134024.536309795@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134023.102649807@linuxfoundation.org>
References: <20261210134023.102649807@linuxfoundation.org>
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
index 0794bb3e89a94..8a786d95547b3 100644
--- a/drivers/irqchip/irq-gic-v3-its.c
+++ b/drivers/irqchip/irq-gic-v3-its.c
@@ -1934,7 +1934,8 @@ static int its_vlpi_map(struct irq_data *d, struct its_cmd_info *info)
 	struct its_device *its_dev = irq_data_get_irq_chip_data(d);
 	u32 event = its_get_event_id(d);
 
-	if (!info->map)
+	if (!info->map || info->map->vintid < 8192 ||
+	    info->map->vintid >= BIT_ULL(LPI_NRBITS))
 		return -EINVAL;
 
 	if (!its_dev->event_map.vm) {
-- 
2.53.0



