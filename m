Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796915933;
	b=XtqSgWm8fy3TasTUKanFo4i25vqeN8odAEw/BYrL3Aa9QJqCrNcH55tM8k/4Ih0BRCJg
	 bu8tHpjF3zwlk8h+ahVdw51l2ucoBb1z5z02y7ILjMg6qIFRzsDr/bEZ01lDWTV+GGZ21
	 8gX2j9F4HbrzuLDOqN2gYXIlcFmj8jDFqW6Uknq9HPvPs4WLD7OOc7j943NBAzkOSbqPE
	 VnDlZiB3eFp8xccIiLT7bCGhAz2WZsPhKShjo1AZbzfTmNGFSCV+U+hwLwtpnVFzf5hqp
	 NzVC2+VZBDUD6NI781rf1qYf6Kcrb6OplkL8AIW8/kWEPyC767YaAeF7P4orVhwzZDA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796915933;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=u7D3KAbprJgJUioE9+k/dz4a3Ckw1ztwXND/i6QBknI=;
	b=3k7wnWANZsRYVNr9/V8C+AttxmUqyP4oCkuB7zBR96HjRAPkSJyFrcs/aG5nOaPOEyo5
	 oX8suM4+r5spCJp1W2nuAoSKuo2bkXlkBee8vnlfJsKvqS21ibv+/Gzn9wM8M2MAgHtob
	 jJc58imIHdtwjIbjncxxCvUaiVjdPmI/VK0pdNMdQ0rOjhwaWBeVI22PN5gUrzLZPR+XV
	 IJwt3aT864dxnKuKGHa0RvIWKHThYUAMlNrnTMmUkj5LMfgbf2FAp5y4AMC9mou5TkOVv
	 9ymHsKzd64JXKOSVEnDwNG1Z9w2LtwS8pmPFHz2PpHmiFmPcVBE5gjtc6xqYxki4IXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Z6zgsu6O;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73A17606A31A;
	Thu, 10 Dec 2026 15:18:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Z6zgsu6O
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C88411F0092B;
	Thu, 10 Dec 2026 15:18:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796915933;
	bh=u7D3KAbprJgJUioE9+k/dz4a3Ckw1ztwXND/i6QBknI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Z6zgsu6OZJkXl7Ue2jMs7DqDcPytXI2OSTPJ3FXQUxofVnkiB3MUBOe0zNx19ksIa
	 Xu+uNMfrgJ8b1L3ZivahD4BVZNQS5AlaLBdBrRB24cpu/GX/EyegMYaY5Pjm1MPHsQ
	 vdiowfOy/6MPNigPOcz1QMcen7KWcc+YNpBqB2H0=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Ian Rogers <irogers@google.com>,
	Guenter Roeck <linux@roeck-us.net>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 204/502] watchdog: arm_smc_wdt: Set .owner = THIS_MODULE in watchdog_ops
Date: Thu, 10 Dec 2026 14:35:52 +0100
Message-ID: <20261210134028.623126998@linuxfoundation.org>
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

[ Upstream commit 8cc8b1b3b062ad9031f1cb444763666f349c9eaf ]

watchdog_open() calls try_module_get(wdd->ops->owner) to prevent the
watchdog driver module from being unloaded while /dev/watchdog is open,
and watchdog_release() calls module_put(wdd->ops->owner). Because
try_module_get(NULL) succeeds without incrementing any module reference
count, omitting .owner = THIS_MODULE allows the module to be unloaded
while the watchdog character device is open.

Set .owner = THIS_MODULE in smcwd_ops and smcwd_timeleft_ops, found with
Clang's require_explicit_initialization attribute.

Fixes: 72a9e7fea586 ("watchdog: Add new arm_smc_wdt watchdog driver")
Signed-off-by: Ian Rogers <irogers@google.com>
Link: https://patch.msgid.link/20261130225410.98349-2-irogers@google.com
Signed-off-by: Guenter Roeck <linux@roeck-us.net>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/watchdog/arm_smc_wdt.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/watchdog/arm_smc_wdt.c b/drivers/watchdog/arm_smc_wdt.c
index 8f3d0c3a005fb..aa8f2194d1d07 100644
--- a/drivers/watchdog/arm_smc_wdt.c
+++ b/drivers/watchdog/arm_smc_wdt.c
@@ -94,6 +94,7 @@ static const struct watchdog_info smcwd_info = {
 };
 
 static const struct watchdog_ops smcwd_ops = {
+	.owner		= THIS_MODULE,
 	.start		= smcwd_start,
 	.stop		= smcwd_stop,
 	.ping		= smcwd_ping,
@@ -101,6 +102,7 @@ static const struct watchdog_ops smcwd_ops = {
 };
 
 static const struct watchdog_ops smcwd_timeleft_ops = {
+	.owner		= THIS_MODULE,
 	.start		= smcwd_start,
 	.stop		= smcwd_stop,
 	.ping		= smcwd_ping,
-- 
2.53.0



