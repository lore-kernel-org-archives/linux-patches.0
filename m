Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796911108;
	b=GlBP2qHWimztky6JNS8AN+vJcBRe4vZ65ZIZSOEUQHc6EzckFeHKzCSu28Ih+6t86q3Z
	 GEBdhssSDh35TJhPPt56fMeDf/vV2xUETz+249Jj1jkGI0FFRTMbGvKnJThOJOgPvoo1h
	 PBlz/7vxQnLGtvuwtsbF8yXRdn41pL+AtPdZi+v6KjC6uRQs/1qMG1LfFTHToLG3ADXzk
	 L9yPssPwGidlPEAmGy67ziN4LoDybj6XBfAjVX28uECuof4vBEVExR02iJw7VoKyBlIAK
	 +8cHrkIT21l+FIqgevI8FKTmG7kxrCkzusB2wzpNrR5mP5z9/jyf050HTLaIxvSA/4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796911108;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=wRC2F9K8MAVRdj4TnQbjmFjMjhY7WYgnZEu1LN0TnXI=;
	b=y7ZHLjRbRrprlbZAiTwgVtmZ0+E55YgzkZTkK16DJ5hTgxaIohhU/AVakI5uJoGDtadg
	 wMZvERvBGF/oBTJrg1fQFwmdh2wlt6g0uDrO4mytsl87k4Z+2AzwPAoMYcoLSLeOslaR/
	 xaRI4zL4xf1FcaEKAlIFpq7AoFzwqePwblZuGYhJUfff4eBUa4S7RyBwCuYjRP0+hu7OZ
	 45HQMVpOtshZQXKGChgIt9F76DjOkanZCRFdwaQhyczfbsHFmaoqNTZj9fNAyHrse8xXH
	 o0xNZa9Qy7B5m8HN9TwME+ca6eYj4njVjR1gC/dxstQtLV71OpLUXWjNQyi6exYorKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=rel0c9GG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F32E5606A329;
	Thu, 10 Dec 2026 13:58:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=rel0c9GG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 291521F00A13;
	Thu, 10 Dec 2026 13:58:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796911107;
	bh=wRC2F9K8MAVRdj4TnQbjmFjMjhY7WYgnZEu1LN0TnXI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=rel0c9GGbmklqrOB1HbqxU7u27Xx5RyLPqstaE26D9cb6xwL92h0pFxUi60hJnXeY
	 5mHQujzpvvUdxDkROTF2SsNkUSpA8dqcXlnt3OgkNwd4rEXKO/xuAWN4MeQKrvtNSB
	 CQtSzlBhfRdQyW4t5uLdUM1c/fGt8mk3UiZMSb6s=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	"Baek Kyu, Kim" <pocj8ur4in@gmail.com>,
	Linus Walleij <linusw@kernel.org>,
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 350/509] gpio: avoid undersized array bitmap in get fastpath
Date: Thu, 10 Dec 2026 14:38:17 +0100
Message-ID: <20261210134032.625772834@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134023.226654407@linuxfoundation.org>
References: <20261210134023.226654407@linuxfoundation.org>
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

7.3-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Baek Kyu, Kim <pocj8ur4in@gmail.com>

[ Upstream commit 539b7b053a247ccc6cd2eec6978d794730cd6d64 ]

The array get fast path passes the caller's value bitmap directly to
get_multiple(). The bitmap is sized for the requested array, but
providers such as gpio-sim process it for the entire chip. With a
128-line chip and a one-line array on a 64-bit kernel, gpio-sim's
bitmap_replace() reads and writes two words when the caller has
allocated only one. The second word is accessed even though its mask
is zero.

Use the existing per-chip path when the chip needs more bitmap words
than the caller provides. That path uses a chip-sized temporary bitmap
and copies only the requested values back.

Fixes: b17566a6b08b ("gpiolib: Implement fast processing path in get/set array")
Signed-off-by: Baek Kyu, Kim <pocj8ur4in@gmail.com>
Reviewed-by: Linus Walleij <linusw@kernel.org>
Link: https://patch.msgid.link/179599846717.10686.17869004160600605139.c258-v2@gmail.com
Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/gpio/gpiolib.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/gpio/gpiolib.c b/drivers/gpio/gpiolib.c
index 67d68806310ee..85e014d7a1ff8 100644
--- a/drivers/gpio/gpiolib.c
+++ b/drivers/gpio/gpiolib.c
@@ -3543,6 +3543,7 @@ int gpiod_get_array_value_complex(bool raw, bool can_sleep,
 	 */
 	if (array_info && array_info->desc == desc_array &&
 	    array_size <= array_info->size &&
+	    BITS_TO_LONGS(array_info->gdev->ngpio) <= BITS_TO_LONGS(array_size) &&
 	    (void *)array_info == desc_array + array_info->size) {
 		if (!can_sleep)
 			WARN_ON(array_info->gdev->can_sleep);
-- 
2.53.0



