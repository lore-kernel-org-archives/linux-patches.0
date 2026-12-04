Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796381694;
	b=MoSvzVHG/KoqyME2EvaFXwDRpZBVYRtB7OihtWS0ksd1Rz4wV7AB9iyJKK8Pcg0ofxXU
	 zjPhSylbTC1KVYfEqlOOTESfo9Wfmen+FW4s6c7j5TvubarvYU3AALLzl/VMbxk1ijhbH
	 VwJ7bFRCoV7kRUIJDt34zMjOLax6MtcyNLUB3Go4PlojlOCzEW1Y0sGAXtvAvJH/SIAJl
	 D7mGUKP/1Tw3SabiW30kYyy2Cw45Sd97QAql31dnKP5uqRhCiRQ5qsgIG6gsjMSQRxz1Z
	 RvWpvVAFtbwfoWO+Ja/6h+zi8iI10cLg6hrPk7VP3Aa9z6SvSWiYDOPHsXT4Bd5Uv6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796381694;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=f8JgG2sqWk1zyBr5boS3bYD/BPYwJQu7yDarEXtK/jM=;
	b=ZlTpeaVI1j+FbmgfzbVkRMRrYkK76pQl6H9kUvwM4mXvqmt2Dq6tEayTPpjCAthnjm1R
	 p7ApKkxwolUbmmyhlgkYmwuO4U02XYhDiQIxgIenbUNeyAskNoTCr2THCjMiNj70PEdad
	 C/ws2qe2jmbyFpNujlrV8KSPxIGlbqTEeyG/3Hedy0MNLoWy1yCTt1AAyx/jImoY90XwS
	 xl1mYMFLc61IbjnEBpV9hMq9NktbJLzXGBckofx0fyLMfRZD71HFXF2a6PvaxijBTMrBH
	 Bgs9sqKiLtXZajGP6mIk4xksH03NQkoh7iSE6tQlvQa3R6gUj0a+q4SARTvxj97uhhQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="AEVpC9U/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74741606A32C;
	Fri,  4 Dec 2026 10:54:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=AEVpC9U/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E21361F000C2;
	Fri,  4 Dec 2026 10:54:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796381694;
	bh=f8JgG2sqWk1zyBr5boS3bYD/BPYwJQu7yDarEXtK/jM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=AEVpC9U/PWLbYdV71QlIDwC45PgXs5u4Zpjm+2jqX1DdG71cIHsHRuR7OHUaxlCOo
	 X16Dx5xDgNma4szaAN/H7gEKoE1Hwa1e2QN78QJW60PM20nxxqk7REX+06fOPdYMjk
	 rr16Jh6hfhAheyYafFYgeUAP4QmImWrnAuQ+5aGs=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
	Rob Clark <robin.clark@oss.qualcomm.com>,
	Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 133/703] drm/msm/gem: Disallow nr_bos for VM_BIND contexts
Date: Fri,  4 Dec 2026 19:00:32 +0900
Message-ID: <20261204100631.359544688@linuxfoundation.org>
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

From: Rob Clark <robin.clark@oss.qualcomm.com>

[ Upstream commit b3b44f7508c7f01273ba773595b7787883ceb4e0 ]

If using VM_BIND, it is invalid to attach BOs to a GEM_SUBMIT ioctl.
Only the VM_BIND ioctl should be used for binding objects.

Fixes: 2e6a8a1fe2b2 ("drm/msm: Add VM_BIND ioctl")
Reviewed-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Signed-off-by: Rob Clark <robin.clark@oss.qualcomm.com>
Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Patchwork: https://patchwork.freedesktop.org/patch/765330/
Message-ID: <20261102172001.508440-3-robin.clark@oss.qualcomm.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/gpu/drm/msm/msm_gem_submit.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/msm/msm_gem_submit.c b/drivers/gpu/drm/msm/msm_gem_submit.c
index d55897c358371..2997b98b6f874 100644
--- a/drivers/gpu/drm/msm/msm_gem_submit.c
+++ b/drivers/gpu/drm/msm/msm_gem_submit.c
@@ -280,7 +280,7 @@ static int submit_lock_objects_vmbind(struct msm_gem_submit *submit)
 	struct drm_exec *exec = &submit->exec;
 	int ret = 0;
 
-	drm_exec_init(&submit->exec, flags, submit->nr_bos);
+	drm_exec_init(&submit->exec, flags, 0);
 	submit->has_exec = true;
 
 	drm_exec_until_all_locked (&submit->exec) {
@@ -593,6 +593,9 @@ int msm_ioctl_gem_submit(struct drm_device *dev, void *data,
 			return -EINVAL;
 	}
 
+	if (msm_context_is_vmbind(ctx) && args->nr_bos)
+		return UERR(EINVAL, dev, "invalid nr_bos, must be zero for VM_BIND contexts");
+
 	queue = msm_submitqueue_get(ctx, args->queueid);
 	if (!queue)
 		return -ENOENT;
-- 
2.53.0



