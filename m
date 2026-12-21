Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797869141;
	b=4Z/JYvUn5lA/66jSVpt891nWL2qvFgcsoPKDs3xgMDJMchC+bKsm0KqFumAGHAehRIz4
	 IR6tzMqj692X6d7XydLMSLLf6BLe161feS86zg+PWlylqJLyD1JccMMpHpLF+L1WNaohP
	 w7R3+bcCq9d6wW+cMhrWz8LFztK6mA52rpaXQiFhqD6xdqkk45FC79K8krGlI+QFFMXaf
	 3ZaR2pYQJIIrOHbJ7OOnfr86Ne5M1bditj74ZwvGs5s6cf+hjn4KeFGTnlHiQ4mCvpAYM
	 NAUqgZ9IRSqSwlKrPMUHJYSbIDcnIwI3butthjucjOXYZXtMlOMQx8ZgJ0ja0s9RNCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797869141;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=rRjNv3ERHUB1qmgbB+Vp3NveaPxg2OE75ORQuApNM5Q=;
	b=hCVrEyVUlKvwdOHyM2jTNxP2wZ5jj8eqR0yZAUtzBoLkoG61bakyp6y1hz6RtmnM+7SN
	 sIQXu1so24iLZ8xx0leGxwheyBKn1J/XnRze8yBAFxkPyBda7N9b/XenSzooCigO85ucP
	 pBSjIQB952vMhh45m0gX2kFsqvL52yWT/iz4/e2jvEs2hbbFjoknCnX/D+BjNQeTawm15
	 TbtWjvBcq0waGLAk0gG220n4rnYvnkUGI1U7mo4e5d7wI67IrW/o3W3YGX0upbP9RyX4z
	 BO7bazg2ABHKqekKMSYgKTGrN/Ie4fkKr4T/qpAiEk5MRAQpnCFjRsotFJV3RsPe6Cw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ts93f7tK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B50FC606A31A;
	Mon, 21 Dec 2026 16:05:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ts93f7tK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 014641F000DB;
	Mon, 21 Dec 2026 16:05:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797869141;
	bh=rRjNv3ERHUB1qmgbB+Vp3NveaPxg2OE75ORQuApNM5Q=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ts93f7tKU6AVrt1vB9FzrAb8iECYqtrvL+/J4nRDktpDuw7PZNfrGtwwoSUq8AgIj
	 wEy81YGg26swFDQtjkk7HQbvn5v6XgXj2kpsGw9cMYmpP4QwhfBQWo+1cXNAoB0Fwn
	 zsMcscj1YU9KfJq9iZrUFR0x55bdYnhKf9nJH66g=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Martin Hodo <martin.hodo@intel.com>,
	Umesh Nerlige Ramappa <umesh.nerlige.ramappa@intel.com>,
	Shekhar Chauhan <shekhar.chauhan@intel.com>,
	Joonas Lahtinen <joonas.lahtinen@linux.intel.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 279/359] drm/i915/perf: Enable the stream before installing its fd
Date: Mon, 21 Dec 2026 16:52:59 +0100
Message-ID: <20261221155112.528972703@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221155105.993400613@linuxfoundation.org>
References: <20261221155105.993400613@linuxfoundation.org>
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

From: Umesh Nerlige Ramappa <umesh.nerlige.ramappa@intel.com>

[ Upstream commit 164ea2714c8ce1b9c773866141d46ac2dede0f98 ]

Enable the stream before installing the fd. Once the fd is visible
to userspace, file operations can run concurrently with this thread
and they only take stream->lock, which is not held here. In
particular, an I915_PERF_IOCTL_DISABLE racing with the middle of
i915_perf_enable_locked() could clear stream->enabled and cancel a
poll timer that has not been started yet, leaving the stream with
enabled == false and the timer armed. Nothing would then cancel that
timer before the stream is freed on release.

Discovered using AI-assisted static analysis confirmed by Intel Product
Security.

Fixes: 2db609c01495 ("drm/i915/perf: Replace gt->perf.lock with stream->lock for file ops")
Reported-by: Martin Hodo <martin.hodo@intel.com>
Signed-off-by: Umesh Nerlige Ramappa <umesh.nerlige.ramappa@intel.com>
Reviewed-by: Shekhar Chauhan <shekhar.chauhan@intel.com>
Link: https://patch.msgid.link/20261209222623.4080906-5-umesh.nerlige.ramappa@intel.com
(cherry picked from commit ebc05515b3f1735896e8b4adb5bb8e6b523b70e3)
Signed-off-by: Joonas Lahtinen <joonas.lahtinen@linux.intel.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/gpu/drm/i915/i915_perf.c | 20 ++++++++++++++++----
 1 file changed, 16 insertions(+), 4 deletions(-)

diff --git a/drivers/gpu/drm/i915/i915_perf.c b/drivers/gpu/drm/i915/i915_perf.c
index 19b82427aa412..96823dcd3fae2 100644
--- a/drivers/gpu/drm/i915/i915_perf.c
+++ b/drivers/gpu/drm/i915/i915_perf.c
@@ -3900,15 +3900,25 @@ i915_perf_open_ioctl_locked(struct i915_perf *perf,
 	if (param->flags & I915_PERF_FLAG_FD_NONBLOCK)
 		f_flags |= O_NONBLOCK;
 
+	/*
+	 * Enable the stream before installing the fd. Once the fd is visible
+	 * to userspace, file operations can run concurrently with this thread
+	 * and they only take stream->lock, which is not held here. In
+	 * particular, an I915_PERF_IOCTL_DISABLE racing with the middle of
+	 * i915_perf_enable_locked() could clear stream->enabled and cancel a
+	 * poll timer that has not been started yet, leaving the stream with
+	 * enabled == false and the timer armed. Nothing would then cancel that
+	 * timer before the stream is freed on release.
+	 */
+	if (!(param->flags & I915_PERF_FLAG_DISABLED))
+		i915_perf_enable_locked(stream);
+
 	stream_fd = anon_inode_getfd("[i915_perf]", &fops, stream, f_flags);
 	if (stream_fd < 0) {
 		ret = stream_fd;
-		goto err_flags;
+		goto err_enable;
 	}
 
-	if (!(param->flags & I915_PERF_FLAG_DISABLED))
-		i915_perf_enable_locked(stream);
-
 	/* Take a reference on the driver that will be kept with stream_fd
 	 * until its release.
 	 */
@@ -3916,6 +3926,8 @@ i915_perf_open_ioctl_locked(struct i915_perf *perf,
 
 	return stream_fd;
 
+err_enable:
+	i915_perf_disable_locked(stream);
 err_flags:
 	if (stream->ops->destroy)
 		stream->ops->destroy(stream);
-- 
2.53.0



