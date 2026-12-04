Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796380765;
	b=I86Hlf9ZgFSOv00KNhzxNXL2vj9Dw/tv0tedb4/J0WwW9tKm+h6u4TcAAnkBm8FMh2wC
	 EuJEGu2F9E2CP5e5OieCEu9cEynR+Z7RoVWyu+VXs3lstg2LN1mG/mwn5CCwDDHC2FDwd
	 bvmPk6Z+JZXgk2WQm8wXTlR/Zrwviupep6ayYX6MDqrTJYDTGn3Q8Iu6MhC0YKAbi3xlV
	 mUCMSb1dyrEOGtanyvdi/IJdm2NJ9itDOl5hO5ZwYvkZI9HT7cNKczLO3ddt11t4WIllS
	 eoAEib4LmLqXFO10DhomDd1JPAetzyByYuqvmOnXI7TZimOIyJAMTE8wuxmFWwwI9nw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796380765;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=foq6cl51XfraYa4EhUYXaXIaiV31QAcgurT09OVauMQ=;
	b=dsghnHvuz/EA0Du9t5D/5f1f8GIu+wDTYcHGzJ5kIDeZxNcvEv6WPYmFw1D7OmxiztX8
	 Fq5TQxfxYpu4hH3PUpM2Kiiv+cfj4eDyAO4WJb/gTxYHZjntpMhCdtu3jcpUp74oCYFML
	 6Jw7vbwUd5ojoIUYAgbEaYYDSRI8Vv1YAsubhyFv0zS4+Glj8ykGDh9RT6f3YddhGHqM8
	 chhAiug1WJfhZxOjuJ6534sRWYe/yzjuYUfpl3AyUh+VG0NZDSCtCrPX0DywBIAuQeCUP
	 r9bVcrVDYwmii6tEzXSvH9BwP1/6FZhiWoMB1Aj1kp09RO9qD5KRlHdno/TfZlaKO7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=gl7R7ExJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65E64606A322;
	Fri,  4 Dec 2026 10:39:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=gl7R7ExJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D61781F000C2;
	Fri,  4 Dec 2026 10:39:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796380765;
	bh=foq6cl51XfraYa4EhUYXaXIaiV31QAcgurT09OVauMQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=gl7R7ExJsvGHQKC6Tjnt3pJcL5OqmZBxrEXvSLfjMvM/pcqpBkQPHtcofqA9IxZoL
	 GYWUyzvMPdzjt1Q/ZG+Orx00Oy7iouZKV3oMkTO2rmI60ymsFPK5uUgV93kO3mptWm
	 4c0xMR6dtvIKmzyTtG2W4ZzaATBHZzkh02aSnHEY=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Zack Rusin <zack.rusin@broadcom.com>,
	Maaz Mombasawala <maaz.mombasawala@broadcom.com>
Subject: [PATCH 7.3 415/742] drm/vmwgfx: log missing primary planes only once
Date: Fri,  4 Dec 2026 19:04:39 +0900
Message-ID: <20261204100646.125015120@linuxfoundation.org>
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
@@ -155,9 +155,8 @@ int vmw_du_crtc_atomic_check(struct drm_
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


