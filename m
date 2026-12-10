Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796917253;
	b=XsJvLEwmVHEF5EEcCXgUFTfVKxCOF2HfD4yvLvEKScZtBsJGRpa5zE5FzIZTOVRwK7+I
	 1VmBpf0lpEJDrw5elqIwoBLWX6kT/+CIAFmFXR/IVutHNrcDZDpMvTN5Wv6imfZR5+WYX
	 EAs/ahuyyrZly+yYdvMoKkU8pDSlSMm8cP7j3kPGojJo8NOcf+rOYHaBfWjCZF48aKwlG
	 A2j3LvaucpUKUBSOTa9Ckc3sFx8cRCqHowXnzgBkpNGzXi8NGHxLHyIb8boFbh9/dCPaj
	 XWN08HbDfycXqyH6DYfRepwZpRG00tSLCRdkvO05uJ79c/HEsuWDcel/19Uqo4jzg2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796917253;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=yr6iwQ8OuPEaSkaVTPG0GWbe4JfCct5XIsvey45Xq7g=;
	b=JOSmLJ4M8e/di+6apqzMvyBffNL1/+umJgZkUbxKUzrKEUwxDisdVnaOTrZ8aIj1jUa/
	 ztuxevBbgf1xu89cEYBgLAAvFRxa96pj3vXMqYaq9jQw1GRtXMcq271/LKAkBYevBjvAb
	 X0sOSLg4lCo1AK19WLZW5nLtb44gauuvBWlKSxZoGqvUkDYem4QtbjuMF8Blfy0CqqmJQ
	 qa2oDJyMdecJcTnp2SU2PR8z6BCMTuCMFPuLiQxeXd71hY83D6uBRoaiIl+8eQpBsO/14
	 CAFVaXEMmMFx40IwotMPgwbpFrBf89hpzuMbupQVFjWv785eIQTXhoeYmKOjJhVmatQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=r+1uZZhd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8E65606A31A;
	Thu, 10 Dec 2026 15:40:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=r+1uZZhd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D44F61F0092B;
	Thu, 10 Dec 2026 15:40:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796917253;
	bh=yr6iwQ8OuPEaSkaVTPG0GWbe4JfCct5XIsvey45Xq7g=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=r+1uZZhdpc3PA0X0dAHWQfsY/sudYqGKNhL+DMlzcKdFMFPl5CUbBSiihhqnnX5W+
	 KmMHu1+hQo6ezjY7KWre1CFidqkwIfmjyZlskaazQtsrwgRGbrzuMxm9cTUBuf8CJR
	 VZYyhO4Z2By3absQkM1Duk2gz4ekgdYn6d1ccpHM=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Ian Rogers <irogers@google.com>,
	Guenter Roeck <linux@roeck-us.net>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 164/443] watchdog: arm_smc_wdt: Set .owner = THIS_MODULE in watchdog_ops
Date: Thu, 10 Dec 2026 14:36:07 +0100
Message-ID: <20261210134024.428220087@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134019.829754986@linuxfoundation.org>
References: <20261210134019.829754986@linuxfoundation.org>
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

6.1-stable review patch.  If anyone has any objections, please let me know.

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



