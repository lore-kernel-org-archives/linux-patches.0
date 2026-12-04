Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796382212;
	b=OthRyZt72DfEnaMxoXor4im2MJ3Y6B8Ir3tWcEmwY9e/w4HSy/F0RMQXLIH3omdZcE6E
	 5Yko2GJffj+QUzQM3TI+vgEkuir2Dxl5iQyDZ5+NHQwjRnKoXCcH0kIV4bTUQxsX8OF7x
	 zWb5Lg2o7ikMsOCsbow7VJpWqjvfq3X7btffVYDLyXixUye4CMq8+VEOwuAEUsavb8wtr
	 eBbSM4cMpRVA0TXSkPauoknwrtz7fVL1sz8IaVdmuub4q0J5rsiBtQx7fEUFv1BXbesKr
	 sDHnu2w6YHiRHNjsmLPYpma7GIztMzjfsiaM7z/PFWjjSXaUKIoj/qr49hEoJfMZYtw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796382212;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=K3AsEPY10G1t2BoEgGNNnNTWknegg0ccPcHq6xslql0=;
	b=weimbhZk8lAdz+LfqVsn5Cn19hyUfktTfK3ZrKHq089VtM/5gYFNZT0OXYdnUhLDW+UB
	 4bE9jBZ9Ns+04R3jwU+AbPip6J3QfZqpN9jxi6nhjtloMMpnB4ft366ALUl7v2d8V/Hq9
	 pyLvPrmXTBBBkGkyFl0sKEhxDgikRNxLP4rau7mFurvWPJJa71wjWDf3VGyF7zsvFjeh7
	 h4M5d3WZovniAPhbuH2XkPiUq2TE7UlRlCgBamL23Qc0lwooSY6ssR/VTfiJl6ouU2BcM
	 BIaMEX8vZyr2yY4HcZ6H1evvfO1OvFxO7Oq+upUjVGyec2AwtRtWmkOWPObkKCfti2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=pp7NQRZ8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23CDE606A322;
	Fri,  4 Dec 2026 11:03:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=pp7NQRZ8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 95B061F000CE;
	Fri,  4 Dec 2026 11:03:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796382212;
	bh=K3AsEPY10G1t2BoEgGNNnNTWknegg0ccPcHq6xslql0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=pp7NQRZ887lBqEjiAfozcxKQHeb2kcmM+rOy+nquly/6tUwjSqmrUMhugmEgXVPnu
	 DPb1aPZyjJYJg3/gsA5Lt2sYlv0DjELjfTkn8yLvuXfUK/o/ZMmDMdGtgFvd20N3X2
	 lzOqTDoIF5jNglMNwO6IA8gGLKDl2fdlHNMKuGgk=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Wayne Lin <Wayne.Lin@amd.com>,
	Jackie Liu <liuyun01@kylinos.cn>,
	Alex Deucher <alexander.deucher@amd.com>
Subject: [PATCH 6.18 355/703] drm/amd/display: Fix logger leak on perf trace allocation failure
Date: Fri,  4 Dec 2026 19:04:14 +0900
Message-ID: <20261204100637.253771386@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100627.522266145@linuxfoundation.org>
References: <20261204100627.522266145@linuxfoundation.org>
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
@@ -1023,6 +1023,8 @@ static bool dc_construct_ctx(struct dc *
 
 	dc_ctx->perf_trace = dc_perf_trace_create();
 	if (!dc_ctx->perf_trace) {
+		kfree(dc_ctx->logger);
+		dc->dml.logger = NULL;
 		kfree(dc_ctx);
 		ASSERT_CRITICAL(false);
 		return false;


