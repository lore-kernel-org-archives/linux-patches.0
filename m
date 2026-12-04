Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796383799;
	b=xV+jXgijWuMREHYFB7N/UDmSiv2oP4x0zjMVlTjq/PqYrYdqxuw/BjMblce2xlAsXtxn
	 6JROPN1swWprAG6RMtNth3aub10gFhSJSYZnob8DI4WNrSlD8/H23O+ZrLibKxArlXBDy
	 mvkNo4N5XqoALdGS4GvuhaCEEfZUwRTPJCSjvzpCyeprIzR+2YIpPRMXMbmBw1DB8qk1h
	 GZSpjLXPe9SxQfBNi3OzRQ4e5ljvPBfCuJEACVDcCShU4K06BLXN+vu3AhK2llXIZaxzV
	 rQp0H/rbUgxDCLMkTrBp36PabIdc8eH+7/ehNPAkKV27zPNh70+7y2d4SapPIAqPC3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796383799;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=7BLeYfZKCaAPrdYcVSjzQWyZHw2Ybn4I/diF8Po714k=;
	b=UZj/p3evZ9pgEVQ0jFpuSaAsHWzsvB07/DjhGoc86oa4D1UrNib8MiKYKe7vZmM7DnSy
	 g946YaPRtsL7vuD1umr4j7d2K7mLwZR7KF/70KUl6jXnomKzQ+LKpOnwrPC9PEGw79UI2
	 ojtINhflWrAs5JisvOIj7MtrRaXgLCl8FdhKTkM55GvGoA2heSFzF0SCl9HXjw/+Yw+3t
	 h4og6SjPAOtgaD8wRlLIL9NHe07xmUHkfK+wLFJAd7/7pvKRxgc5xuGKfdjPcTSBHb61F
	 1pgSvKBNEvDT3c++kSRRaFt8VlIZ7PV/XKxIumkHtBzH1e1CaOHHaV5ImMGY8cTWvgQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=M2caa8uq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8370606A683;
	Fri,  4 Dec 2026 11:29:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=M2caa8uq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2CECA1F00A07;
	Fri,  4 Dec 2026 11:29:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796383799;
	bh=7BLeYfZKCaAPrdYcVSjzQWyZHw2Ybn4I/diF8Po714k=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=M2caa8uqJByD+Jpt5TJuQAKfdoYmUs7ER0Oqz0x8jMvNJ0TGMAfl/khk63AEt0S3A
	 GJu5GwM/GfFwMZbhq6/IQH/JTACepYz/3ZEPQYGTUtdDVkqUUGTYrx9+WflYvAonYV
	 iDhW8eUlXhijqIGN27SdbihLlHyDMQy3QmlG2Tfc=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Wayne Lin <Wayne.Lin@amd.com>,
	Jackie Liu <liuyun01@kylinos.cn>,
	Alex Deucher <alexander.deucher@amd.com>
Subject: [PATCH 6.12 330/555] drm/amd/display: Fix logger leak on perf trace allocation failure
Date: Fri,  4 Dec 2026 19:06:13 +0900
Message-ID: <20261204100622.454830548@linuxfoundation.org>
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
@@ -970,6 +970,8 @@ static bool dc_construct_ctx(struct dc *
 
 	dc_ctx->perf_trace = dc_perf_trace_create();
 	if (!dc_ctx->perf_trace) {
+		kfree(dc_ctx->logger);
+		dc->dml.logger = NULL;
 		kfree(dc_ctx);
 		ASSERT_CRITICAL(false);
 		return false;


