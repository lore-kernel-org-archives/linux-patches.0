Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796380271;
	b=2pbIZRaYAtEcKNkswqAK82U27wiaNTZWP0vuUVpOHQXOeF1xHZyPT+goWDIhpOrcCYKN
	 kTOtbLUAA8ZlGHzD+ZU1chvH3maBD7fgCfayR00Ws8FuvYFXZNiUrVqDK2Saex6wOsHrW
	 zjpUMif9oOZ5ImME1C+JGk1kiwQYs0Co0s+lww6Ru9JYJyt5QcdBAXYfOH27kpX/nQ7Ai
	 5tKoJRZQPS6sw8UWXuYAxDQH6+RrpQg2NQaUqqbXj2lp4ICpIP7pXhHUSCq54Pc3ivZEL
	 pOORaORqBwsJNykjLXDS8fyPVOx/MmakvCw0k6KWF4SoPc9Undqt9qUmCjcZKLTCeeQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796380271;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=NHvYqQBmgryvhSoKghTc0X2GWXL/t9V65Xo3V1T3WN4=;
	b=LovoC5zIR+xBUA+upBg2M/e5DFg4/xGLBy5ish2LKnVPY6NZx7laA287hoqNdyclW7sH
	 0cGHceFMB3yedVNYVI8JVUotzGRLQciPZPDjlAYdWTTvZfDfJ9sxhmgQw+yeXg7MbePK5
	 Ft29ERLIrMrNeMpqTH9nQzPzmVmgQuaLH7p/2N+EprulhOnN/hdgUyjw5WZuZeByiddo9
	 4cen/LAxrBkQstSVkf4D8S1RccJQMMm8u1abxHQcnWz4CLD63/G/mTgWq+XbMlfA4zDnn
	 sMkZTiePFLxHMtOH+hn/+UE3SPnTgBPBoJIAVZwXWo/0PHEuhadPyFLwK9sLI2yMbiw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=XbH8kkLs;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45C26606A330;
	Fri,  4 Dec 2026 10:31:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=XbH8kkLs
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B144C1F000C2;
	Fri,  4 Dec 2026 10:31:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796380271;
	bh=NHvYqQBmgryvhSoKghTc0X2GWXL/t9V65Xo3V1T3WN4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=XbH8kkLsVbN0xT04XUUqTJbJKtSmicSc/4gPCKE1dlWJdlp3TqwThOWZQuMHMN+Ot
	 uM6rtIiRMogdxmRevkzPiBfng6on584A5OZVuGpCLZzomgE6R2D0+OfDvXrdD8utq8
	 9VAUye9Aj6eGy9CcLqn4JPQ0yemylcBwb/keh8ns=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Randy Dunlap <rdunlap@infradead.org>,
	Jim Cromie <jim.cromie@gmail.com>,
	Linus Walleij <linusw@kernel.org>,
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 201/742] chardev: GPIO common access methods: repair non-kernel-doc comment
Date: Fri,  4 Dec 2026 19:01:05 +0900
Message-ID: <20261204100640.425606186@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100635.034361255@linuxfoundation.org>
References: <20261204100635.034361255@linuxfoundation.org>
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



