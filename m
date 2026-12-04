Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796383741;
	b=JmSAnuq6/UN038sFBRSoxyjJgw+2k16dMWmzRHGl0rGyIvC53RjgF2/v5zLqRR4emQQq
	 hR25avPdHf6JTfwyIBFRPJrDlIpC6D3EGOjOVOiK7/pnj9eQIYHxB28wpadwUN+d5nrcJ
	 DBDneAAz+WSFmKdWtedr8VL6WYL4HLqZ4oBik5m173bigAGoDIgputNXexm1n8ML84p+x
	 yngAn6RCs7SoilHfzNbWkdCPnu+APFgFD+MOmJRaWcQAjn/8/oOrxvfqB2I0W62iFV3ap
	 +JQAFBdLiMp/ABn4hh5LD9zj7wm9uLsXH6ySLuoKNK10adJk9j/Sp9WtD3o4bBDLhkQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796383741;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=1kJY2Z96un0DGBZJJILggSdEPf5yOaOpE2++ig8Dgt8=;
	b=dfAJuvg0p0a1DXEJzUV9vVYZZLuDxr5OLo4w1B8zWqx3M5V0pVtJYWyDLWw9UabmSG6d
	 TevHxgYjYGj3qRuANXaNcBmUC4fMzhoSM82Fa0Hzz9fjA9M6NZ95TUlPRfirhtN9bg31g
	 l5VHVAash+HXhIaAQV9bu79OIwTTVwE0KzNWboQg7wAmSjNAPbWxdzqG4lUKcH0qHXGzb
	 wOHVyu+9OrpmD4qb8npqXcvtwZ9IMTIMPP65YARyWkLSOIpKh+woVxf4PXjyx9lHq1/Pk
	 J5EGVHQp145HrV5Vmgti+SQB/XS4uPiAF+VukLrXAykLOiKU1WpPrrh9TJjI1VJFNMQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=0TM9xPUQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04B52606A32C;
	Fri,  4 Dec 2026 11:29:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=0TM9xPUQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BCFC71F000C2;
	Fri,  4 Dec 2026 11:28:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796383740;
	bh=1kJY2Z96un0DGBZJJILggSdEPf5yOaOpE2++ig8Dgt8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=0TM9xPUQFXHxnrBD1M7IvXQoqZ8uQIw24UtjO88+DwELfr+kD0wXZmbDJQgQvvl7V
	 eqdl5/tUswSpz9rpqSu1+z8DHUaI5V9AVVKbsaK3i8S3AV/inXwmHqqn9WYLw9FYCM
	 5HjzlZY0JuvFlEgOWmrmu3xHYjWnjoJ2tQM6Nwrw=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Zack Rusin <zack.rusin@broadcom.com>,
	Maaz Mombasawala <maaz.mombasawala@broadcom.com>
Subject: [PATCH 6.12 349/555] drm/vmwgfx: log missing primary planes only once
Date: Fri,  4 Dec 2026 19:06:32 +0900
Message-ID: <20261204100623.277503030@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100603.988357525@linuxfoundation.org>
References: <20261204100603.988357525@linuxfoundation.org>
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
@@ -965,9 +965,8 @@ int vmw_du_crtc_atomic_check(struct drm_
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


