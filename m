Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796386500;
	b=do/4oIYlUKJvPXP4M7wwjyDt1OF6i3OZMO6ieI0qN4tTTtKqOkjIJGmxNKTEZddjxmSy
	 319Qnnqi7l7z2DBbfpj6almsG5SA3Cev+Uujxrg96hLLiMXGx6e12cr75RVco4ABlFoS2
	 TUHdBm8xZhIz42ZCEPhR0WovA2ewYvXQ1OrIAWfh2O5v7A4wYxeouxKO8i4eGunvkaLdG
	 b+QWeJxYVtZr6ZbAjN1NsvFODBzguRWz9lvEA7tRp8nhPzI+vhXai/n7C4rXb+N3V48sI
	 dtT8Gc1IWD9PBc5cUT7gmtaNw1od60k9ZxA8Vmho9EKCosVhaOP82Z9EwchI5WHr/1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796386500;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=7xdQm69YNOrKFpf4NJVD4rOofazdAFee7FRRsQhm8Dg=;
	b=oTk0/C4w2KHPiM3GaPoVyLlVGR5ad1aYqzas04Mb/DHgTezEtdukvRxo6PijjVfw6SXO
	 U8gREo7n6awFigqduWd9O4DrdiiKxOSIjhumUZQg1MfbWGlh0V44JiV1H3hbnZ6UveGcj
	 5H7INn8WktLC9PU1XZKSMhNQeb4l8/yJAEDryuAwglhPa6F6NqyuYpj+w3EJ65MyScWpw
	 Vmx+ANzj42BUZyDmxcocP7Bacnmj9iWia+0VcNpJUbQ4HaINO18WZpd2HJ+35D5q1zFRL
	 lDsy/wULeNXsYyNepFTPUKuKMQ4sxaf62gGc10P0uvlTig2US9vTwKK4YLl0jBhC0mg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="mTo/qnzt";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A7E0606A322;
	Fri,  4 Dec 2026 12:15:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=mTo/qnzt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6EA501F00936;
	Fri,  4 Dec 2026 12:14:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796386500;
	bh=7xdQm69YNOrKFpf4NJVD4rOofazdAFee7FRRsQhm8Dg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=mTo/qnzt4TdRYpaOET54an//PAYmTyKs4/1BG8IumIfQPXUxqdQN0E4yjoZxO83gO
	 BVTm1NqJgbzBFtRGG7+KDpSTSX9jN9hlRt+J9JlxBN1KjkU1XAD2EuGOB0NegzfDpT
	 8K7dGeqtj7wUm4uQBXKM1HHS6yNtF+WzbcpN7VqI=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Wayne Lin <Wayne.Lin@amd.com>,
	Jackie Liu <liuyun01@kylinos.cn>,
	Alex Deucher <alexander.deucher@amd.com>
Subject: [PATCH 6.6 0990/1167] drm/amd/display: Fix logger leak on perf trace allocation failure
Date: Fri,  4 Dec 2026 19:06:57 +0900
Message-ID: <20261204100727.989957443@linuxfoundation.org>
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
@@ -889,6 +889,8 @@ static bool dc_construct_ctx(struct dc *
 
 	dc_ctx->perf_trace = dc_perf_trace_create();
 	if (!dc_ctx->perf_trace) {
+		kfree(dc_ctx->logger);
+		dc->dml.logger = NULL;
 		kfree(dc_ctx);
 		ASSERT_CRITICAL(false);
 		return false;


