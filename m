Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796380883;
	b=UGP1VS+kEWc05OS+Z/RrwzXilgex71J+AJafXRTK5iVameyBXMmXdri2b/iqBnQYsfwM
	 j9zF5LBqdxsity5aWSFrbzefdJZQq75JUqUSdOL4IxnU4NTaLt/PN2bhb1FNLMpaZefuT
	 sChSWF8WUOKdig1E+pjOXJ31Zu/j9q1xxW2sVkTjqGoLp5coFcZ8Gi3irL4WHvIG7kceM
	 A6He7PTMN9Ry/AOJw3foc5S9KC/f2RqZD+HA8JtSL8DGysjgCCz1/5WPcTgbD4fKUwlHI
	 gW6WUOpNninJldCViywuNOQKfWH9isOQBcTMC/f4K22oiEBzQ0j63uV0c1ApoLF0lRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796380883;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=x/BWKCmXpYaB87GgMkrdMj3GqRNynPx04QDW2f0eR4w=;
	b=PnZahOHRGO3oLZ7xEcoQYlJ9EtPi5d+/XO+7u4rBdk2abdAlNlGP0dJRDaHuWqnRTVTj
	 0W9ducYybsOx4s8E3k7+vjbwl8yTNP41u8ANTnfACU5XV5trAEyOuIw66udUhLk/aDBUa
	 3V00cg0NxM7l577jtRBba6QEB7xUY3pEnNXifsl+5jcbRGN0OjqDxpjnIdbFlbS+Q/mux
	 UvLN48RdrrglRcDmvUMM7v12ojLlxbW5Aw/miU8nTMbH+2aYjfdgAJsmGVpKrPzs7EAk8
	 bqT/xcHw5NQr9s7XyAb9/1Nno17ZayGDNgLgyX0OtUbW4ZzxwFNemG3ukcUf+VlVjgA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Z10WjGDf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F26E7606A335;
	Fri,  4 Dec 2026 10:41:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Z10WjGDf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6BC981F00935;
	Fri,  4 Dec 2026 10:41:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796380882;
	bh=x/BWKCmXpYaB87GgMkrdMj3GqRNynPx04QDW2f0eR4w=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Z10WjGDfiYFuB2eb+dz9wvGrDGkiDn6R/OWLE59PlcIGuRQ2CsZfniBtvapSR5ELz
	 I3mbrwsddaLogngqBVtZwNtAmBAe3Fqqov/oU7XlM5wchpC+XcrQXFRKn8u1vEu30r
	 zN7enVomq3W4+eklpDjj1hJZe+k8ZMytIsNeLqYg=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Kaixuan Li <kaixuan.li@ntu.edu.sg>,
	Suyuan Wang <stevewong@hust.edu.cn>,
	Helge Deller <deller@gmx.de>
Subject: [PATCH 7.3 465/742] fbdev: cobalt_lcdfb: Dont read info after framebuffer_release()
Date: Fri,  4 Dec 2026 19:05:29 +0900
Message-ID: <20261204100647.511968071@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100635.034361255@linuxfoundation.org>
References: <20261204100635.034361255@linuxfoundation.org>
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

From: Suyuan Wang <stevewong@hust.edu.cn>

commit 2c8b0da3209955b42280ef60d8e0470dc788c0d8 upstream.

When devm_platform_get_and_ioremap_resource() fails, cobalt_lcdfb_probe()
releases the framebuffer and then dereferences it for the return value:

	framebuffer_release(info);
	return PTR_ERR(info->screen_base);

framebuffer_release() frees info, so info->screen_base is read from freed
memory. Save the error code before releasing info.

Found with a static analysis tool and checked by hand.

Fixes: d2386d9e3eb4 ("fbdev: cobalt_lcdfb: Request memory region")
Cc: stable@vger.kernel.org
Co-developed-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
Signed-off-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
Signed-off-by: Suyuan Wang <stevewong@hust.edu.cn>
Signed-off-by: Helge Deller <deller@gmx.de>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/video/fbdev/cobalt_lcdfb.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/video/fbdev/cobalt_lcdfb.c b/drivers/video/fbdev/cobalt_lcdfb.c
index f7faa95fefd3..e90f45c91725 100644
--- a/drivers/video/fbdev/cobalt_lcdfb.c
+++ b/drivers/video/fbdev/cobalt_lcdfb.c
@@ -297,8 +297,9 @@ static int cobalt_lcdfb_probe(struct platform_device *dev)
 
 	info->screen_base = devm_platform_get_and_ioremap_resource(dev, 0, &res);
 	if (IS_ERR(info->screen_base)) {
+		retval = PTR_ERR(info->screen_base);
 		framebuffer_release(info);
-		return PTR_ERR(info->screen_base);
+		return retval;
 	}
 
 	info->screen_size = resource_size(res);
-- 
2.56.1



