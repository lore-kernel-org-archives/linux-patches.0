Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797444742;
	b=b2ZAU6WVX7cEgvNrcreSwG3yBEFqgrcSwFipZ9/nSae0otY4wwmbEcAlxB0QNeCDl1cc
	 fo+nCsjAx9u6yRC267QycSPdKDYhC8EM9O7SCNiAEBVSV2kq/Jhy01ZI9eZJB6HWIrwuZ
	 sfJwovKwttIpYidyu7PNoGgQP0kHJAKNw3XNWHYtbMyailF8rp91Pb/EjHN3id5ulI+6L
	 rUKeTdrJ7FzzGclHMM71MFGWF41UT9f8c+VjyE/TO6w3MmJFcCEKh1r4Fc247gRcZ0yQs
	 Tx/7c8oSh8bZcV3w9zW5rtStltiyadQlgnkpbYld+H7ZLAGzZf5ZCAdBmSFRH9wgx7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797444742;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=nYkim+vcMq5H0DhxFWNa9bQwaDTHFazzu4fhuawAQSQ=;
	b=SuIVO8vw+Y1ygjz9hJtvRcfR6Gj6st0IJ0G8jXRyy7//lH8em0hsxGnsquQX83W9uE3v
	 bfPUa8hcNnV5Poc8qFgRrlLoOMMBCBLK0gbOMHoiMU0BpqMq38j9ef/ctFDxB/bkr3Upm
	 OYLzS5Pj0U3zWUQX9aWsQo4lXwRe2aUFNru74MCKNFvdbTwKab+ipKrdL6FTcbh8pAPc4
	 r9e+dDGsEIGvk4Ue7/kJlG4Jhl+9/8cMPQuM5HYvti8tEestSYf+xIXsAaeqVsG3nB4va
	 o0afZ14wuTLhbVFRrtMDgMeS8IphRP/IbikRNn9oUvyjUGUBEsLImEpbpZ8n0ITaOvg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=lQ9upqYh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AFEDB606A684;
	Wed, 16 Dec 2026 18:12:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=lQ9upqYh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E7C191F00936;
	Wed, 16 Dec 2026 18:12:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797444742;
	bh=nYkim+vcMq5H0DhxFWNa9bQwaDTHFazzu4fhuawAQSQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=lQ9upqYh1uyE/N9yc8eMeP5Yk68Dt6McHSBrPjgZViLTl80STv+RrKRqEsL0smaOf
	 dhTZXJ46DENXcBwr7NhAr8eNY9H/+RAP49IKBRx9E4RsdNC3Vhzrp0Cpo9rGPvA476
	 X/6sS0dEKAHNkAC0TXEAw+UX6nl0IQDsrZTyIfjc=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Henry Zhang <henryzhang62@gmail.com>,
	=?UTF-8?q?Ma=C3=ADra=20Canal?= <mcanal@igalia.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 216/540] drm/vc4: dsi: Set the transfer result before completing the transfer
Date: Wed, 16 Dec 2026 15:47:53 +0100
Message-ID: <20261216145252.152786021@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145245.998752809@linuxfoundation.org>
References: <20261216145245.998752809@linuxfoundation.org>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

6.1-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Henry Zhang <henryzhang62@gmail.com>

[ Upstream commit 80ac6d197218c3399d66674167a4d7c9051a25e2 ]

On an HSTX timeout the interrupt handler completes the transfer and
only then sets xfer_result to -ETIMEDOUT. The waiter, which may run on
another CPU, can wake up and read xfer_result in between, still 0 from
the start of the transfer, and report the timed-out transfer as a
success.

Set xfer_result first. complete() orders the store before the wake-up.

Fixes: 4078f5757144 ("drm/vc4: Add DSI driver")
Signed-off-by: Henry Zhang <henryzhang62@gmail.com>
Link: https://patch.msgid.link/20261028164539.3471833-2-henryzhang62@gmail.com
Reviewed-by: Maíra Canal <mcanal@igalia.com>
Signed-off-by: Maíra Canal <mcanal@igalia.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/gpu/drm/vc4/vc4_dsi.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/vc4/vc4_dsi.c b/drivers/gpu/drm/vc4/vc4_dsi.c
index 32a631ebacab8..c8fa146b75685 100644
--- a/drivers/gpu/drm/vc4/vc4_dsi.c
+++ b/drivers/gpu/drm/vc4/vc4_dsi.c
@@ -1482,8 +1482,8 @@ static irqreturn_t vc4_dsi_irq_handler(int irq, void *data)
 		complete(&dsi->xfer_completion);
 		ret = IRQ_HANDLED;
 	} else if (stat & DSI_PORT_BIT(INT_HSTX_TO)) {
-		complete(&dsi->xfer_completion);
 		dsi->xfer_result = -ETIMEDOUT;
+		complete(&dsi->xfer_completion);
 		ret = IRQ_HANDLED;
 	}
 
-- 
2.53.0



