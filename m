Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797869945;
	b=Ch1pT+gVJhhPi+33vldg9Wa+5Cu9eJeoRZ2Qyc4mX/uqFKkbMoScuKyOPqxXGGVxhWVG
	 1gA53hqbp6oQFDVvZxncqtQGKkwaMWCfw8IRTlmhwCxcS2klq1m6DuaLx1Tw6WNu3X+X/
	 3OTTZgxfXDurnn37p8EMduBplIuWd305inXOtpyv588rIw8fIsecH+Ouv94wkohS+/Tmc
	 986+Ka9EUpHst0ddtFvBSdjm5bVeXwOZRicPhf3ZdPQajPdko0yH+7MBhNbRk2ief1dCQ
	 IvDm3okvW0KZ2AP/E1mS9GTeJ84QJkIYONlZRm5njtbVeuCk7A5od6yfGjfNjEIz/lA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797869945;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=jtTswfq3oBohaWjxY9z5bR+6Nwf9xxhpDp6bMoaY85I=;
	b=0H6GY/su1u3kKJwTw7+KvNR4U8yIPwTtbiWJbW80VZNE3C9Hpm9vwGrSLEoMhs8eErqa
	 1Q514zKXYyM1H5qpZX/lj6sXLp5eIpIfreefaQSy1LyBW9rWyFyQEiH40B4TmJdJUapPs
	 3ZNyqkyxbkFqMWK7Sxf2wKNN+H9WQ9FglOmSB/CcgYQgMuhzMV1Nc92l14sctzbvu54c4
	 uyeI+2VmQTljriG41rxmEQqDUP2Dg5BDyC50P8M6xczL3PzYtpXDiTO6T8XhZPtrDuP4s
	 BihAydCKdM1hFzoFBKKlM3I2A+366+XFnbu8voRbAz1Nl3EAz88jQ2GWXNAtAjrICag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=SInzsjvc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA122606A336;
	Mon, 21 Dec 2026 16:19:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=SInzsjvc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 568D91F000D9;
	Mon, 21 Dec 2026 16:19:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797869944;
	bh=jtTswfq3oBohaWjxY9z5bR+6Nwf9xxhpDp6bMoaY85I=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=SInzsjvckjF1amMnCpqNJU9uG7pr+P6fWdkmhZ534saHfjTFWwGZX7Klmds0eAKRc
	 HIszurIh9OdSpsUHSapsF83EcojfO3a8xFepHKywoxNXa/K6kvwQufQUSNZsQHmXmj
	 Lae4HGxE8HjdzkDVn+IDz2zk8Da97qmz+tAKQcIw=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Martin Hodo <martin.hodo@intel.com>,
	Umesh Nerlige Ramappa <umesh.nerlige.ramappa@intel.com>,
	Shekhar Chauhan <shekhar.chauhan@intel.com>,
	Joonas Lahtinen <joonas.lahtinen@linux.intel.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 240/336] drm/i915/perf: Remove sysfs group on OA config idr_alloc() failure
Date: Mon, 21 Dec 2026 16:53:01 +0100
Message-ID: <20261221155108.952958313@linuxfoundation.org>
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
index a7b767f29b5e6..50c6643143f47 100644
--- a/drivers/gpu/drm/i915/i915_perf.c
+++ b/drivers/gpu/drm/i915/i915_perf.c
@@ -4739,7 +4739,7 @@ int i915_perf_add_config_ioctl(struct drm_device *dev, void *data,
 		drm_dbg(&perf->i915->drm,
 			"Failed to create sysfs entry for OA config\n");
 		err = oa_config->id;
-		goto sysfs_err;
+		goto remove_sysfs;
 	}
 	id = oa_config->id;
 
@@ -4749,6 +4749,8 @@ int i915_perf_add_config_ioctl(struct drm_device *dev, void *data,
 
 	return id;
 
+remove_sysfs:
+	sysfs_remove_group(perf->metrics_kobj, &oa_config->sysfs_metric);
 sysfs_err:
 	mutex_unlock(&perf->metrics_lock);
 reg_err:
-- 
2.53.0



