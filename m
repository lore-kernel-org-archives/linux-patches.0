Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796380837;
	b=q1sMXzoimeQ3FJa6HOc1KgJD8uYuNqZYFwyXaEgL3WvWLVB6TAKnOsgfk2H54DOe6WY0
	 StjytX4ykkwmv8xY9qbEAPQJbFWN1SEcwJTtaKb29yYWanXdT82zUxn1zsXq9LwlkLQqM
	 GJEwx5R7Yoj8CzJmdhz7nNSHCxI3HNTN5ifSXSxe2uhE4+lAPC8fqWJprhvomJjo6dYCE
	 +4hpbgAUDrrGBQ7Chgnq2ZY1eDLRzhKQzE18Yo/SJ9l27HK+fLz7upUes0E0trt/CQh8u
	 nRPdtWJFnl10mBa4KK1H5ahAnvyR5rHmysiABhvQGp71/6L7nulhiqAcx/rAaSauFtQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796380837;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=MdZJGUPEK0+JtMZwdl5raJAMqzvi+ncI5EurHGkAFgA=;
	b=Djdcsta/2KnLgru0/Gawrd7tN0Ey6z0OAbxYSdOTprbKsexEEfbiFRKQNVnzgeUHslfO
	 AMsEAYAlh+ddMYF4hXjhLAf2UccOZ2KXlhR2PVjBSRVf1jQ75jgt7hVbLY+pM+PpFm6Yv
	 dRkkbZCVnlW+SwBmjbIaInrHSFMvuMh1upUWi55DCKQR2E1QSztYslqHEpKKnmCp2r5+i
	 kLfO27ccJbhm/xe7kpHhjq/5+8MK/0AeOVDSteuQ4JdfsD8TCKvYXK6iymDRXO2wqqEoG
	 BoPdOj/ShezspgZm4Sst0/2XLCK/X2G3YBE/uuktLIWugtZND+p1NpUMrPIlFUCujaA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=JP0d3WZt;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31589606A322;
	Fri,  4 Dec 2026 10:40:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=JP0d3WZt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9C4261F000C2;
	Fri,  4 Dec 2026 10:40:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796380837;
	bh=MdZJGUPEK0+JtMZwdl5raJAMqzvi+ncI5EurHGkAFgA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=JP0d3WZtVnEzhLH5l7EVfZ4ZoLs570aWJjttrIxmMZwTBI7sUHiRuI2Cb9vmBKvfV
	 p7F3XzUcIm4/6JB6Tu5mgX626VYAQoYSVzEGB1n5Vjo0nAkCsrsONmG5oTVzBtBLqM
	 LZfBNdBEABEu75GAJqArCkyVo7/wmz7mRzGh7x8o=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Iago Toral Quiroga <itoral@igalia.com>,
	=?UTF-8?q?Ma=C3=ADra=20Canal?= <mcanal@igalia.com>
Subject: [PATCH 7.3 404/742] drm/vc4: Fix off-by-one in the shader record BO handle check
Date: Fri,  4 Dec 2026 19:04:28 +0900
Message-ID: <20261204100645.827105240@linuxfoundation.org>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

7.3-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Maíra Canal <mcanal@igalia.com>

commit 1fbbd14add401c70c178f0fa13016a3a53ef0de5 upstream.

validate_gl_shader_rec() accepts a shader BO handle equal to
exec->bo_count, reading one entry past the end of exec->bo[] and
using it as a GEM object.

Reject handles that aren't below exec->bo_count.

Cc: stable@vger.kernel.org
Fixes: d5b1a78a772f ("drm/vc4: Add support for drawing 3D frames.")
Reviewed-by: Iago Toral Quiroga <itoral@igalia.com>
Link: https://patch.msgid.link/20261118-vc4-icache-workaround-v1-1-5b8adc2c84fe@igalia.com
Signed-off-by: Maíra Canal <mcanal@igalia.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/gpu/drm/vc4/vc4_validate.c |    2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

--- a/drivers/gpu/drm/vc4/vc4_validate.c
+++ b/drivers/gpu/drm/vc4/vc4_validate.c
@@ -815,7 +815,7 @@ validate_gl_shader_rec(struct drm_device
 	exec->shader_rec_size -= packet_size;
 
 	for (i = 0; i < shader_reloc_count; i++) {
-		if (src_handles[i] > exec->bo_count) {
+		if (src_handles[i] >= exec->bo_count) {
 			DRM_DEBUG("Shader handle %d too big\n", src_handles[i]);
 			return -EINVAL;
 		}


