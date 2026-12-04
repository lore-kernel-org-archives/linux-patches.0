Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796386622;
	b=1WtsAISquBdY0DuL1WzHXqJYRvG4l67YgsR791tdBE8b/D2CLj383HNYbfoZQ8hSan7a
	 yhU8awERQuG1UHJquTqX6EmWyB+8fjcMwND83PACacdM7Gtnmi3d908nI9UBPoNeIP8hc
	 39JBZ1aEorrYFdj8DDVzssN0/GcW/U1xW8YO9gX2VkG5eKtQ2AdXZl2s4EqWu0PNV44U0
	 YkDcFSM+ClI3yxNGoxsz6lsTBfiTKeJ+jfLkQi+ZwAvs87c/79G9p1eq3bTXh+lDmEKog
	 qjjCXaNBSIM+laha7A9F/+yA108My9CX/lOW+x0Uv8bp3fITKQ8/I53ZKuWwQV9wsJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796386622;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=YXWCwelISr07iZWhknZJVzznOYT+cpXLMTEhXt8B/tI=;
	b=pj5nC3gZDxZVzlMzAq/1mJysXvnxxphQgCwFOgb5SLmLw+1f5jEMsx1fBoePCATNZtur
	 7qofTDOmMn5aMtRdfrMjqeq1wyq9e00AWF+b19cbm8vk35JIG8HjAhPo9FzSPfrwCg1qy
	 JwK/fNT4v764Ldtxq2mbevx26wowP3O5hzqzduk8OGCI0tMxPoZP5MXBO+3Hi57iC8oSL
	 DjjT26/bSoHO7prm02qiDjaPmvLsEFWIqvnj6aJbuG/MQT7WQKQEqo+L1rt5fSCVQ8Eua
	 PGXTwDtD2tgoB68EeUm19lmF44IXe/nSo3EWThfvYPkQ2/QuzQlccBMlMSlREKJRmuw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=YoBLFxeD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2525606A32D;
	Fri,  4 Dec 2026 12:17:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=YoBLFxeD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3D5301F000C2;
	Fri,  4 Dec 2026 12:17:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796386622;
	bh=YXWCwelISr07iZWhknZJVzznOYT+cpXLMTEhXt8B/tI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=YoBLFxeDhvR2EI1EF+iw6K+icJIFzT0VXK1bFzihc60D0vlg7N70kf+3C0NNzNjES
	 A6sxkXVmzqTsth0ayXyc3VMAlZCrzlFEphqMv3kvmbNGAWkcboAEw9ywVbeqtLmkO1
	 S9+/2ycmcAhau3k+Vo7mfQioLt37Qhae6eiKlesA=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	"Steffen A. Mork" <linux-dev@morknet.de>,
	Helge Deller <deller@gmx.de>
Subject: [PATCH 6.6 1025/1167] fbdev: fm2fb: Fix iomem access
Date: Fri,  4 Dec 2026 19:07:32 +0900
Message-ID: <20261204100728.901208045@linuxfoundation.org>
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

From: Steffen A. Mork <linux-dev@morknet.de>

commit 7d4a8a804cd1a3bcaa1a9a38e87517ead3130ca1 upstream.

This driver has not been tested for at least twenty years. In the meantime,
the frame buffer API has been updated. This patch addresses this issue and
makes the driver functional again.

Signed-off-by: Steffen A. Mork <linux-dev@morknet.de>
Cc: stable@vger.kernel.org
Signed-off-by: Helge Deller <deller@gmx.de>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/video/fbdev/fm2fb.c |    2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

--- a/drivers/video/fbdev/fm2fb.c
+++ b/drivers/video/fbdev/fm2fb.c
@@ -257,7 +257,7 @@ static int fm2fb_probe(struct zorro_dev
 	strcpy(fb_fix.id, is_fm ? "FrameMaster II" : "Rainbow II");
 
 	/* make EBU color bars on display */
-	ptr = (unsigned long *)fb_fix.smem_start;
+	ptr = (unsigned long *)info->screen_base;
 	for (y = 0; y < 576; y++) {
 		for (x = 0; x < 96; x++) *ptr++ = 0xffffff;/* white */
 		for (x = 0; x < 96; x++) *ptr++ = 0xffff00;/* yellow */


