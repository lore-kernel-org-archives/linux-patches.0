Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797868586;
	b=UJZVVBy0vkFgUfzzUO72CCG9S+UafTJkIAWHXdG2eZ+lreUFB5aFE9M1sUjKWVnLzPgc
	 WNmoVqt3/ZAf5mbalByMCtrBHnDVlp5+GZKbjDEbXHK6RZyyWGLA/uzQ4f1ha4CLl1Cdg
	 bVGuXwnDnh9PNHMiOW/K0Q51tN/HhhmaXLkpNu4sWzvHA8Z11sRtPlU6PjTjVKLfBkV9c
	 C86uUOsvOGD/3VkTxgDe//h4nH0ktN8wh/gORNIiorLabI68FtqbaUZYWeTDqZYlCyqNE
	 NvzN4hg352AxXCHrO425krLu5iPSKQff8sjcxtr6SljRO6x365BWqiXpRcYbPdy+C3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797868586;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=zazxMDT1nyclR7Sb1KokVOxUrPcjTkn/M8D5kSbGLZY=;
	b=EueOL+Tpl3EAWSP5mn8HEvwMwzlkU/6giLB0U1xlNhzUOfY4nKPueajOruI7lGA38NMq
	 5ACzdB5Fj1P8EGKpxz+DQEgRIrXK7JB8uF/K2XHrzTaowv1X2h+Nfczdf/bbrRqUtwo9p
	 H/QDZhSXHfdNtkFtZGN7QCvITnKXc/yT2dFZx65dP/0G1gGezZPVlto+7nBXny4zFKrDi
	 saRn0U3iBPZ6Gz4ZHwxbbb/aRzi01vdi7u3A9PEwhWNxqOS+LapBl5boEDb5axSm94aA/
	 3nRZhBnO6Bzm++1xv+mmdJrnFYgdzG36OeHrDNOlVOQpf1RkeLekea2D6HilSwsrySQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="XEdhO/oq";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0403606A31A;
	Mon, 21 Dec 2026 15:56:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=XEdhO/oq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E0AF61F000D9;
	Mon, 21 Dec 2026 15:56:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797868586;
	bh=zazxMDT1nyclR7Sb1KokVOxUrPcjTkn/M8D5kSbGLZY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=XEdhO/oq0U6f9EDrLGB14QHjOfNE8U/6j9ftB5Cv8DnM19WrISggPnS5fSIsi++sg
	 pF/Wj2YrK49GYKl5Fh0/36ifMHeUVN/q2L/mG3VQdYYeeJWIt5w7pl0P43BI++FFZN
	 bzmaAHKEJbepbfzHGbFYVLE8dFrMiCj7KxY/cmY8=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	YuanZhe Liu <25031212351@stu.xidian.edu.cn>,
	Linus Walleij <linusw@kernel.org>,
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Subject: [PATCH 7.3 029/359] Revert "gpiolib: remove redundant callback check"
Date: Mon, 21 Dec 2026 16:48:49 +0100
Message-ID: <20261221155106.689749115@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221155105.993400613@linuxfoundation.org>
References: <20261221155105.993400613@linuxfoundation.org>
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

From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>

commit e57842b1326c864a0d91c6bc8531496e8b70d948 upstream.

This reverts commit 471e998c0e31206ff0eac7202b2659698cf9b46e.

It's become apparent that we cannot reliably provide the
.get_direction() callback for all GPIO providers and external users of
gpiod_get_direction() trigger kernel splats due to the WARN_ON() in
gpiochip_get_directon().

Restore the non-warning check in gpiod_get_direction(). Return -EOPNOTSUPP
instead of the -ENOTSUPP used before, as the latter is a kernel-internal
error code and can reach user-space via gpio-virtuser or gpio-shared-proxy.

Cc: stable@vger.kernel.org
Fixes: 471e998c0e31 ("gpiolib: remove redundant callback check")
Reported-by: YuanZhe Liu <25031212351@stu.xidian.edu.cn>
Closes: https://lore.kernel.org/all/20261205165253.4264-1-25031212351@stu.xidian.edu.cn/
Reviewed-by: Linus Walleij <linusw@kernel.org>
Link: https://patch.msgid.link/20261211-gpio-get-dir-no-warn-v2-2-6da3cbf3896f@oss.qualcomm.com
Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/gpio/gpiolib.c |    3 +++
 1 file changed, 3 insertions(+)

--- a/drivers/gpio/gpiolib.c
+++ b/drivers/gpio/gpiolib.c
@@ -479,6 +479,9 @@ int gpiod_get_direction(struct gpio_desc
 	    test_bit(GPIOD_FLAG_IS_OUT, &flags))
 		return 0;
 
+	if (!guard.gc->get_direction)
+		return -EOPNOTSUPP;
+
 	ret = gpiochip_get_direction(guard.gc, offset);
 	if (ret < 0)
 		return ret;


