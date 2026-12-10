Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796913814;
	b=VTRcw4jliYfMHT3AKJEwPYtPQ86b/sS5+UK64BERKz1JDCOYQKkZZ3Ig+paf/QWsIccG
	 Ztt9GtdG0BhWjeoy1JYjrlonF6Jn2cJOoJvisYSsZeFiHCaHGOZ7vGEboRI+/wH3NgMU5
	 AwtPLz9RDKp3rJgAWzasS6ygYaEj7e4BTRXxBJJ+qJHrKvnBDD5a1y6T+qr2YemaYU/wZ
	 Emb1Gx89iQ5DT6AYRE4mjBeOTdJzF2OUDu/cTdFyIcjnj1dLgB/gZ1UvFiDqcDKlVIqbd
	 YSl3e/NHLkoX1yX1HiEFgqO9IM557qpgrqo3MZ8lc0qnGejPx9X/wU/tSPv7h3KGHHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796913814;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=lK9bp41EbgHjQRLQRWOvT32yKo1w4mbb/crUQFK7Ze0=;
	b=iCrstzjWzYTk4+3lRtizRJ5tNL6KK2d5TvaBVOuaaxERzveiFdatOgx4eT1vJEolcJlA
	 ibb9jI7Gv+ja3DohVUYOqvEokhf77ahCj11EdODNakoG/H8cYwhPh690OSq9L7NWj2bgk
	 woGUa2hSYh1QAEYLMSnXDynvhkSh05u8+NLn9p1Vh5vou0skesM8vd9P+FgezpS1XehWE
	 HZKxZOeBZZtiBfTWiEjrhS2H7489ipn8SCb32+k4g9naf6/QoMLnHRa2Jl14P0r2mFbXC
	 u4jcTUTUMCT/KBYvk8Ocyoqtwr367/6a/dyyKhJV6+BeoiUQdVdjfky/SIXI5hVR/zg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=mQ+u3ErV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20399606A33A;
	Thu, 10 Dec 2026 14:43:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=mQ+u3ErV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 76A581F0092B;
	Thu, 10 Dec 2026 14:43:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796913814;
	bh=lK9bp41EbgHjQRLQRWOvT32yKo1w4mbb/crUQFK7Ze0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=mQ+u3ErVw947l+MetzLTy6FpRt6cVzylKeTNRdw10frOkQsNhNq70LaR9vKIkCJpF
	 xuKq5LZ45G85ys6dvca0Wu8xgnHf//y/Mx/SidyZYZmhXnzitzzka+cffbKZURHM3L
	 mhTik+cVCKPmQHodNH+cCRGkiTJfbk67fGweiZa4=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	=?UTF-8?q?Jouni=20H=C3=B6gander?= <jouni.hogander@intel.com>,
	Mika Kahola <mika.kahola@intel.com>,
	Joonas Lahtinen <joonas.lahtinen@linux.intel.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 044/592] drm/i915/display: Flush the fbdev frontbuffer
Date: Thu, 10 Dec 2026 14:31:55 +0100
Message-ID: <20261210134033.454125729@linuxfoundation.org>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

6.12-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Jouni Högander <jouni.hogander@intel.com>

[ Upstream commit f1f5942c3fdac3bb553d0019f60d11ca35f9b836 ]

fbdev invalidates on set_par, blank, pan_display and restore, but never
flushes. On i915, unrelated rendering may clear the bits; Xe has no
ORIGIN_CS invalidation, so PSR and FBC can remain disabled indefinitely.

Flush after these operations; they are already complete.

Fixes: 44e694958b95 ("drm/xe/display: Implement display support")
Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>
Cc: <stable@vger.kernel.org> # v6.8+
Signed-off-by: Jouni Högander <jouni.hogander@intel.com>
Reviewed-by: Mika Kahola <mika.kahola@intel.com>
Link: https://patch.msgid.link/20261102100051.272137-5-jouni.hogander@intel.com
(cherry picked from commit ab965cbc781e4f4f8f81e48d01e0a0d78c94d369)
Signed-off-by: Joonas Lahtinen <joonas.lahtinen@linux.intel.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/gpu/drm/i915/display/intel_fbdev.c | 13 +++++++------
 1 file changed, 7 insertions(+), 6 deletions(-)

diff --git a/drivers/gpu/drm/i915/display/intel_fbdev.c b/drivers/gpu/drm/i915/display/intel_fbdev.c
index 780d44a8228c0..1572c64da7e5d 100644
--- a/drivers/gpu/drm/i915/display/intel_fbdev.c
+++ b/drivers/gpu/drm/i915/display/intel_fbdev.c
@@ -80,9 +80,10 @@ static struct intel_frontbuffer *to_frontbuffer(struct intel_fbdev *ifbdev)
 	return ifbdev->fb->frontbuffer;
 }
 
-static void intel_fbdev_invalidate(struct intel_fbdev *ifbdev)
+/* The console operation has already completed, hence flush not invalidate. */
+static void intel_fbdev_flush(struct intel_fbdev *ifbdev)
 {
-	intel_frontbuffer_invalidate(to_frontbuffer(ifbdev), ORIGIN_CPU);
+	intel_frontbuffer_flush(to_frontbuffer(ifbdev), ORIGIN_CPU);
 }
 
 FB_GEN_DEFAULT_DEFERRED_IOMEM_OPS(intel_fbdev,
@@ -96,7 +97,7 @@ static int intel_fbdev_set_par(struct fb_info *info)
 
 	ret = drm_fb_helper_set_par(info);
 	if (ret == 0)
-		intel_fbdev_invalidate(ifbdev);
+		intel_fbdev_flush(ifbdev);
 
 	return ret;
 }
@@ -108,7 +109,7 @@ static int intel_fbdev_blank(int blank, struct fb_info *info)
 
 	ret = drm_fb_helper_blank(blank, info);
 	if (ret == 0)
-		intel_fbdev_invalidate(ifbdev);
+		intel_fbdev_flush(ifbdev);
 
 	return ret;
 }
@@ -121,7 +122,7 @@ static int intel_fbdev_pan_display(struct fb_var_screeninfo *var,
 
 	ret = drm_fb_helper_pan_display(var, info);
 	if (ret == 0)
-		intel_fbdev_invalidate(ifbdev);
+		intel_fbdev_flush(ifbdev);
 
 	return ret;
 }
@@ -290,7 +291,7 @@ static void intelfb_restore(struct drm_fb_helper *fb_helper)
 {
 	struct intel_fbdev *ifbdev = to_intel_fbdev(fb_helper);
 
-	intel_fbdev_invalidate(ifbdev);
+	intel_fbdev_flush(ifbdev);
 }
 
 static const struct drm_fb_helper_funcs intel_fb_helper_funcs = {
-- 
2.53.0



