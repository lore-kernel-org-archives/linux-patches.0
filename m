Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796385869;
	b=IT8LEfvgydpMku9PQ0qHK1NBOQhdJRb0QzhfjoA16BmPFJEHu7JuF8aaeEWXpJsOu57v
	 Xso2g5gsycik4+xYyBo/UHviKz4hylZh0PmZBlEowmXBIzgrv0xMxCgHxPZ08kGMbVV0d
	 pG2CIh2Xpv7zQcOT+OwWg6oeDcj4YcN+oWXSf1UORJv5T9K6K1x7/AI8jA86+M+Rj1VLh
	 b7nyTww2s7cRQ2IBfopY+PzAhdZ51r6OgUjGye4IjoVMULSJegb0KnkakaHplbVFo2Ezm
	 xJ5pIXZU7RpSahnu3vUq2E4NUelsULdIkA5Fa0M+AXRe3fxb8hnnOFXOC/0r+EHDHng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796385869;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=PgT2AXHCJ7jcJNEjfPaDN5l8lJjjv8oW9HmGxcsxpPo=;
	b=SlE6G+l0E5nD1sGD8HUD7QFiw4Ujc23tPwihpzAX3sk7Wvm2VOpIS8hG23YyQ/ovbtiE
	 wV4BaA08CcYminoEgreTyVxXMB1R/HBmfWwVtSn6s3OK73PGB9z6DSdSKLPy3uocMu13Y
	 bNid4YBk8rfE0wgL3sHcJlH2mfDRnUHcG1haiSP74WdI0VbDd1ft9o08pCHioiNRxJpkG
	 +lv0h/DOxotpsTXWOrnO68eYsc+fiCVxMjRiB8ozyI9tE8jFIcDGvLHBRJw8T5SEd4iZI
	 UBpG5P3hBavhi7RB3Z5ErqPM/TK7KUBSn8O9Nrpg7uO+pOJr9V7FFoPFP9JjfbPYqdA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="JRZ/+xj4";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0AC4F606A32C;
	Fri,  4 Dec 2026 12:04:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=JRZ/+xj4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 47DAB1F000C2;
	Fri,  4 Dec 2026 12:04:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796385868;
	bh=PgT2AXHCJ7jcJNEjfPaDN5l8lJjjv8oW9HmGxcsxpPo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=JRZ/+xj4d6tTBpQMVzjAwU3iUahvVyktFocPJBj4IQ2HTJMQPweap5178kZ8wvj+M
	 eZUIWXUG6Q7QIo0DUZ/oOBwzLdZQ4fSUzv7xqCqGQSbNfAf3iTNEz6aV5HJYPKOe9C
	 yZ9pYHNGShhS7V6/mazrfzGb13brdwhmKGuulsyY=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	stable <stable@kernel.org>,
	Claudiu Beznea <claudiu.beznea.uj@bp.renesas.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 0727/1167] serial: sh-sci: Check that the DMA cookie is valid
Date: Fri,  4 Dec 2026 19:02:34 +0900
Message-ID: <20261204100721.010350177@linuxfoundation.org>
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

From: Claudiu Beznea <claudiu.beznea.uj@bp.renesas.com>

[ Upstream commit c3ca8a0aac832fe8047608bb2ae2cca314c6d717 ]

The driver updates struct sci_port::tx_cookie to zero right before the TX
work is scheduled, or to -EINVAL when DMA is disabled.
dma_async_is_complete(), called through dma_cookie_status() (and possibly
through dmaengine_tx_status()), considers cookies valid only if they have
values greater than or equal to 1.

Passing zero or -EINVAL to dmaengine_tx_status() before any TX DMA
transfer has started leads to an incorrect TX status being reported, as the
cookie is invalid for the DMA subsystem. This may cause long wait times
when the serial device is opened for configuration before any TX activity
has occurred.

Check that the TX cookie is valid before passing it to
dmaengine_tx_status().

Fixes: 7cc0e0a43a91 ("serial: sh-sci: Check if TX data was written to device in .tx_empty()")
Cc: stable <stable@kernel.org>
Signed-off-by: Claudiu Beznea <claudiu.beznea.uj@bp.renesas.com>
Link: https://patch.msgid.link/20251217135759.402015-1-claudiu.beznea.uj@bp.renesas.com
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/tty/serial/sh-sci.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/tty/serial/sh-sci.c b/drivers/tty/serial/sh-sci.c
index bbd0d0ae782b2..dfc6875332dc8 100644
--- a/drivers/tty/serial/sh-sci.c
+++ b/drivers/tty/serial/sh-sci.c
@@ -1731,7 +1731,7 @@ static void sci_dma_check_tx_occurred(struct sci_port *s)
 	struct dma_tx_state state;
 	enum dma_status status;
 
-	if (!s->chan_tx)
+	if (!s->chan_tx || s->cookie_tx <= 0)
 		return;
 
 	status = dmaengine_tx_status(s->chan_tx, s->cookie_tx, &state);
-- 
2.53.0



