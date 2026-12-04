Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796381941;
	b=KzqAzbogA0QYs/SfgNxYfpK/O7pbqJFdoal04Fim1MXWDgJGZy6HSCjlRQd/2nQyrYeU
	 WwE0sPhOu/1NMiEUs/b1jxw7pLqJsNAFh7PHj/XVtFl3GDT7y6Z3GeQlicsup3Qf8BXZJ
	 KLu3PH+UXgDcLC2Wq0ZyYw2qHjDFiqMx8dmBGgbE9Is2/u1SzTDaF+YrVitXuYGls7eCM
	 bIACwHyf7IoRXuMR6HPzdcy6kU2LYPk68RZv19t5gcZfTVoc9pipEigPci2qIR/6+45LG
	 4ToIDNbZQkiBCCvQA2UQwBsTBaNLuvxuAMe+qi9EY3uFJCkukVxc2xYGZS/aiiv6tpg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796381941;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=9oRh1lFTd4b/RHwYq2oFhs/yw/fbymvn+A/wHBmsXFM=;
	b=VLlY0kTjZxmQ5tNFGjsxanx0z27qe+i3YO/+czEKrAzZa43/xh2ewktjZ4NYuN5doYjz
	 bxL4bFsHpWjUyaX9UAkqa/LzKrC9A9vDG+p0V8PF9UaPfVEHgEcV0AYSaRWfcHPjS4vDc
	 OJPirljBY9tpW9XjdZHjglgXwdED+eXPNTfFesP+7Jj77Dk4t/EWDmOrG+Ip47v1PrdrZ
	 p0e6AtZhIsyZxCNY055VV0ehDSlKmpginIsn1K19STQdabbsJ7IANf0Qhnje8zg6dzadt
	 kgllhQXegR+4xbeIMaHND9W8/KqAUSRdyOHndY/fPfp5JLZFx8Vo2Gl7FYDePSDFfjA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=UgK0T40A;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45F18606A322;
	Fri,  4 Dec 2026 10:59:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=UgK0T40A
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AE8A91F000C2;
	Fri,  4 Dec 2026 10:59:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796381941;
	bh=9oRh1lFTd4b/RHwYq2oFhs/yw/fbymvn+A/wHBmsXFM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=UgK0T40AzTqKB+jTa74XjhfPTYlpzZ5+iaz8jlWxcLVX7826HkwZ56tbbx7d5wYbO
	 RKLH0sHauThQLbLPkopiyjhmxOQHPFW/bC3NEEfBOrMPHcS5TmEvjEqEDzQHhNG1bQ
	 VxEdIFGWp66nq2Z+5BoPrPorP6h8oxtod2nUd3oc=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Randy Dunlap <rdunlap@infradead.org>,
	Jim Cromie <jim.cromie@gmail.com>,
	Linus Walleij <linusw@kernel.org>,
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 240/703] chardev: GPIO common access methods: repair non-kernel-doc comment
Date: Fri,  4 Dec 2026 19:02:19 +0900
Message-ID: <20261204100634.191445467@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100627.522266145@linuxfoundation.org>
References: <20261204100627.522266145@linuxfoundation.org>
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



