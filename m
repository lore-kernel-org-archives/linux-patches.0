Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796910901;
	b=z8IMBIVm0CkXf58UVoWNgeoFB0X94JhQ+6W8ffzrxGqkJPC3GQS3H/wQa77hGZN3Heuj
	 SROR41ogPRXDFIDmZYyBxAGuVnd8J94TKsBClsYn53gM2sPARmZbMAy9k+sTpd42V6nOx
	 ONnNqKDJB/jV7HzkR7q3Dy0hfNj1jLYxDGYzB2SzqHZC6eYjYtG4STnyEwzxCW0t2eCey
	 cBJChTl9kTJksvDc98tvcDpXxzuZoML78WyP3ex+h0t3hQtSN0BHdFP9nQp03jsUPy6cH
	 QuF7KVhTlao8Nf8SN9dZF2lJ/xKtDblZ6OrzuSogwi3Hy9Qe3pd1CVhrUsyyLvRh3EA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796910901;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=YqaI/Og7TMcrkWjgG6GvdVpsOY2MpRSFAf3LHWdv6XI=;
	b=o43m34Fyck0hpSkzyms0GcIumnU4ym0B80+Li27i97Uz4WiL3CBqK6LYEe9jnVgnDn5S
	 5/COfbNQLJQg3ydytp/vuSk7u4OYb98RPOJQGmGw8FaPbAv6hWFwch3tnfwmUe+Hus5gX
	 ooEsj+xxWKCVQW+R/IjcoSr9nOaqxO4czL38ARZNG0G/TR8T+nQFF7DN+QnLgbELqKz+b
	 IpQ2C9Yc1PiUHZSczccv/C04pkGwjTIOUZ6V7Fd4Z0+oN7CWECjX08Xga0kiMexovVYxr
	 OzCjubbt2EnxuO2p5R6rjQoUuWKmHJbD1+0eWuJISVhJPd6WlTtLC1KSXiR4l9GfLIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=MPauCgoK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F008606A327;
	Thu, 10 Dec 2026 13:55:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=MPauCgoK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F1EF21F00A04;
	Thu, 10 Dec 2026 13:55:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796910901;
	bh=YqaI/Og7TMcrkWjgG6GvdVpsOY2MpRSFAf3LHWdv6XI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=MPauCgoKSOYgbSH4+t0agEtMBDTFiPwOsxCK9/1FiXhxy1BkWVZijYoXzNdCuJYjW
	 qKjkSo3Hy0Ervs4m+ZZf1qJFgs1WXBnvuKP1gfFfEoGb4A6D6fIWyWRopHit4pqBCs
	 OgUdObBSukGdp92+xqkItDSFjxdKhTMyhdGg5vVM=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Ian Rogers <irogers@google.com>,
	Guenter Roeck <linux@roeck-us.net>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 276/509] watchdog: arm_smc_wdt: Set .owner = THIS_MODULE in watchdog_ops
Date: Thu, 10 Dec 2026 14:37:03 +0100
Message-ID: <20261210134030.665415645@linuxfoundation.org>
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
index bbba23ace7b85..77036c4ad772e 100644
--- a/drivers/watchdog/arm_smc_wdt.c
+++ b/drivers/watchdog/arm_smc_wdt.c
@@ -96,6 +96,7 @@ static const struct watchdog_info smcwd_info = {
 };
 
 static const struct watchdog_ops smcwd_ops = {
+	.owner		= THIS_MODULE,
 	.start		= smcwd_start,
 	.stop		= smcwd_stop,
 	.ping		= smcwd_ping,
@@ -103,6 +104,7 @@ static const struct watchdog_ops smcwd_ops = {
 };
 
 static const struct watchdog_ops smcwd_timeleft_ops = {
+	.owner		= THIS_MODULE,
 	.start		= smcwd_start,
 	.stop		= smcwd_stop,
 	.ping		= smcwd_ping,
-- 
2.53.0



