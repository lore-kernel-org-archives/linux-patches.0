Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797439068;
	b=IX1Z9w/A9QEx1ZkDWclWmKHM62fqMqqFD5qNy6teFszaOynmUv51qsBOM3sSTLrsyl1P
	 N5s3AmeF++jXAttEGfwxNLmKW+N8QoptDsW5avwvEedOXxu28Bg29OhrxQyZjySUj19h3
	 jApd7lllA8mORBu3B80IIIyoQXaWkLArbDkc6t0hhxPWFHvvG64LRz+zx0LShvgsrnGhO
	 2S+rFTP00CmVoq4fEyIUKvgpOIcSLnRdJBWXCwCD6u86vJUwisk6D6T9WFdkIQbl59mRf
	 HQpxXTECg3IFtgVUTVPwfyqr3Prud8JJUfgMW8IHmHlG+yl18iXdH6CypL5ofHWv4GA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797439068;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=5wdtK1tkQdCvmOtD25aloF6xLUaItOX81ETRNfbvb6Y=;
	b=HeCEOkraJy2167H+aBSbqQVZPHKM81QDwrkP/SLGeyLAD/dHxRnP5+CuZmTQvPSPmYON
	 rzcS1cSJXQAmVDGSYaMVggeK6aZtFsejk/aQJpRumQ1wFT6OvyL0sPCD740QWnpd64MnQ
	 KuI23WCc3/iTpnGcKEWy/xiFdEq/qgWPBUoflV+nOI8Vq0MQhEbhKMVdSpl9wAM21VSXK
	 EaVdTt6rtoanKVHYWGrawGLBSXzHUDKhViHmuY1LQl+knhZpXL2f8MSu7x4OisZdaUj2F
	 97rmjHXrPFi9rkYFKN6cmG5WfqkB3TTiq2NVyGcM7+onQkFI8C/Y2cCV/IKhJ4PHIXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=pwr0SaSx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53DC5606A333;
	Wed, 16 Dec 2026 16:37:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=pwr0SaSx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3DBD31F00936;
	Wed, 16 Dec 2026 16:37:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797439067;
	bh=5wdtK1tkQdCvmOtD25aloF6xLUaItOX81ETRNfbvb6Y=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=pwr0SaSxM4nT9zQ2NnBz79GcHONlsOU69Ln3WS7kFw4EPBaEPcwKvoe+E2wkg8mV5
	 ORiwmQ1WS9zGvimiPdyoDdpe6sORxXcjTlSc4Q7hfSS0O7NM5Z9fwz1PG6iYe59Rk8
	 5CwBWiDv64narsLGiOExBqOYejd9NiGYSSLoINzo=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Ankit Nautiyal <ankit.k.nautiyal@intel.com>,
	Suraj Kandpal <suraj.kandpal@intel.com>,
	Krzysztof Karas <krzysztof.karas@intel.com>,
	Ivan Aslamov <ivan.aslamov@gmail.com>,
	Joonas Lahtinen <joonas.lahtinen@linux.intel.com>
Subject: [PATCH 6.18 567/986] drm/i915/dsc: Fix the helper range_bpg_offset()
Date: Wed, 16 Dec 2026 15:47:06 +0100
Message-ID: <20261216145342.508557104@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145329.350441726@linuxfoundation.org>
References: <20261216145329.350441726@linuxfoundation.org>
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

6.18-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Ankit Nautiyal <ankit.k.nautiyal@intel.com>

commit c84770eb363544f58caba7350e5790134c5cff1e upstream.

The helper used to compute range_bpg_offset() uses an incorrect divisor,
causing the interpolation to occur in the reverse direction. This can
result in incorrect DSC parameters and visual corruption on some panels.

Correct the divisor used by the helper.

Closes: https://gitlab.freedesktop.org/drm/xe/kernel/-/work_items/9247
Fixes: 3abe2824e1af ("drm/i915/dsc: Use helper to calculate range_bpg_offset")
Cc: Ankit Nautiyal <ankit.k.nautiyal@intel.com>
Cc: Suraj Kandpal <suraj.kandpal@intel.com>
Cc: Krzysztof Karas <krzysztof.karas@intel.com>
Cc: <stable@vger.kernel.org> # v6.15+
Suggested-by: Ivan Aslamov <ivan.aslamov@gmail.com>
Signed-off-by: Ankit Nautiyal <ankit.k.nautiyal@intel.com>
Reviewed-by: Suraj Kandpal <suraj.kandpal@intel.com>
Reviewed-by: Krzysztof Karas <krzysztof.karas@intel.com>
Link: https://patch.msgid.link/20261114070114.3308451-1-ankit.k.nautiyal@intel.com
(cherry picked from commit 12b7a4c7d991071a086ec5ae2ec019ab9459b2d9)
Signed-off-by: Joonas Lahtinen <joonas.lahtinen@linux.intel.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/gpu/drm/i915/display/intel_vdsc.c |    2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

--- a/drivers/gpu/drm/i915/display/intel_vdsc.c
+++ b/drivers/gpu/drm/i915/display/intel_vdsc.c
@@ -70,7 +70,7 @@ static int
 get_range_bpg_offset(int bpp_low, int offset_low, int bpp_high, int offset_high, int bpp)
 {
 	return offset_low + DIV_ROUND_UP((offset_high - offset_low) * (bpp - bpp_low),
-					 (bpp_low - bpp_high));
+					 (bpp_high - bpp_low));
 }
 
 /*


