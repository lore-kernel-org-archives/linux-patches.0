Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797440375;
	b=ZECAKTX2VicZrxznqRSwaBCYR7xro1tgRZDaT0VMfk3C+ypUUqPRdgY/rwjBR28BiIfu
	 f5e7idDDmiP050d2tyJtj9Tw0qEQcvGzKqOn5QsqJF+qDDWNHGWNsMg/sE/XePiePa+rp
	 4M5xISlv9z4i2BZAc5pqoeFM/9/slbmh8PqcIJqaxO0ZAxypCpzNygoskMCHuNniqtNfw
	 yyJPHYQ5kg/ACE8lP47humaZ02T8YmCij/pd0LK2vE89XZxCwNIhAHXe0LB1tkjuB28ks
	 z3Vp9v3o99YY3O/3vuFOkgKVgmpc2OR2V0q0YXEcY/phfYGmw9vSyoXiKka6DHEYZ5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797440375;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=AwsqR/k2DjKDmD++EdBR9lZ2b2666vNNho2pqy1kK4A=;
	b=AUlgSFmCARNV6qN0UE6FvNdbqO/mu/NFkb3RDYka+6EWQLvzY5R7fDYsR5JlQOgNBE8g
	 wTBqKleF43+TGH7xr0LJ63+6+sSPwzAG0ZLMYcx8WSfoEnUHhUBJgW7uwr+GFdHJu1bnx
	 Y0B40EV9sKfoHLVEGnp6vfXrfFq5tQdhfOz5xx9ZuZzIWFkFwhp4eNYJ76cw37eI2fmxM
	 yPuMHXdG9dfpahAIpM66iw2Nk5nHZ5tR+c7aAHQTsVMAoxbXeFXUHiacYAAR1n+INqcNS
	 Tly/CUPh1mH0aAzf+Ykl1qParp8ISIMvJ2qLiKJw/YAdh1vnhT37uZt1YmMyN6Ksd6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=2p6wBmWM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5FD76606A31D;
	Wed, 16 Dec 2026 16:59:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=2p6wBmWM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A067B1F00936;
	Wed, 16 Dec 2026 16:59:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797440375;
	bh=AwsqR/k2DjKDmD++EdBR9lZ2b2666vNNho2pqy1kK4A=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=2p6wBmWMRPtKGdwL0ekjwt5T/yExtBgc4j2y0Ly261c5bA7vdigGoMwUU+p+ciZyA
	 s2VusFze0g/Auxm0+5VW4smD4whrPHtHgdpukA/QFJ5JIZlm0E19zE3yO892yXcHxR
	 lsmE16u/DVqFmaGDRF6lddt1e9ihcz5wgguStOaE=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Melbin K Mathew <mlbnkm1@gmail.com>,
	Helge Deller <deller@gmx.de>,
	Dickson Wu <dickson.wu@certik.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 045/747] fbdev: clear fb_info->mode before deleting a videomode
Date: Wed, 16 Dec 2026 15:41:55 +0100
Message-ID: <20261216145306.776543535@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145305.510565757@linuxfoundation.org>
References: <20261216145305.510565757@linuxfoundation.org>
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

From: Melbin K Mathew <mlbnkm1@gmail.com>

commit 95e647d2a5304a8fd11f1ba3c8502de700650131 upstream.

fb_set_var() can delete a mode from info->modelist when userspace
passes FB_ACTIVATE_INV_MODE through FBIOPUT_VSCREENINFO. The code
checks that the mode being deleted is not the current info->var and
that fbcon is not using it, but it does not check fb_info->mode.

fb_info->mode may still point into the modelist entry being deleted.
If the entry is freed, later mode sysfs reads through show_mode() can
dereference a stale pointer.

Clear fb_info->mode before calling fb_delete_videomode() when it
matches the mode being removed.

Cc: stable@vger.kernel.org # v7.1+
Signed-off-by: Melbin K Mathew <mlbnkm1@gmail.com>
Signed-off-by: Helge Deller <deller@gmx.de>
Signed-off-by: Dickson Wu <dickson.wu@certik.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/video/fbdev/core/fbmem.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/drivers/video/fbdev/core/fbmem.c b/drivers/video/fbdev/core/fbmem.c
index 044a8f327cc22..d7e197fc120e0 100644
--- a/drivers/video/fbdev/core/fbmem.c
+++ b/drivers/video/fbdev/core/fbmem.c
@@ -239,8 +239,11 @@ fb_set_var(struct fb_info *info, struct fb_var_screeninfo *var)
 		ret = fb_mode_is_equal(&mode1, &mode2);
 		if (!ret) {
 			ret = fbcon_mode_deleted(info, &mode1);
-			if (!ret)
+			if (!ret) {
+				if (info->mode && fb_mode_is_equal(info->mode, &mode1))
+					info->mode = NULL;
 				fb_delete_videomode(&mode1, &info->modelist);
+			}
 		}
 
 		return ret ? -EINVAL : 0;
-- 
2.53.0



