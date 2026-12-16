Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797433825;
	b=vrc3hob7CT1qG/nlGix4TNGY385Dlq0Ps0nzwb3ScKI9k7bz+yHZNVEdRhkViMnMHPj1
	 NTjfUM30gR1Dh1ofQFIoBDjR6VKSA+COQQDc2gfzy50+CQyqQNkRzyVixOPxiu89rG61h
	 bsXcqZ1bn3Ue4Py4GpxoqzNRPF44cJY+0XdlZGKwYHJlwlZ/dbCj1Xl0tsawzB9p7IQi8
	 agH6C/ndmhvFH/eGE1dQWjmUFVkKXcreMTWQv0jJMrNaJ8Nc16hN+VoK4mowQHeRAOOjF
	 pKkJtdYdxFAFVt787XEIat7UNZO76u88PDbaf1KGt4vzExGvK+U3zirz+Mgk4Fa5WbQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797433825;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=Hxvbl9WJQG8Tcr14/+fM9KYK/E8yHkD2cbAc/MEaBkg=;
	b=VKSLv0+VCbyYFMZbzNv5xxVqd1HL8j2Ue0bPKUpElvfBXmU8yBrz3X/OuUyazdoMgKEy
	 J8SZvVQMTGNmQTWfDQaRYrYeemLAy7SvkT0kZ1Ic8Wd6ZDRTM9UNsbtxiVPYzmJRBdzih
	 e84pjIj4DxrXIbQDzh4wEmVqWvugGlp5rXuOYUsF149IHsOwC0KL4oZwvj4Y81owfLNwB
	 akPJbtgD3qgvCn2jXs1ix/b3kJ2nbuTqzP4fV6wNt37hzOFECoHX5L4WNilGa+XOWFDOF
	 vIo1bdv8IPEE6m/c3C65ogd+P3Q0oesoT7+fbduz3uSNgusMzIzp+oUQeTWxKrybfSA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=QzvuBUFG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32474606A326;
	Wed, 16 Dec 2026 15:10:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=QzvuBUFG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 84AE11F00936;
	Wed, 16 Dec 2026 15:10:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797433825;
	bh=Hxvbl9WJQG8Tcr14/+fM9KYK/E8yHkD2cbAc/MEaBkg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=QzvuBUFGxlT/4Elgwti9WQXS+ColxJjCC81x+Ij61/pUfr+x+LqzCWKz/zXKVPvj6
	 WJ8hcJ/U01DGSKdU5fk44jpbWC/F963z4RajQaxn+h8ex4D6RCAONNPe5Yl2Pwx9vN
	 JxqSqHyJKhWxs4EIl83sF4stcTpPA1EJjdyAPtLE=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Henry Zhang <henryzhang62@gmail.com>,
	=?UTF-8?q?Ma=C3=ADra=20Canal?= <mcanal@igalia.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 0334/1124] drm/vc4: dsi: Set the transfer result before completing the transfer
Date: Wed, 16 Dec 2026 15:41:15 +0100
Message-ID: <20261216145350.808694878@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145342.712504757@linuxfoundation.org>
References: <20261216145342.712504757@linuxfoundation.org>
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

7.3-stable review patch.  If anyone has any objections, please let me know.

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
index aff50b2c5846d..762929ec471f8 100644
--- a/drivers/gpu/drm/vc4/vc4_dsi.c
+++ b/drivers/gpu/drm/vc4/vc4_dsi.c
@@ -1527,8 +1527,8 @@ static irqreturn_t vc4_dsi_irq_handler(int irq, void *data)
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



