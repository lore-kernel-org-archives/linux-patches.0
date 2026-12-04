Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796386421;
	b=dagacLpzFXqRUE+qRu0ck0WPixR+JkCWlssA8K44zt7Dpx9Mhnwe5yk8DQa8ECAi+R66
	 NiMTDVvOfNtm6Vhw0IyGWROCrtqg8z4f3XcanrDlnET6IyMxa0acDeLMyso6LLfLENhtX
	 wx1b3HHm1K6i45o0EGqcKeW48DzcBtiluP1Sk03ms0m+45Q9CFPJ6xcQWIjm5Fcj8h8gL
	 DC2FZMJAmbbHCAU7RnYFIEH3/VeETYn7o+RtnmwfDIytCNj4p/uLezJSv46jtSVFl87TV
	 4RBNFE5In/Eq+bDEOb77C4q8i/iiEyDWA+VUVTey+vrK/cVyCGZF4R7+ioC3Vxskjeg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796386421;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ouV82Mr14QkUbSyKX9XIxKY48iX+fnvNOIU9Pooh8YQ=;
	b=rdkXavubpqlt2PUaJC+3PIWkvotvpW3D5/ZKVzTnQ8cEjxo18X0E1a85Xavb3IKbI2oB
	 UXotpEfg0H06bPONF8woldTVKDFQF4fGVBci1bNhvNDxdt1vHgy+09i/lT9v2/UW67g34
	 /KSRACjQUINkm6xTJJj+APlOjvn2TU1mQTNbz9Ea+U6U50sx/Ciujyo1RPZ6sK9uAbo8b
	 vmwP7V+nkx7JsJ2Zi3fXU5W5+8lnDCYPl/4TF3Rif8H1VM++Xz/AXcJhr4jZymI5LGk6Z
	 h2UP6mQkbenUxOIWFZcAi0bej6LE5toEIN2brlozq30iOTqCuR5aDOxF64R87aRvicw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ByOGjVzK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8BD72606A322;
	Fri,  4 Dec 2026 12:13:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ByOGjVzK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 038A61F000C2;
	Fri,  4 Dec 2026 12:13:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796386421;
	bh=ouV82Mr14QkUbSyKX9XIxKY48iX+fnvNOIU9Pooh8YQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ByOGjVzKzD4TI79O5HMK0HtJghqchvgzkFuEYP+BiDv0b7XCaHWEmnVXo4lzrCaRb
	 YRMUAaetFYnnm+aUkzXmaT51nwFHW3YMstk20//7/rN5uYz02BpGGtc3mykIwU9CFR
	 o5EiKbK0AWD07JTwbUoE1J6dRsCWewI43PAPdX0c=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Randy Dunlap <rdunlap@infradead.org>,
	Jim Cromie <jim.cromie@gmail.com>,
	Linus Walleij <linusw@kernel.org>,
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 0938/1167] chardev: GPIO common access methods: repair non-kernel-doc comment
Date: Fri,  4 Dec 2026 19:06:05 +0900
Message-ID: <20261204100726.625672982@linuxfoundation.org>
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



