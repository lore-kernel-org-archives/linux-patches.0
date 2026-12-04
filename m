Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796389059;
	b=N5b9JQJ1BPZZRd5GOqi0PFlVGV+U8j3fNjkTUTnHpqhT+fT7wABPRitcx7hkbT2pZ+yo
	 vEYP/aQN5ZQdolYcYxmReorb5ckLefs3KLYa89rV2fzoHaPDcQ21oZDGxwhFk6F396FLo
	 oenTDCknlTjp6WVBDmPIzF4z0+mzoI8+LbrWw0R6EYMzj9gLm/PpQUwPX6a/73y/PjZLf
	 kAOP3fGfQpfkOPQpU47Jz3DEjHbHbXcWVa6X+5owVcinzcew44U+NFq1PNtQuN9DZZnYb
	 24ea+IGfSUrXWGc8wGnrlFWrGTxNY9jLpcq47WkMlqazLO/bzIH9Gwo0gn80W+peJ+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796389059;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=kSVPOPMbmgB+r898LO21pbwIfJ7/mUMg3QTzTEuRvWQ=;
	b=gMdsfuwpkepgFkIr5D8taldssUJZHdEQ+FmgLXj7TcjQ1l6oyBIXsW+VUgJd/FM2hGo+
	 KL/Sdmp6gmd+y3288xm6Ae5vCJnvHp8SOfa1QCmDUZ+6nsOLKb4APMq9ebTTwUC7xGHm8
	 4LwEnhyp2sBhNwPW5N+38il6Mpbp7mrLj7xLv5t61qZormw0MfSkBlQJ5S80akrlk9oDQ
	 c2KY+VqBZlH+J/vi2/oL7JtwjqW6dp4LBynBbTr+C5O9pnAB1ktOAwjCacND9nD7+5XXD
	 481BxpTudLjtSc/wKlM8uBuP9a8m9kYyjFggCWWe1+dbNbpNgM55UG+3DDAPzIOZePA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="H/8FSQLO";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B67A606A332;
	Fri,  4 Dec 2026 12:57:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=H/8FSQLO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 352591F00A0A;
	Fri,  4 Dec 2026 12:57:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796389058;
	bh=kSVPOPMbmgB+r898LO21pbwIfJ7/mUMg3QTzTEuRvWQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=H/8FSQLOdUfPe35vlRcviyVcKB8sCB+JQClGWZxeCC20F0BEGwqKd16/3kFFOwO/B
	 PY0D4hJbMN4E6FxEhiHUy6h7KKNULlrwZL98bFzHYaO530ZiYhYlM3C/2zz2WWxnyB
	 bq7vlfsbE8TkAtNuskaWkXYFWF/2PH6WEplb9DMI=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Randy Dunlap <rdunlap@infradead.org>,
	Jim Cromie <jim.cromie@gmail.com>,
	Linus Walleij <linusw@kernel.org>,
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 0852/1059] chardev: GPIO common access methods: repair non-kernel-doc comment
Date: Fri,  4 Dec 2026 19:06:23 +0900
Message-ID: <20261204100706.096124561@linuxfoundation.org>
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

From: Randy Dunlap <rdunlap@infradead.org>

[ Upstream commit d4dc896fa2bdfd7d1a78911598a0fa3e3c831d92 ]

Change a "/**" non-kernel-doc comment to a plain C comment "/*"
to avoid 21 warnings like these:

Warning: ./include/linux/nsc_gpio.h:2 Cannot find identifier on line:
   nsc_gpio.c
Warning: ./include/linux/nsc_gpio.h:4 Cannot find identifier on line:
   National Semiconductor GPIO common access methods.
Warning: ./include/linux/nsc_gpio.h:6 Cannot find identifier on line:
   struct nsc_gpio_ops abstracts the low-level access

Fixes: fe3a168a2ce1 ("[PATCH] chardev: GPIO for SCx200 & PC-8736x: add gpio-ops vtable")
Signed-off-by: Randy Dunlap <rdunlap@infradead.org>
Acked-by: Jim Cromie <jim.cromie@gmail.com>
Acked-by: Linus Walleij <linusw@kernel.org>
Link: https://patch.msgid.link/20261123004501.1771603-1-rdunlap@infradead.org
Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 include/linux/nsc_gpio.h | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/include/linux/nsc_gpio.h b/include/linux/nsc_gpio.h
index d7a04a6e3783a..342ce97975e8a 100644
--- a/include/linux/nsc_gpio.h
+++ b/include/linux/nsc_gpio.h
@@ -1,5 +1,5 @@
 /* SPDX-License-Identifier: GPL-2.0 */
-/**
+/*
    nsc_gpio.c
 
    National Semiconductor GPIO common access methods.
-- 
2.53.0



