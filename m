Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797433100;
	b=bU89yHF9qS8TasmjMmcOWLVlQmB5CN0KFi0s5oEcuShJK2ciAONlTkMzA12MSv9o8oss
	 SALwI87ws9NyRDA4ry+27ez6VVI6RUlXFM4h3bj/0xLvw/knqiAhKRkI+8RJ5S85yHpzM
	 /wHs566nVgg4h3oGqCJvWP8SHpzI7/TQKiFutomJ8qlu6sF92FGTfGwA9kYiDCmqt4PO7
	 GL+qAtbgiA6z0w7FOqXMPE1INXgunLSSUk3Rlk6ZiogmB5P4g0SBYUGDx5NagIYESjFOa
	 PoPeernB3WNX+2ux+tRz+D+O0zRo9iVtfj7DlOSe62dI7fCgHP3gRP/Hm1wxLYDcXwA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797433100;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=58GYThVRGQSZ6MheWq18iwhJW0ZHjxgc6OPLr8ifeEE=;
	b=4mevavhWYA1U6KSDIaVDg3hJxjbtJsSxMducT7mSzV+98kqc1p4dg6k5BUXP5z4SfBKu
	 kf1kcWGrflWVJ7xaQY+Zo2XQTACPhxGGFg54UQe9Y4NDgdGUBxy0f/RRi/lzPQH85Dsu2
	 u6Vp8mrlURM0JPsG6sd64Ulbvk8XL0aCT63VF6K39uWCrguKaKjtxXwnRsNOWFeICzrH1
	 gSqGg9WvLL7lwsrdqVZEa2uQL/GasI/rj1ZBTXf+kCZKzd9ycoNkuHK1gQqXdysMYSzzQ
	 AhPaHahOI+HLVDCaZ04QODvCBNGuFf0affgglf8GIQRyBXDembpm/zHURBcLCBG4Npw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=uGZiCjEf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EAB0C606A336;
	Wed, 16 Dec 2026 14:58:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=uGZiCjEf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 032621F00936;
	Wed, 16 Dec 2026 14:58:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797433099;
	bh=58GYThVRGQSZ6MheWq18iwhJW0ZHjxgc6OPLr8ifeEE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=uGZiCjEf2TUlrFzmq+4fkZZkwXEJXLZ2UODYVGXdN/HwPuw+xZSKmdMg9LLK8mF5C
	 OgWWqiHjhsyH2UlGvaWrY9NTFlPi2iGbPgZNjPTcl/EyzIASOkAlNGGKMdUW15I9aX
	 wIGKeyqOdQM9KWbemutUdQ4pwISlntQwayhK2N8Q=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Martin Hodo <martin.hodo@intel.com>,
	Daniele Ceraolo Spurio <daniele.ceraolospurio@intel.com>,
	Rodrigo Vivi <rodrigo.vivi@intel.com>,
	Alan Previn Teres Alexis <alan.previn.teres.alexis@intel.com>,
	Joonas Lahtinen <joonas.lahtinen@linux.intel.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 0085/1124] drm/i915/pxp: access the component data under lock when sending IO messages
Date: Wed, 16 Dec 2026 15:37:06 +0100
Message-ID: <20261216145344.767638886@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145342.712504757@linuxfoundation.org>
References: <20261216145342.712504757@linuxfoundation.org>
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

From: Daniele Ceraolo Spurio <daniele.ceraolospurio@intel.com>

[ Upstream commit 7e0b3d43fd0ae839bcc8370efdf9780247df9dd0 ]

When the mei_pxp component is removed, the pxp_component pointer is
cleared (under lock) and the pointed memory released by the
i915_pxp_tee_component_unbind function. The component is not normally
removed during active driver usage, but a privileged user can explicitly
remove it with rmmod, so we need to make sure we only access the pointer
under lock.

Discovered using AI-assisted static analysis confirmed by Intel Product
Security.

Reported-by: Martin Hodo <martin.hodo@intel.com>
Fixes: cbbd3764b239 ("drm/i915/pxp: Create the arbitrary session after boot")
Signed-off-by: Daniele Ceraolo Spurio <daniele.ceraolospurio@intel.com>
Cc: Rodrigo Vivi <rodrigo.vivi@intel.com>
Cc: Alan Previn Teres Alexis <alan.previn.teres.alexis@intel.com>
Reviewed-by: Rodrigo Vivi <rodrigo.vivi@intel.com>
Link: https://patch.msgid.link/20261202215920.420788-5-daniele.ceraolospurio@intel.com
(cherry picked from commit e7c482727f7e2141e0a68aa1c78eb94b8da8684f)
Signed-off-by: Joonas Lahtinen <joonas.lahtinen@linux.intel.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/gpu/drm/i915/pxp/intel_pxp_tee.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/i915/pxp/intel_pxp_tee.c b/drivers/gpu/drm/i915/pxp/intel_pxp_tee.c
index 1784153f0cf85..a42b786b56126 100644
--- a/drivers/gpu/drm/i915/pxp/intel_pxp_tee.c
+++ b/drivers/gpu/drm/i915/pxp/intel_pxp_tee.c
@@ -61,11 +61,13 @@ static int intel_pxp_tee_io_message(struct intel_pxp *pxp,
 				    u32 *msg_out_rcv_size)
 {
 	struct drm_i915_private *i915 = pxp->ctrl_gt->i915;
-	struct i915_pxp_component *pxp_component = pxp->pxp_component;
+	struct i915_pxp_component *pxp_component;
 	int ret = 0;
 
 	mutex_lock(&pxp->tee_mutex);
 
+	pxp_component = pxp->pxp_component;
+
 	/*
 	 * The binding of the component is asynchronous from i915 probe, so we
 	 * can't be sure it has happened.
-- 
2.53.0



