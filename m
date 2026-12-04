Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796380671;
	b=NiNELx1XiOmzA3vvXXqSjtClIFk3rXSRjS6Kl2pVLbyNKSC2iXQLVmNRdHn148bOcTD/
	 EDptBrP/o6jxeBTONfGBV0kHJMDUz2zUBcA/cT/sH/86oL7XPD42nZQ7JUDyVPmghIqfL
	 ifGZ2otF4XkmxYblJ386+SehxZhNZueW7WGOJ/fW80JIrSoBbyPIcc2Q3r+ExYIFfhpeK
	 /ia0JpP9lkGugSvs/xpLA18ErNLt959ka4+XMGj9FXuk+3HIPbtV097if+C/LZSrKVI5M
	 b9jIjzsuH+0sxjyOlLR1FEY3ULZTvuyxL/NkuYc4BzQjtZdTFLTkdR0wchtudlYhiuw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796380671;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=zJIIV5yvTAsj9Ea4SJI+R35hKCXaJNP1lKiSW/cTwEI=;
	b=WIE5toIQB67Zm8DpNnpzH2KTescMWv8QRQ6ZWwWEk8ZOBuap8gJnABxbQ8g+9XfgVnqd
	 NFdEysTZGfk8FfxSrsE62LbrIhzFH38LkgvhE30BjZjDHITC5yHUaG4vP2xgUegvp6E3P
	 ruaVJoo+na8Fj8dSOOfx/Vx9oJDfrNS5bVr2O3zEE8+otKOjIALcrfoPagBkmZv3zzVdV
	 6OLG4XB6f/42msHlnyoZu6ObIh+nld/okdUn/WzBlTR5ci6MPEnTaBbaXk9cb1PFJ5QyM
	 Sy1e7Rk9UKoGi5RGMGW5d2rWpwJdAeoGVj/yCOBNsQfcJpiyoxCKHz/lChNogDY/GHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=OQxfPYRQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6CD67606A33C;
	Fri,  4 Dec 2026 10:37:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=OQxfPYRQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D253E1F000CE;
	Fri,  4 Dec 2026 10:37:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796380671;
	bh=zJIIV5yvTAsj9Ea4SJI+R35hKCXaJNP1lKiSW/cTwEI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=OQxfPYRQTtklpZ6tUzIHYN+K/D6JKqmzdykVmbBN6cRaom5L+bCRWiG8NyGEFwQOl
	 ib5XNQtLgVgud0X3Foi0rFihxvCxu/LpjSLbFmYN18pv/NYjgaq4hWpjFS2v04BO50
	 PzKLTn1Fjl/ZwNnmEdzOAuNSla8grUMDfROLkFvk=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Wayne Lin <Wayne.Lin@amd.com>,
	Jackie Liu <liuyun01@kylinos.cn>,
	Alex Deucher <alexander.deucher@amd.com>
Subject: [PATCH 7.3 375/742] drm/amd/display: Fix logger leak on perf trace allocation failure
Date: Fri,  4 Dec 2026 19:03:59 +0900
Message-ID: <20261204100645.049227231@linuxfoundation.org>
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

From: Jackie Liu <liuyun01@kylinos.cn>

commit 5b148562d193fd63e5d1ae3c442d3d54403c7e51 upstream.

dc_construct_ctx() allocates a logger and stores an alias in dc->dml.logger
before allocating the performance trace object. If dc_perf_trace_create()
fails, the function frees dc_ctx without releasing the logger. Since
dc->ctx is assigned only after the trace allocation succeeds,
dc_destruct() cannot reclaim the logger on this error path.

Free the logger before discarding dc_ctx and clear dc->dml.logger to avoid
leaving a dangling alias after the failed construction.

Fixes: 5d72e247e58c ("drm/amd/display: switch DC over to the new DRM logging macros")
Reviewed-by: Wayne Lin <Wayne.Lin@amd.com>
Signed-off-by: Jackie Liu <liuyun01@kylinos.cn>
Signed-off-by: Wayne Lin <Wayne.Lin@amd.com>
Signed-off-by: Alex Deucher <alexander.deucher@amd.com>
(cherry picked from commit ac088505e74932f276ea6e3bbe19713e5770e7a1)
Cc: stable@vger.kernel.org
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/gpu/drm/amd/display/dc/core/dc.c |    2 ++
 1 file changed, 2 insertions(+)

--- a/drivers/gpu/drm/amd/display/dc/core/dc.c
+++ b/drivers/gpu/drm/amd/display/dc/core/dc.c
@@ -1020,6 +1020,8 @@ static bool dc_construct_ctx(struct dc *
 
 	dc_ctx->perf_trace = dc_perf_trace_create();
 	if (!dc_ctx->perf_trace) {
+		kfree(dc_ctx->logger);
+		dc->dml.logger = NULL;
 		kfree(dc_ctx);
 		ASSERT_CRITICAL(false);
 		return false;


