Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796383491;
	b=K40jsZ9Rd9SCG90GogI7X5HjTnTIHjBwqRm7QnUdWmsMSC1+CmU5Rw58QFYnlRtkcGh3
	 hVTOKSAXn4hWiQ3xL/XkvjOdcDDJPc+FgRJc6lRLPAH/YuXvcouunlX8YgEGgBZykGfSn
	 oU4bcmEEeq8JL4VBEdDi/cxXCU6KbZPeqsI1qzMP3jPD1SJFNDUnmsauDoBI9BZ47Pe81
	 0ovdewrU2QL/uHadZ2hCwulqw3IDKEXu+4elbGVOU5UofH1SZROFsL8iKZJeFV7o3lnJa
	 uCyPsAvrDzrsDR/DfOoIBEWYD6zenA45ZJBxmffA3BH0N8xpvJAeqKmkTjMm2zl2nUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796383491;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=6GiXv9fSuJ1CRV8K8/cjWSvJ7uSqQg+L7JjUDhRPHOQ=;
	b=ph5DwetWtM2nstTlw0XHDW+zS6xUjCGjlFrKyjFD71TRxAH8TdbQ7VCmtwQHpAG1+FgH
	 bJ3xw+oLcac0AXUAGOxrkLX124cjDeV8EgXbDrXobffZOo26+9prIEaSyaTx+2gpodDG8
	 AN4kyO2BdSVVs00VBvtx0RaQVUa+oH2+2tsEMt+A1H3aqgRrpsCFP3S9X+ZF72zEZ2eMt
	 SmIRH1/whhAYMr9Pnu/kqlsrn8ewHQRn71Bh6qXeJIXCjTOvJMRSod14oVwXJiFN1IovD
	 dhF+ZXKHxYbXfEbc5LRK3s8nnaCQPiVOqVyL1myooUiZ2I0ZXrDhhDX6JY2YejQcTkw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Uh4bHZnS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2BFCE606A332;
	Fri,  4 Dec 2026 11:24:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Uh4bHZnS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 672F11F00933;
	Fri,  4 Dec 2026 11:24:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796383490;
	bh=6GiXv9fSuJ1CRV8K8/cjWSvJ7uSqQg+L7JjUDhRPHOQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Uh4bHZnSllvujYKB7Ao08JiNOwwjiiBtYP1b5SrENeAtvCzyJ6otBItO6mUUXpkOU
	 YlqUUFTtnRXbFFqwifnnGi6fFPgts95SwhXH6b4mUOneSDFahCx2Yn29cpT13bNt/H
	 vpl630PUCyOmCzBJpYeNuw20hvw7ml3AxOFECRWc=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Randy Dunlap <rdunlap@infradead.org>,
	Jim Cromie <jim.cromie@gmail.com>,
	Linus Walleij <linusw@kernel.org>,
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 246/555] chardev: GPIO common access methods: repair non-kernel-doc comment
Date: Fri,  4 Dec 2026 19:04:49 +0900
Message-ID: <20261204100618.545585292@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100603.988357525@linuxfoundation.org>
References: <20261204100603.988357525@linuxfoundation.org>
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

6.12-stable review patch.  If anyone has any objections, please let me know.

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



