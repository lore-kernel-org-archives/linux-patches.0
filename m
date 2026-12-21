Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797869420;
	b=mH9jV9WUn77ZTt4l0gZllg+Deyid01gPH12ALi0lVCBEv1kV5s3x3DHRPl/gGWkDmtoi
	 ZQqhxQ4F+J5g2QtwPQ8G9Ci2ohpMBJzNWsZbuqoiLRSe5BacRwT0H+dEbH4xzoZaobzUD
	 GxX6BSIQOegedCXQDvcCjlMvrfEuI3T9UoKduQYrIu8oYHXLb7xXbENzmMgM1FzSyGwt1
	 3IibpdfjeLDYX43EiWrzUEL7lFSIDC4235mJzJhsiYHQnJIOMoo4bI7g1mMnFBRyHfvqR
	 KTZOJWf2/d8oK4KzWTAK4bbpARmfZrgFV+aojr+UDnggbXGUaTAfigoc9INk3t5lv2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797869420;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=6X2rEfWNRCZgniuFfSD9QKHa7EqBQmdtc33ic+7wgTQ=;
	b=3l+k+wY2EQNN7K1dr/Q6dAW97mpdJALTXclXW30+kwwjo9GP+ouua0lzGekAF1zMXdXT
	 LgwNBTP3yUgfC4mhSQYMRpozZzK50PbKP4V1wgHQCae06ddMngFDo3/c1FEXmFutaC7bY
	 dTOHeDSdgBKjEMVKSD776c0vfeX/tPWN4CKY882yxIixe6gbN+XIWZ/0GiEPA789Gf025
	 vk++mIMjWFB2ct1Us581LJUBRWAqpjTbAE9bsY4x3FZabtKfrRTUZOloCsV/5fOqf2kDo
	 HSQXc9zmZFZGlu8zCLdrKCnSEYr3Ij8JoMKmejNl5qltRmuP6pFvKsMhuf0pf07a/pg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=dhU9UOqt;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76102606A31A;
	Mon, 21 Dec 2026 16:10:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=dhU9UOqt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A938D1F000DA;
	Mon, 21 Dec 2026 16:10:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797869420;
	bh=6X2rEfWNRCZgniuFfSD9QKHa7EqBQmdtc33ic+7wgTQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=dhU9UOqt+2rMGUiL61PfcI4pjneGXkitNzrgbcmMndhiqvqE8FSfy3qEOMMf0iZOs
	 AWL45RDRDoOlP/POa4XQ1aM3695y1fmvXGIfkIJDEoZozYDzIGOSpRudX+vRrBlY8o
	 277vJo4eia34CL7TUGwMFJTn1wqxE89ASukIJ954=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Eric Dumazet <edumazet@google.com>,
	Kuniyuki Iwashima <kuniyu@google.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 005/336] net: get rid of net/core/request_sock.c
Date: Mon, 21 Dec 2026 16:49:06 +0100
Message-ID: <20261221155103.439283966@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221155103.306125005@linuxfoundation.org>
References: <20261221155103.306125005@linuxfoundation.org>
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

From: Eric Dumazet <edumazet@google.com>

commit 7d2064eb731716f34677fb2627a4a1b5cd1f14ce upstream.

After DCCP removal, this file was not needed any more.

Signed-off-by: Eric Dumazet <edumazet@google.com>
Reviewed-by: Kuniyuki Iwashima <kuniyu@google.com>
Link: https://patch.msgid.link/20260204055147.1682705-4-edumazet@google.com
Signed-off-by: Jakub Kicinski <kuba@kernel.org>
Signed-off-by: Florian Fainelli <florian.fainelli@broadcom.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/core/Makefile       |  2 +-
 net/core/request_sock.c | 18 ------------------
 2 files changed, 1 insertion(+), 19 deletions(-)
 delete mode 100644 net/core/request_sock.c

diff --git a/net/core/Makefile b/net/core/Makefile
index 9ef2099c54263..ea1d8f1bdb986 100644
--- a/net/core/Makefile
+++ b/net/core/Makefile
@@ -3,7 +3,7 @@
 # Makefile for the Linux networking core.
 #
 
-obj-y := sock.o request_sock.o skbuff.o datagram.o stream.o scm.o \
+obj-y := sock.o skbuff.o datagram.o stream.o scm.o \
 	 gen_stats.o gen_estimator.o net_namespace.o secure_seq.o \
 	 flow_dissector.o
 
diff --git a/net/core/request_sock.c b/net/core/request_sock.c
deleted file mode 100644
index e6c451e549ce4..0000000000000
--- a/net/core/request_sock.c
+++ /dev/null
@@ -1,18 +0,0 @@
-// SPDX-License-Identifier: GPL-2.0-or-later
-/*
- * NET		Generic infrastructure for Network protocols.
- *
- * Authors:	Arnaldo Carvalho de Melo <acme@conectiva.com.br>
- *
- * 		From code originally in include/net/tcp.h
- */
-
-#include <linux/module.h>
-#include <linux/random.h>
-#include <linux/slab.h>
-#include <linux/string.h>
-#include <linux/tcp.h>
-#include <linux/vmalloc.h>
-
-#include <net/request_sock.h>
-
-- 
2.53.0



