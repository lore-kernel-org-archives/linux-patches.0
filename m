Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796915951;
	b=CZ7KFxOHCftJRN0Onyk6j1LHa0juB3ZwCJ8SO06bkwWCDDIYsObKaBsKU7waGGWx3eXF
	 EHiYcS8lEW84gHt3zGY5L7C3430uMg33ylo2v+5bIFOUMghCA3UuxoF47FEiXtxBvLZTU
	 PPeE8YOCHkIeGvN1nuZieCVZfnneVJZOW7HAecvvr6i7Eh3Mf/wt4gtEFS1uYm+vehnok
	 s3dUBPG/y4rc54p7P6Iypsdnkm2J2uZ3biWq8ev+03EhgN5QgZBtvyCnGbx+3i95YLvRu
	 stghiZf3v9kle469VOhXQn8SVnmhhZ+6hZ2PquXFZiawBRuNxXuYdX5Ls0sXAp97gkA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796915951;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=rlwb4ILbaEOMK8yk0PTHf8l0ELlc4gAo6kiIOGZ0Zrc=;
	b=zOLV/xIHeDEg2pDpKUqPEDqb3NExTn2YmGB+znnmHfHYAYPf9mbzUzEzqDKGSJBt/5gr
	 9eMp1iIEkfZxf/xi8sXbHdKizkrpWn05qi01YYGAORxK4/lu46XCiVn+A8sUhdqmv9+hL
	 okbHG8td/LEnIeMToKp1TglJMTMESkTFhibXDFNi3NTwNfxZ9OCy+Kmf73mNgU69q0nxP
	 O5yb2f/1ETGFp14Yi72XKnmuSOfzGykrX/+CmjJr0VBotFuJWtQAX4r1U/aykGbctTZhF
	 wYzW/3ojJG7XjIfBSbxMVbeC9fkS/Ux/GGFQ05Z/HgrVCcpfHq4vS5CsYfWQ1ZurTow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=O1HPEWLB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F42A606A31D;
	Thu, 10 Dec 2026 15:19:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=O1HPEWLB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B1CD81F00936;
	Thu, 10 Dec 2026 15:19:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796915951;
	bh=rlwb4ILbaEOMK8yk0PTHf8l0ELlc4gAo6kiIOGZ0Zrc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=O1HPEWLBmKXqCCnVugxkabskWru4k+dHiAp0aBgq8MqnzxwXplnoe6/cOGmtoXhQb
	 Kd4g4cBo9XcqPaKRmpXF9lahjntU2rziDJDUhHky78JGXz2C/QcB1E70fccLIzUlzw
	 8DaMb32X9JxmNhNgTyU2NNT9P3qTgutqalCuR3zE=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Ian Rogers <irogers@google.com>,
	Guenter Roeck <linux@roeck-us.net>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 210/502] watchdog: max77620: Set .owner = THIS_MODULE in watchdog_ops
Date: Thu, 10 Dec 2026 14:35:58 +0100
Message-ID: <20261210134028.785617077@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134023.102649807@linuxfoundation.org>
References: <20261210134023.102649807@linuxfoundation.org>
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

From: Ian Rogers <irogers@google.com>

[ Upstream commit 169059a389b5b49d4524f9bdb5caad2005843ffe ]

watchdog_open() calls try_module_get(wdd->ops->owner) to prevent the
watchdog driver module from being unloaded while /dev/watchdog is open,
and watchdog_release() calls module_put(wdd->ops->owner). Because
try_module_get(NULL) succeeds without incrementing any module reference
count, omitting .owner = THIS_MODULE allows the module to be unloaded
while the watchdog character device is open.

Set .owner = THIS_MODULE in max77620_wdt_ops, found with Clang's
require_explicit_initialization attribute.

Fixes: ff3bb2f5c3cd ("watchdog: max77620: Add support for watchdog timer")
Signed-off-by: Ian Rogers <irogers@google.com>
Link: https://patch.msgid.link/20261130225410.98349-5-irogers@google.com
Signed-off-by: Guenter Roeck <linux@roeck-us.net>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/watchdog/max77620_wdt.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/watchdog/max77620_wdt.c b/drivers/watchdog/max77620_wdt.c
index 33835c0b06de5..b2ee0c8df3032 100644
--- a/drivers/watchdog/max77620_wdt.c
+++ b/drivers/watchdog/max77620_wdt.c
@@ -149,6 +149,7 @@ static const struct watchdog_info max77620_wdt_info = {
 };
 
 static const struct watchdog_ops max77620_wdt_ops = {
+	.owner		= THIS_MODULE,
 	.start		= max77620_wdt_start,
 	.stop		= max77620_wdt_stop,
 	.ping		= max77620_wdt_ping,
-- 
2.53.0



