Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796913811;
	b=1dtyLo86OyyDQaipFhqHnfE/puFgcjdkJa+IEOdrw3c48rBLvyKVqlWzV9a9ZegRnPF9
	 3W7Gb3pWPKWrhOI3aDRYAUWZXtVm0/cZV6yeGms1ZjrPmDnzxMkrxO08e+OqEXW8gOsRg
	 5uVRaPxCf1Ootdi3/suGt4TrVG3udQ/xIqeE84wTNKSGVtKe9eTER+q8S/i4UcweKIfZk
	 Bqq92F5lQ0VpxFl4MuTXMmsDN4rRVd8/FMmAPQ5UU+z1OOUAEvkZYyCxscI3v2oGhLAiy
	 naq0rpGQ/eDoKCs9uigEAoZOR5mNNVmSI+2eDqSHjn0D44XK7fqew/wis+TlkhV4rSQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796913811;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=agS/x/6HPc7rfSuEeKTxuLqcKrVn5stc2+RKh+1GT/o=;
	b=FBqUKl0TNmBGtm/sxbTy2xdeIuFtho2O8Gbfd+x7tn4K09KTDM842UejiuC5S0vXTX0J
	 hMyMX5kg0SmbKPpbMEG/hBjjVf4z345uvmUw3HtOARAvWtMc+T3vBtTUBDXuZKrNqr0ma
	 F8VRfeREZ7bGYY/oZysZJ0crM7sMe2Ywo93GQnto6KOdGk9MOodQgwG/Jn3YsqarBJ69n
	 xDTzCwvJKR6JQFKrxkaGAnzQs6oSG0Usa4hK3dxX5ZYcbLwOHogSBuw23FcSCzCtFz9ZT
	 Lq6DY1dGtyZE5r6POLgUc805YqxZCE/DkECBsBkJH4DO6JjKDnpKgjx3g7X+9ZoYbww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=lFoOWUN8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E849606A31D;
	Thu, 10 Dec 2026 14:43:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=lFoOWUN8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B0BAA1F0092B;
	Thu, 10 Dec 2026 14:43:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796913811;
	bh=agS/x/6HPc7rfSuEeKTxuLqcKrVn5stc2+RKh+1GT/o=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=lFoOWUN8W+ZazPFCM9aw384mzPH8tOYNrrYkl4/ZIejBiCk7TkWgUEJUrt6iEtqEh
	 2LYea+lls3j3mcZKyjKK3t/y3ygHftCD3bW1HLSQiTOziNgchbz8VUPyq9cpq9d3WB
	 x3pQvkrx31v1vQb6oJ8BauGgA7O/X/Tcfa0JzSe8=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Thomas Zimmermann <tzimmermann@suse.de>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maarten Lankhorst <dev@lankhorst.se>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 043/592] drm/i915/display: fbdev: Move custom restore code to new callback
Date: Thu, 10 Dec 2026 14:31:54 +0100
Message-ID: <20261210134033.427623786@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134032.263532301@linuxfoundation.org>
References: <20261210134032.263532301@linuxfoundation.org>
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

From: Thomas Zimmermann <tzimmermann@suse.de>

[ Upstream commit 2ef5754c9649151ce438c9b30ec720840762d2a2 ]

i915's fbdev contains code for restoring the client's framebuffer. It
is specific to i195 and cannot be ported to the common fbdev client.

Introduce the callback struct drm_fb_helper.fb_restore and implement
it for i915. The fbdev helpers invoke the callback after restoring the
fbdev client.

Signed-off-by: Thomas Zimmermann <tzimmermann@suse.de>
Reviewed-by: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>
Link: https://patchwork.freedesktop.org/patch/msgid/20241212170913.185939-6-tzimmermann@suse.de
Signed-off-by: Maarten Lankhorst <dev@lankhorst.se>
Stable-dep-of: f1f5942c3fda ("drm/i915/display: Flush the fbdev frontbuffer")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/gpu/drm/drm_fb_helper.c            |  3 +++
 drivers/gpu/drm/i915/display/intel_fbdev.c | 10 ++++++++--
 include/drm/drm_fb_helper.h                | 13 +++++++++++++
 3 files changed, 24 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/drm_fb_helper.c b/drivers/gpu/drm/drm_fb_helper.c
index 2790c594744f8..889089a4b5248 100644
--- a/drivers/gpu/drm/drm_fb_helper.c
+++ b/drivers/gpu/drm/drm_fb_helper.c
@@ -243,6 +243,9 @@ __drm_fb_helper_restore_fbdev_mode_unlocked(struct drm_fb_helper *fb_helper,
 	if (do_delayed)
 		drm_fb_helper_hotplug_event(fb_helper);
 
+	if (fb_helper->funcs->fb_restore)
+		fb_helper->funcs->fb_restore(fb_helper);
+
 	return ret;
 }
 
diff --git a/drivers/gpu/drm/i915/display/intel_fbdev.c b/drivers/gpu/drm/i915/display/intel_fbdev.c
index d0074bd597bf6..780d44a8228c0 100644
--- a/drivers/gpu/drm/i915/display/intel_fbdev.c
+++ b/drivers/gpu/drm/i915/display/intel_fbdev.c
@@ -286,9 +286,17 @@ static int intelfb_dirty(struct drm_fb_helper *helper, struct drm_clip_rect *cli
 	return 0;
 }
 
+static void intelfb_restore(struct drm_fb_helper *fb_helper)
+{
+	struct intel_fbdev *ifbdev = to_intel_fbdev(fb_helper);
+
+	intel_fbdev_invalidate(ifbdev);
+}
+
 static const struct drm_fb_helper_funcs intel_fb_helper_funcs = {
 	.fb_probe = intelfb_create,
 	.fb_dirty = intelfb_dirty,
+	.fb_restore = intelfb_restore,
 };
 
 /*
@@ -570,8 +578,6 @@ static int intel_fbdev_restore_mode(struct drm_i915_private *dev_priv, bool forc
 	if (ret)
 		return ret;
 
-	intel_fbdev_invalidate(ifbdev);
-
 	return 0;
 }
 
diff --git a/include/drm/drm_fb_helper.h b/include/drm/drm_fb_helper.h
index f80abb89bad16..470f6eea91846 100644
--- a/include/drm/drm_fb_helper.h
+++ b/include/drm/drm_fb_helper.h
@@ -99,6 +99,19 @@ struct drm_fb_helper_funcs {
 	 * 0 on success, or an error code otherwise.
 	 */
 	int (*fb_dirty)(struct drm_fb_helper *helper, struct drm_clip_rect *clip);
+
+	/**
+	 * @fb_restore:
+	 *
+	 * Driver callback to restore internal fbdev state. If set, fbdev
+	 * emulation will invoke this callback after restoring the display
+	 * mode.
+	 *
+	 * Only for i915. Do not use in new code.
+	 *
+	 * TODO: Fix i915 to not require this callback.
+	 */
+	void (*fb_restore)(struct drm_fb_helper *helper);
 };
 
 /**
-- 
2.53.0



