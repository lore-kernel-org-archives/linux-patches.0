Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796386533;
	b=pDy5V7T7Da5C4vloYz6mCpCQ5xRuERsuDtW9N3EuaSB8McwIqUR3g2cR/ZJkKTXzi3l7
	 1w51yWxEW5SjRbO9urB7r7TrSHyTecRDIbX7iF8H8DZ+1IXp/BTH+pIhJ3dnvWccYK2bx
	 yRVCFKVA5RQ3hsdgExtlAuS/XHSxhI3ka5DTlNKuJR1gHHFeOBYnydw8UtpfYaOFmQx0M
	 G5nZCMEvpxYDxwbSkmGU0x0VV8hYv+Rzaebr6JNOcV1Is/wviwUrgzr+wOHY9eSY2hlDX
	 G9Nl+OMKwRiGUE2I00O5f8CD9bcOUTnE9QUs++/KIfG2a+qAiToQFjNpoOaA0jtwQ1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796386533;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=eDIHQKgj/FGHJRrFf4/MWqKdD9iZ8Km5rbtjVvDF60g=;
	b=mxeT+91z04YUHVzlvgIe9xMIeFlbD+3KXvv+/SVg0Q4+X8EbEsh8OsKWmmFMTQ2m+dT6
	 yZ9+9iiQ1lvDIQXEEex1X1R4eWzYT2oIqqY1FMWop6eBBUNXEIrOosYd1hR0/XacPOP2o
	 DC5b+R2di97SgpHmyOlXQkKzy2KB1iPpJAiI4wXknVWIvOjVbrQfhy+U33TU0OGsgCxeo
	 6+O/KZGHjU7kB6tz6UDG7uu33Ftg/rA7dXPDGLNilvYZ7E+4uAxJi+zz7C5z8+t80s/H6
	 /majmoNyC5Aiev7FUKYmHWT2Ym+4J6FMnalZmwpK5QDbpQqPV39MlWuOd7u2EgEEfog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=u+WDwzQP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73BDE606A682;
	Fri,  4 Dec 2026 12:15:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=u+WDwzQP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E29541F0093A;
	Fri,  4 Dec 2026 12:15:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796386533;
	bh=eDIHQKgj/FGHJRrFf4/MWqKdD9iZ8Km5rbtjVvDF60g=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=u+WDwzQP+ZiABIbmzTKaW40A9Ias5TX5zF1idvCcdeXz133lpVxeAewXMItHQGdpy
	 qoO3OM0yOheT1oH+rcztMKXKuJsLyI5opg8ZIbbwv5qwWsQr/zABSUSbo7dH7aFQyT
	 /UiwvRjjLvIEC49+GjFHZuxW2/R6E5cHhbXhOEa8=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Zack Rusin <zack.rusin@broadcom.com>,
	Maaz Mombasawala <maaz.mombasawala@broadcom.com>
Subject: [PATCH 6.6 1003/1167] drm/vmwgfx: log missing primary planes only once
Date: Fri,  4 Dec 2026 19:07:10 +0900
Message-ID: <20261204100728.334436659@linuxfoundation.org>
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
@@ -956,9 +956,8 @@ int vmw_du_crtc_atomic_check(struct drm_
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


