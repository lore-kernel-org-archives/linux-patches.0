Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796914413;
	b=y7swN8N+jt6icv4QjLzIDDWShZt5wQdT4DWDu/k8l2KoGHSgZ/cgH84c5Oa/QNkeFXY2
	 mpeuJnGiancqTtHWDFXTRIHX8nJQooloiEwZrhpVsU+XrZmq3Cz7wwu91ZrLQKmzJEw3S
	 VXcaQzpHavGXO0+O+WPhMPkGxyW8Lm3+W9n4Ctw9WNLPflikSIk7nKd2aYjBePGqe1YQX
	 j0R93art2mQTFMr/ePD10r7gsCOLbbq9Z+MThQ24higR2LXIPclfDtNSTgjnJks5QEHdL
	 UyyouDtsuEuI/FU2uRYOZ68etX/Oi7fTVdKb0vvVI7IvIEyE3LSu2bMHPnKzLq7r0Lg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796914413;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=vjfE3cjG5IqkRQVFuB5RR1yVxKMIR2i2fsej0n9sPvQ=;
	b=TPKsi6v1h2W0NTd6Bld0mMVC7d2oq9qaac4+LkX9YUq4rJlNuddrVKfV/y44TD0cp8S3
	 O3zmckmqZpzvT7wbH3OARREHeAkuRKd9pWQhb9cD66Lmf+YpV+Eycns3w/Kn04RBL9SC5
	 6ITK/pzBTc3PYSSoi1KVbSGHZRX7Ju8UegiUMXRZNP+NnVS3c7kWiYkidU+I+ZVhGK56Y
	 Irg6RpXOcD0pKtd4Yf1kLwhvIWzV+koHYd/HM6yu1HzjKcAcGvsySltuB/e0qfbxhwPXR
	 AHcvlGPGlgP9cQ792LFqDy8OLJam+LX6IDWU2ajOWyDSEbIxffiRf9yrJP+QdJ3ylhg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=YIP119S3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7F5E606A325;
	Thu, 10 Dec 2026 14:53:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=YIP119S3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B27C51F0092B;
	Thu, 10 Dec 2026 14:53:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796914413;
	bh=vjfE3cjG5IqkRQVFuB5RR1yVxKMIR2i2fsej0n9sPvQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=YIP119S3408dJ2bUh7g1o4YVFz/k0Sw3UmWa76OhqLDPNUXxI4GMf8qrUTIn4tXgF
	 FpxVasAwAkxQCVCcSVswVMeu5S1oqfxCNZjDpsxWfwnH6SB6rPnZDpMv1Y0horyoRV
	 rbL4DuWEwGrCKhMGr2CKwLjGB5celagPu25NmPCs=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Ian Rogers <irogers@google.com>,
	Guenter Roeck <linux@roeck-us.net>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 258/592] watchdog: arm_smc_wdt: Set .owner = THIS_MODULE in watchdog_ops
Date: Thu, 10 Dec 2026 14:35:29 +0100
Message-ID: <20261210134039.043186831@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134032.263532301@linuxfoundation.org>
References: <20261210134032.263532301@linuxfoundation.org>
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



