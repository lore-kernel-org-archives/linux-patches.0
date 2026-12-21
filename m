Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797870025;
	b=3X3q20Vmc77TBA0hCTr82uMGE/PjhZl3LSLK43AHpyoBn40ztwGH+Nd3T9gILQOMMXLi
	 ywFvUrr0nqe4ZqU6wCfDvQq58vf5Meo8rRUig+XuCNk7riQWmyQrTxz2b+A1nYy/6xZCm
	 1ehfkPlrv96CUpF8N2cSZpf7z8M87QEgo0ynv9fWCwwnv07kKIYwJDscNStHiFM3XZcAO
	 i3LOR48GSvXYVxHe+zCS1zSrCRmG49mXjKmeIT+nLtbE0jpofYfuW5O7elITD2cJNhL3p
	 7fh78jt0GliDG4XP54thucB8gU37HMQj8mOtXjsoy+jdFQSmikdPKk7yvT3Q9Ojnzow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797870025;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=lXV+8I4ZaQD8UXvfxR+4F155riRommCbR34yqLL5JS8=;
	b=TCu+EbbwhxwZbbAsuUg3bFWJdHvukH5wEP33I3u+iXv7eQP5MsAsoQVqmG/lRE5+9Ty2
	 89sMax9T0bONZYRzD8ytdcAfPqhM4mhCH2Ry8IuoB/jdMg4vull3VNXlwOi+msyq6Qtgx
	 FDO6MEy0MAsejg1sr73jtVW3sBr0RRjMXQCMXevVRB248E0fHd2nQQ4n2ZvHcMgPnQX54
	 kz14a8PXKVZHl/R0THmwpY+/e43XldIcsuDKtmNujaHU4/jjGeu5R1DBklVfFd2osJs2w
	 UKfBq0114zqRXwGTxnqyihVrfVHzDZjpQgzUVXBuLMV/f9mlxGXb0IUDyAsJHkddNjA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=VUuP3Cle;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1F76606A31A;
	Mon, 21 Dec 2026 16:20:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=VUuP3Cle
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5E99B1F000DA;
	Mon, 21 Dec 2026 16:20:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797870024;
	bh=lXV+8I4ZaQD8UXvfxR+4F155riRommCbR34yqLL5JS8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=VUuP3Cle1oypYjjxRrJypTYUNuV4LUZy8GtjWEHHdaWEIFJkXW9HA1D1/idnc2FyJ
	 wKrQtUByoxeM3feZmhn6uZcONZ9Em5MP+pZ0b5TSyCuYnwNh6Z6wTAXXpJfMWLl5K7
	 LqtwrggrYSMLztOmYRmpsjKYHf8kAUjNh6De71zw=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Maciej Strozek <mstrozek@opensource.cirrus.com>,
	Mark Brown <broonie@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 226/336] ASoC: ops: Fix volume limit for SX controls
Date: Mon, 21 Dec 2026 16:52:47 +0100
Message-ID: <20261221155108.629730935@linuxfoundation.org>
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

From: Maciej Strozek <mstrozek@opensource.cirrus.com>

[ Upstream commit 8ebc1c130e9e3ccbd166ad600cd08af988f25097 ]

SX controls define the max value as steps from the minimum. Current
calculation in snd_soc_limit_volume() can reject limits for SX controls.
Adjust the limit check to interpret max value as steps from minimum in
case of SX controls.

Fixes: fb9ad2448508 ("ASoC: ops: add correct range check for limiting volume")
Signed-off-by: Maciej Strozek <mstrozek@opensource.cirrus.com>
Link: https://patch.msgid.link/20261210142820.1907103-2-mstrozek@opensource.cirrus.com
Signed-off-by: Mark Brown <broonie@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 sound/soc/soc-ops.c | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/sound/soc/soc-ops.c b/sound/soc/soc-ops.c
index 6630cf87d266d..1ac53de664af4 100644
--- a/sound/soc/soc-ops.c
+++ b/sound/soc/soc-ops.c
@@ -498,8 +498,15 @@ int snd_soc_limit_volume(struct snd_soc_card *card, const char *name, int max)
 	if (kctl) {
 		struct soc_mixer_control *mc =
 			(struct soc_mixer_control *)kctl->private_value;
+		int ctl_max;
 
-		if (max <= mc->max - mc->min) {
+		if (kctl->info == snd_soc_info_volsw_sx)
+		/* For SX controls max is the number of steps from min. */
+			ctl_max = mc->max;
+		else
+			ctl_max = mc->max - mc->min;
+
+		if (max <= ctl_max) {
 			mc->platform_max = max;
 			ret = snd_soc_clip_to_platform_max(kctl);
 		}
-- 
2.53.0



