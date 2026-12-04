Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796389223;
	b=qBXRAsG7uW4w9fAVaIecDOQbY4aHUVJlet8VqPMirLFk8bB/rTnN/cwyYBMjlcjISApq
	 lJjbiPWImnZpDB6/u7l1GAfaHgHjmOhsxxG2KaZrY9W2lGxOddMN5B2RUyRCN974B+VXy
	 RjcmuPUvMmwcAkLRdas9eabQyOOW0qvYmsq6jfC4uusJorDe+0mxfIicrPje7sh/Bjg3y
	 71vHKwaDQeQj5w7BuMPkatZfzx+bUA5J8mlMIl3ie71Deq9LIwuefoBG65Ku1k4G580fr
	 lXtVOLYwy8pHtPcHAr89ZJPymtbBCXXDWjm2tv1qGLcO7b9pN0sE2r5oxn3kVZeqaoQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796389223;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=cliXD2sqW9dO/gA41QSXBpD8KmuMYMz88h2rb5bNdVE=;
	b=uqTw4O100pbLKuMkNHiPhC0aVviogUDRS4RkHIK0Sz3SUy9x4L4//8wvfdr+IXIFYYXR
	 izro9mtXybqEXnuqQf2e55BQ4XsFvjQSLvg/O+8DINFdeuh1eYjVMXZtkE2KhQtzuAliE
	 aDkw+omWk7MtsFebLWXjWUrGdoZO4CWL0I5Vw+LXC+MvQXxVvEnZPHjwC1ZNY/tJ16A2L
	 Rdy34ORCr28NZw88M0aR5LLdIWyGwuVmCJlxtctoR2wSB3iAl6A8oal54L3cYVG3RqvZu
	 DjgHzXfPv30kvNzavfX5J2cXqeKah1n9TnaFzIeJT0XC8nKiF3iHFMVo6kz4CKOpN4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=FNHTd14T;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05593606A32C;
	Fri,  4 Dec 2026 13:00:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=FNHTd14T
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5FEBE1F00935;
	Fri,  4 Dec 2026 13:00:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796389222;
	bh=cliXD2sqW9dO/gA41QSXBpD8KmuMYMz88h2rb5bNdVE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=FNHTd14T97/sW4qMmwSXoIC6q/QVpNnHRsfLx2zv9ZOL2He3X8Fe+mhBoauF3jveZ
	 pkn4oTk3Xx6kC3H70Z2tdbF4EbWd2ora0AgV/Qu36m5NNQtYMaj8l4iOacixZ8mHLO
	 TgDnlbwgYiGSeu9d21Q7AC97IWMM7HHHyW5AXuFU=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Zack Rusin <zack.rusin@broadcom.com>,
	Maaz Mombasawala <maaz.mombasawala@broadcom.com>
Subject: [PATCH 6.1 0911/1059] drm/vmwgfx: log missing primary planes only once
Date: Fri,  4 Dec 2026 19:07:22 +0900
Message-ID: <20261204100707.615951821@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100643.980430235@linuxfoundation.org>
References: <20261204100643.980430235@linuxfoundation.org>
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

From: Zack Rusin <zack.rusin@broadcom.com>

commit f01848d84577e5860a187eea64f5321acaf1f893 upstream.

Stop filling kernel logs due to something that's not even a bug. Some
igt tests, e.g. kms_flip trigger this message ~17000 times which makes
all the other diagnostics almost impossible to find.

Just inform the user about this condition once and let it through
afterward.

Fixes: a60ccade88f9 ("drm/vmwgfx: Fix crtc's atomic check conditional")
Cc: stable@vger.kernel.org
Signed-off-by: Zack Rusin <zack.rusin@broadcom.com>
Reviewed-by: Maaz Mombasawala <maaz.mombasawala@broadcom.com>
Link: https://patch.msgid.link/20261029215540.3008997-1-zack.rusin@broadcom.com
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/gpu/drm/vmwgfx/vmwgfx_kms.c |    5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

--- a/drivers/gpu/drm/vmwgfx/vmwgfx_kms.c
+++ b/drivers/gpu/drm/vmwgfx/vmwgfx_kms.c
@@ -821,9 +821,8 @@ int vmw_du_crtc_atomic_check(struct drm_
 	 * some actual rendering so give a clue as why it's blank.
 	 */
 	if (new_state->enable && !has_primary)
-		drm_dbg_driver(&vmw->drm,
-			       "CRTC without a primary plane will be blank.\n");
-
+		drm_info_once(&vmw->drm,
+			      "CRTC without a primary plane will be blank.\n");
 
 	if (new_state->connector_mask != connector_mask &&
 	    new_state->connector_mask != 0) {


