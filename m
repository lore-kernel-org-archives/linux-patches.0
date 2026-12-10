Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796912254;
	b=F6I7Ke5qXe05vProQzLGIdcSVujaU3QMmpKRDZxHSVm+eIkiCyfkLEjqU1Qle5+8atPJ
	 al9pDDd8OFUIYfd9Ho65IofdEGOPPnhNeyIPOH6dfmNPWtQutGLVVYxaVPVLOI43EsSPv
	 Qi9cCIGZPRG3VzDycUNLD4AGOAPCyTGXLuHdUA9HM0MNFgb1h7iwx0ziTDbjH/ym9JdiK
	 E3EaiUxHP99gfuy7nwl1izF2yBBkz3y70FF6o1f3wwKbTsI/+hlw1O9TaQRqOdWLxHCPs
	 3LRmxQL1rFDgoq4PD1W2027G3ao6J6eeCKLU8n7dOVJu47KY/wli8MGtc4wLaGMYdLw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796912254;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Aj6Q0zUyqgrMXhZLqvVI2n1D3lTa1nbDgzJ+QRIGVEk=;
	b=Rlo0U4a7II3GSp6ZKA5BV2+yFrHmUZGZhWxdZxmzWp2Tk7+33Ae5K3cwClyhVVRiD8YC
	 29y3iOdzToTfs44RJ4aA4P2LNJp6BCk9kNkE1XmFjhcai2vGGaGyaGeDRmCYkMDdnHC6a
	 6k9FDJ4B0Flhihaj8oqDqbmXQufLFQ1N4uEHpUWHOhNy9/1xqE0hKP/y1/8DLDlAwSvTN
	 csB2sBBNtc/UpgWiULMQRieTW+hoTE5+f1zse8ksH8a6Qdu3XwTfJlm11CwzL6wv3ONFO
	 YtfeL/zlXU8RkswJyYo3ZhQ/fyszgQ/bA/ZqXrnqlJCTTakkm2MI4lcHTWMwfYYPUgQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=itRMPWQn;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0EA8E606A31A;
	Thu, 10 Dec 2026 14:17:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=itRMPWQn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 61BF01F0092B;
	Thu, 10 Dec 2026 14:17:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796912253;
	bh=Aj6Q0zUyqgrMXhZLqvVI2n1D3lTa1nbDgzJ+QRIGVEk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=itRMPWQnHeA9AVv/QQLPM02IE+im2rpLevSGdNWsH2jXouWWm0PL3TcHznhyKdTzH
	 MGYktlcxHtNu5gS1lV446Ev7DF8QAw0vaL3QKGCfP4kRdGCjjvGx66B2NqSqXGTYgt
	 YNad/FTk52jEjIsKZfFKK1rEdm9bOqFY6C0X5ObA=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Ian Rogers <irogers@google.com>,
	Guenter Roeck <linux@roeck-us.net>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 249/588] watchdog: arm_smc_wdt: Set .owner = THIS_MODULE in watchdog_ops
Date: Thu, 10 Dec 2026 14:35:21 +0100
Message-ID: <20261210134038.483599832@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134031.977578958@linuxfoundation.org>
References: <20261210134031.977578958@linuxfoundation.org>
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



