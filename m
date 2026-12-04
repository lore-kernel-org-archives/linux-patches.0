Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796386673;
	b=XFdCsG8/i3kXHtfkcFbGTa8u1O0XUTpi3UPcHDt2/E9w3sZPvNbyB6m+zT343yr4Ysw1
	 yFHg67/K4thiBCzTWKesmMclWmaOtnj2N3WrLEEiq5JayJTl40dmJKiG0u5lrqi5yCkkI
	 myW5sNVgkhbvL7msIUkpfTfq+W9jlX/kb2+KPMFHa3H7QrdauMqpeVHbOha6uDx0p3hJs
	 slPpBpNbfG40T+UUiG7JEsgF02vid5yvQ90QPf8AZEOk9xW1K72werXHnTAApUhLg59V1
	 Q/GArj+qWb8KpfmRW3XhNl/3VDgyf0BEoeOU5asqCHjdsONLYA/fUc5ZdNARfTh3YsQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796386673;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=YnwetGHo6gGdm4KNEyJNbmWZwLaBstowMtbY8GC/QPI=;
	b=tPxTIkfx18LXoVJWDYAMkNfnAo9bkW+YE5R6jE0GbfxP+BskQCMTw1Hz35T2etLUimx+
	 JTNlWVhq6gBbwx4nUhwXJ6lXv8yQ+puIRcj0T8JH4pMystaTlwavKzf++gyKUdISu1O40
	 oFn6PwqfxakW3m3MsPCHuAqZnLYzFoAtdOHhuphTit/eKjHPwq5rOc2QNZa4EyFQ6rgGB
	 SEMJBsA2aIzXTsZEHKjCQQOuiqX/s0j2eFAdTNFUrpA+79zsv8Z77hahgFM1ep/kIOMhS
	 94lebOWPz1vDCA0NTjX0QNmaN4VGUlnZSzTjymSZHbCso5gf3nMgNpNvNWGkN5zHXsg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="Vj5K/eGI";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 539B2606A322;
	Fri,  4 Dec 2026 12:17:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Vj5K/eGI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C5FC91F000C2;
	Fri,  4 Dec 2026 12:17:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796386673;
	bh=YnwetGHo6gGdm4KNEyJNbmWZwLaBstowMtbY8GC/QPI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Vj5K/eGI3qEpfzPRmmhYMM0ysgW25+4Cd2ips9NmHhggwUmVvw6h6ZYOtu8KLldrG
	 NojwYGpE4tTgAMBPI+WlaZFFLrGZ8h9jYGy6bT3sVmJsyW0kkJR6pAreqb/LJpuC2U
	 Fo6Y7Ut6LWe0n0Xc7GL4n8oGbsp6624jZfIMy6/U=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Jianqiang Zou <jq.zou@outlook.com>,
	Helge Deller <deller@gmx.de>
Subject: [PATCH 6.6 1027/1167] fbdev: radeonfb: reject a zero pixclock in radeonfb_check_var()
Date: Fri,  4 Dec 2026 19:07:34 +0900
Message-ID: <20261204100728.953570990@linuxfoundation.org>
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

From: Jianqiang Zou <jq.zou@outlook.com>

commit b3f1631d362539cfe14571ccfd7db919ffbc08c7 upstream.

radeonfb_set_par() derives the dot clock from the user supplied
struct fb_var_screeninfo:

	dotClock = 1000000000 / pixClock;

where pixClock is copied from mode->pixclock.  A zero pixclock
bypasses the existing validation and makes the kernel divide by zero
in radeonfb_set_par().

The driver does have a check for this: fb_validate_mode() returns
-EINVAL when pixclock is 0, but radeon_match_mode() only calls it when
the output has no scaler and an EDID-derived mode database is
available:

	if (has_rmx == 0 && rinfo->mon1_modedb)
		if (fb_validate_mode(...))
			return -EINVAL;

mon1_modedb is only filled in when an EDID is read, so when no
EDID-derived mode database is available the validation is skipped and
the invalid mode reaches radeonfb_set_par().

Reject a zero pixclock in radeonfb_check_var() before matching the
mode.  fb_set_var() calls it on the FBIOPUT_VSCREENINFO path before
->fb_set_par(), so the invalid value is rejected before the mode is
applied.  This is the same check other fbdev drivers use (i740fb,
arkfb, s3fb).

Reproduced on Linux 7.3.0 using a custom QEMU PCI stub device with
vendor/device ID 1002:5955; no physical Radeon hardware was used.  A
single FBIOPUT_VSCREENINFO with pixclock = 0 is enough to trigger the
divide error.

Signed-off-by: Jianqiang Zou <jq.zou@outlook.com>
Cc: stable@vger.kernel.org
Signed-off-by: Helge Deller <deller@gmx.de>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/video/fbdev/aty/radeon_base.c |    3 +++
 1 file changed, 3 insertions(+)

--- a/drivers/video/fbdev/aty/radeon_base.c
+++ b/drivers/video/fbdev/aty/radeon_base.c
@@ -836,6 +836,9 @@ static int radeonfb_check_var (struct fb
         int nom, den;
 	unsigned int pitch;
 
+	if (!var->pixclock)
+		return -EINVAL;
+
 	if (radeon_match_mode(rinfo, &v, var))
 		return -EINVAL;
 


