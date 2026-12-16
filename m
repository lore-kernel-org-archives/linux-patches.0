Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797441084;
	b=jHonjkUKKck52FRU/O2mocpe+F9V6Y5REj0aBUSoIG0llBOpdRKVxHhUst6q/MqHMqLw
	 p3zNm6jDRHDRt2PhpE9ZdHIXytZW+7G0f+2+CV9Re7Are3/Y+dThe9o4nbU0HLIIqtlLk
	 riOEqB1Lpn+LZkuZSplnZ30pk8aCdt3Ag50LuUmjV4h8QaAZcdhFjVyhtAWSDQQYKizze
	 Cvg2BaNFMPFuGt0bpQh8hocJ6ddv6PWV4SuAMmPCKVCLU7eFQKKm8W5PS4qnzHqPz2eVv
	 RtURBmg+rV9qJj6pZUdpZcX96lDpBsI7tc90Be6cyEKnGG6xZOPJ32bl9YeXiIGjqRw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797441084;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=WZFrxvV/pO9casIXG+UYNTJ73H3mjvrFnaYEJzgjn5k=;
	b=E2vlt9dlUCxByVwUCyzfvMh08OChaT0SPYZJUbVZOtJD1MpRGhPeAaGrC+j/NYSCr1wy
	 G86JsFj5CPXyY7OjVNkgo+6+/Lh87XLe0rifMhI9bRqZrT6TEtysTBboQQovGAiNfnUeM
	 x2GF5LRcCe6VqA+Ld8SmmOAofp+oOX0GGocautAlzreY9Npo1snyPu8PI3II7Wck/MGnG
	 7S48nnRCmSNYGP/mpg3Jnt7bwO5nvIH3DDg2TleEDPGxYysSNPYBs0u/BfqUZujMz5hku
	 ijA5me+qBAKXqE6EVTELlR5B/bEvGBCiJeU2HQ7DSoxMcFx2hXAsDlAsPSexY4Vc6gA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="gKZ11/8e";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D50F0606A320;
	Wed, 16 Dec 2026 17:11:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=gKZ11/8e
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 332921F01562;
	Wed, 16 Dec 2026 17:11:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797441084;
	bh=WZFrxvV/pO9casIXG+UYNTJ73H3mjvrFnaYEJzgjn5k=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=gKZ11/8eRpQ+sxmGSB1tNnL3gS6TUqshtFUL8tmaj63ytd+FTfeCPUOsm21mN5Of4
	 JjifbE2FlbqCMLdau8dLQXTQdHR/18BfI6IYZkkPbCxqcuYLmqD//WtXZo48D8Qae3
	 nsBUwG2QDIBPjsYaPrqrf7ePWDZ85r6c4imRl0Po=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Henry Zhang <henryzhang62@gmail.com>,
	=?UTF-8?q?Ma=C3=ADra=20Canal?= <mcanal@igalia.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 297/747] drm/vc4: dsi: Set the transfer result before completing the transfer
Date: Wed, 16 Dec 2026 15:46:07 +0100
Message-ID: <20261216145313.950351924@linuxfoundation.org>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

6.12-stable review patch.  If anyone has any objections, please let me know.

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
index f02c453acc865..9443f9ac15847 100644
--- a/drivers/gpu/drm/vc4/vc4_dsi.c
+++ b/drivers/gpu/drm/vc4/vc4_dsi.c
@@ -1528,8 +1528,8 @@ static irqreturn_t vc4_dsi_irq_handler(int irq, void *data)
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



