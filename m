Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797869144;
	b=QEG9/iMmGQiVkRhfwZbNmP5sMbGT5qom/ZN8wYu03XH9txKwNKOjqeEpuNgjZnbX1qu5
	 4icApJNEMM0KABdz7aazZsx/lNRKrnnvVA+plIDx+SiM2mv+Aiu3GNXQP5ioXJFElLT6C
	 XRWbRgOM9rTduu3xM+T/KIpqNy4kVe39QACbF+1HnsJN6u0w223P3tgb0rM9Hlsz1H82w
	 PCZ3T9ALetymDsIMz8a3fWlibeFk6CDCUUusnFo1yr81tcf4ZnGuMH3NisaOpqhVtDpSJ
	 B6/+LnfvhWCUaI7keGm8JkPBHDKBfCA4+5FYLl0/b5QpmTX9/xjC1t233aApXnVSTqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797869144;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=DnQycv3P/qqczp7oKrMS69wweqDy/OiWnRicONkezT8=;
	b=BwC7T1SN74NOdfgXFdZVtq4hr8yCcbn6zk/CtGwPkDT30puO/qiVMIUlTtxPwGb++JQx
	 osUq5Ls8ZuDtOlXzGc1AKAFnKMmzp7jshQFysmxxiq1FD9cW/2lf3eM8NFuGDEcj6S6vH
	 FuR4aUki8YmqfjBhuX2t1HwsdmJ++6AawAPb5kwNMG5uT3KzF14RAuZ9GwgqV+oqwy/W2
	 IKNq/u11lis/zO2ubvQguNWQbIvVia/uKHjejGds3i/9Slg2J35Us2znH9EkiaZ2hOyO1
	 zTk43Dv57TQ19zuTwV6mOsDv1BbSmHYw7e7F1ULZ71i5FVh42xPTvLyHH3YtcUyTLbw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=RGSng+1P;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21382606A31A;
	Mon, 21 Dec 2026 16:05:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=RGSng+1P
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 829EF1F000DA;
	Mon, 21 Dec 2026 16:05:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797869144;
	bh=DnQycv3P/qqczp7oKrMS69wweqDy/OiWnRicONkezT8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=RGSng+1PWxbE4pRWOjf8lKZGVmbWQOluADZPqSM6rxB6oeK1FbXV9zm7U9zVjsW05
	 dwO9i76z3Clet65X4uFN2Y8OBSUWWi8cUnXBmOcty4GyC6aPk87tOIxLd5k69yHl+n
	 uKVtr9HmMEfrFf+9oHTMPKbpbBeWHhJ4n4NwhcDY=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Martin Hodo <martin.hodo@intel.com>,
	Umesh Nerlige Ramappa <umesh.nerlige.ramappa@intel.com>,
	Shekhar Chauhan <shekhar.chauhan@intel.com>,
	Joonas Lahtinen <joonas.lahtinen@linux.intel.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 280/359] drm/i915/perf: Remove sysfs group on OA config idr_alloc() failure
Date: Mon, 21 Dec 2026 16:53:00 +0100
Message-ID: <20261221155112.552468329@linuxfoundation.org>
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

[ Upstream commit cdf370cd9feb6407fd05af9b7161e6c931d3ba8d ]

If idr_alloc() fails, the error path jumps to sysfs_err, which only drops
metrics_lock and falls through to reg_err, where i915_oa_config_put()
releases the last reference and frees the config. The sysfs group is
never removed. Fix the error path so that sysfs group is also cleaned up.

Discovered using AI-assisted static analysis confirmed by Intel Product
Security.

Fixes: f89823c21224 ("drm/i915/perf: Implement I915_PERF_ADD/REMOVE_CONFIG interface")
Reported-by: Martin Hodo <martin.hodo@intel.com>
Signed-off-by: Umesh Nerlige Ramappa <umesh.nerlige.ramappa@intel.com>
Reviewed-by: Shekhar Chauhan <shekhar.chauhan@intel.com>
Link: https://patch.msgid.link/20261209222623.4080906-6-umesh.nerlige.ramappa@intel.com
(cherry picked from commit 508ef3a1c389c1e24eb9a96d673bc09297527d2c)
Signed-off-by: Joonas Lahtinen <joonas.lahtinen@linux.intel.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/gpu/drm/i915/i915_perf.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/i915/i915_perf.c b/drivers/gpu/drm/i915/i915_perf.c
index 96823dcd3fae2..abda7b1c49569 100644
--- a/drivers/gpu/drm/i915/i915_perf.c
+++ b/drivers/gpu/drm/i915/i915_perf.c
@@ -4728,7 +4728,7 @@ int i915_perf_add_config_ioctl(struct drm_device *dev, void *data,
 		drm_dbg(&perf->i915->drm,
 			"Failed to create sysfs entry for OA config\n");
 		err = oa_config->id;
-		goto sysfs_err;
+		goto remove_sysfs;
 	}
 	id = oa_config->id;
 
@@ -4738,6 +4738,8 @@ int i915_perf_add_config_ioctl(struct drm_device *dev, void *data,
 
 	return id;
 
+remove_sysfs:
+	sysfs_remove_group(perf->metrics_kobj, &oa_config->sysfs_metric);
 sysfs_err:
 	mutex_unlock(&perf->metrics_lock);
 reg_err:
-- 
2.53.0



