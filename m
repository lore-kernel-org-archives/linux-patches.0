Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797869942;
	b=ngWu/jp8jvpaGFmdo7w7GfjxgCS+zkYCG7auuVuGIMa6AlVg8vRb2QUEaWhrllEmzcH0
	 ioWYnjVOyb0bmhYJBykfGLlSN202sOXFBt8lZNDy8CpXAEmX8ulVqXN1HIMCwI4cCF5AO
	 Igo9g9x+Bcy6s45F2+JLtSkXdXEMsbQ0J9LEmn/iTutzpURE9bHc9cKe03AB0gTLC/JLl
	 IzU5ei9GiGN/A7iBhIEZRIFPHYE3BzBXiLFCwsk1ScwK9ffJlWPkciJbJrG5jjrRTJRtW
	 gmfbDVtGeLgfS5zJgyKr36ADjqvb+pCNYpmVycrdPcrjnFY+OGF1jbDDjWfzv0kDg3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797869942;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=Zjv/2B7AzbrK5sx0TS1c8kMJkZq/uZobRBw1MnbXJ8o=;
	b=EnQq6Ros2Ekzuh/aRs0qBP7dU1t2CDCC6dd2PbRXzNJw9A8NPjTM5Pciwp1GRXOFz4bs
	 IK+JXAp/6cqJgWgXniqBukfPsBupUNbWM7njX+339DG93oXRSNGSb4fTJTd3Tz6R7wGMk
	 PKyIJpNBqg0+3tSuSgMDRM1JnQCsUFf6ijPg+fvINkRFqxD0MGExs8tKlcViraakY12GL
	 Ps3dVFzQM7N8y8EnrQHvz+OkhQETl86751v1IS39bOz6xFtlImqABvDqev5dRJlEz6EUu
	 dloQm02XIC2Wjx6iUq3zQSQ7pldY4+SbPqSIa6xYsTHgu2qon6X+KU5X410oiD2kwQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=RWYwEwkh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0977606A337;
	Mon, 21 Dec 2026 16:19:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=RWYwEwkh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CE9741F000DA;
	Mon, 21 Dec 2026 16:19:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797869942;
	bh=Zjv/2B7AzbrK5sx0TS1c8kMJkZq/uZobRBw1MnbXJ8o=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=RWYwEwkhSVe3PLpWvo27IH/V600Z6Oi6xC0qYU+yTLIUbS/soRkdkjNwcdgfb6hHs
	 6S0XSq8UphJf7Kkn1+Ea36DKwjo8kw2e+cRHG3LCwTHduA1ZKNkhtb7A+UHyQao0MY
	 uV9KGn6wN0Df61r6sm3jcWSIQrOHY1qN/Ai2/Lc8=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Martin Hodo <martin.hodo@intel.com>,
	Umesh Nerlige Ramappa <umesh.nerlige.ramappa@intel.com>,
	Shekhar Chauhan <shekhar.chauhan@intel.com>,
	Joonas Lahtinen <joonas.lahtinen@linux.intel.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 239/336] drm/i915/perf: Enable the stream before installing its fd
Date: Mon, 21 Dec 2026 16:53:00 +0100
Message-ID: <20261221155108.927942295@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221155103.306125005@linuxfoundation.org>
References: <20261221155103.306125005@linuxfoundation.org>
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

6.18-stable review patch.  If anyone has any objections, please let me know.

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
index 1658f1246c6fa..a7b767f29b5e6 100644
--- a/drivers/gpu/drm/i915/i915_perf.c
+++ b/drivers/gpu/drm/i915/i915_perf.c
@@ -3899,15 +3899,25 @@ i915_perf_open_ioctl_locked(struct i915_perf *perf,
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
@@ -3915,6 +3925,8 @@ i915_perf_open_ioctl_locked(struct i915_perf *perf,
 
 	return stream_fd;
 
+err_enable:
+	i915_perf_disable_locked(stream);
 err_flags:
 	if (stream->ops->destroy)
 		stream->ops->destroy(stream);
-- 
2.53.0



