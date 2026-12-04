Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796381692;
	b=0eXM8tRnYPKM97RZutBMzjYnceG7A2hJC8yeqhvvgIkODrpDmp38H43u/hiFmUNahgyY
	 VeryKOqZ3bVHQJlwf0QtI2GYVGzLOM357NXQIvYX8ESiPldazDhha+QvpcA3tmOilFucD
	 FwSAdsc/kFtK27BXClbXMNTRt+iVSILdDT0zb146pN2f4jj3gB72FtSRLYyTct1bJKgBu
	 9zCMJNi6TMsZ94TOSa4XAZNg5imUNGzLNi30o+DqbUHdn+FY8CqEvg+21rZAoUi5BNDp8
	 697S/ox9rdPlBlTqyYk/0bZnYqNJCLBqWDCFde+qNgdUITv24qXOLYm3ZAEnm4HEJUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796381692;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=9VFXjbE482xZc4+atKG1vPdtuSF1bbE182E1qEJ5vX0=;
	b=RHeLFfK4z+FJjiZRT/0dlBkVL4RrSdt4evrO9GDAYAq5H4OqkMzkEiW4RL30F9RD5V9U
	 vbI+8IzNTO2xkLB/JX+EuvZ3ujTJ5FKnhjP+zQkzf/M8ErUCLoTxMj4ga9xiICBxsUafN
	 11ZKLGqs+/2fu+zNMWVxBO/1wsk4M7766UZgX44Tm3YD10Wo+5gbpyn9BZ55vuqrEwOKL
	 3GY9ZPCsAAQzktnM1DrnEeo/Tht7whvZYuoOlif1+lvHWlLaXG/7v8MpkZI+49PuhTX6S
	 CgeMN5SUU6G4Evl2MPvGV3VPmNybLl0nejsWWmLcowxKCOUgFJQzKvnY/EWQz301V+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=LdCrSkk8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38881606A322;
	Fri,  4 Dec 2026 10:54:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=LdCrSkk8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A2A1B1F000CE;
	Fri,  4 Dec 2026 10:54:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796381692;
	bh=9VFXjbE482xZc4+atKG1vPdtuSF1bbE182E1qEJ5vX0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=LdCrSkk8jscqYNebg4EXJZB/nmjtiNcMcmDjCXlCwZX9SeaWwpPQ+KGuQP5cBs7Eq
	 CAMXIEyWepc9rBXx5Jxa2bmxLac1CcdRNBwHkbpFnkHLpacvGY+3ClODf8pBiw6j6S
	 PFH4wEFMKpyTfrYD1ZMpmSdb43Tx7dwFQpxJAl3Y=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	=?UTF-8?q?Thomas=20Hellstr=C3=B6m?= <thomas.hellstrom@linux.intel.com>,
	=?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>,
	Rob Clark <rob.clark@oss.qualcomm.com>,
	Rob Clark <robin.clark@oss.qualcomm.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 132/703] drm/msm: Remove abuse of drm_exec internals
Date: Fri,  4 Dec 2026 19:00:31 +0900
Message-ID: <20261204100631.324592173@linuxfoundation.org>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

6.18-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Thomas Hellström <thomas.hellstrom@linux.intel.com>

[ Upstream commit 8c0e0b4628e5fd98bc614378f1aff4c1c8c26310 ]

The code was reading drm_exec internal state to determine whether
the drm_exec structure had been initialized or not, and therefore
needed cleaning up, relying on undocumented behaviour.

Instead add a bool to struct msm_gem_submit to indicate whether
drm_exec cleaning up is needed.

Signed-off-by: Thomas Hellström <thomas.hellstrom@linux.intel.com>
Acked-by: Christian König <christian.koenig@amd.com>
Reviewed-by: Rob Clark <rob.clark@oss.qualcomm.com>
Patchwork: https://patchwork.freedesktop.org/patch/715502/
Message-ID: <20260331092023.81616-3-thomas.hellstrom@linux.intel.com>
Signed-off-by: Rob Clark <robin.clark@oss.qualcomm.com>
Stable-dep-of: b3b44f7508c7 ("drm/msm/gem: Disallow nr_bos for VM_BIND contexts")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/gpu/drm/msm/msm_gem.h        | 1 +
 drivers/gpu/drm/msm/msm_gem_submit.c | 4 +++-
 2 files changed, 4 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/msm/msm_gem.h b/drivers/gpu/drm/msm/msm_gem.h
index 1bf228d0f8dab..fb6992353536b 100644
--- a/drivers/gpu/drm/msm/msm_gem.h
+++ b/drivers/gpu/drm/msm/msm_gem.h
@@ -458,6 +458,7 @@ struct msm_gem_submit {
 	bool bos_pinned : 1;
 	bool fault_dumped:1;/* Limit devcoredump dumping to one per submit */
 	bool in_rb : 1;     /* "sudo" mode, copy cmds into RB */
+	bool has_exec : 1;  /* @exec is initialized. */
 	struct msm_ringbuffer *ring;
 	unsigned int nr_cmds;
 	unsigned int nr_bos;
diff --git a/drivers/gpu/drm/msm/msm_gem_submit.c b/drivers/gpu/drm/msm/msm_gem_submit.c
index 2b6b5297f0592..d55897c358371 100644
--- a/drivers/gpu/drm/msm/msm_gem_submit.c
+++ b/drivers/gpu/drm/msm/msm_gem_submit.c
@@ -281,6 +281,7 @@ static int submit_lock_objects_vmbind(struct msm_gem_submit *submit)
 	int ret = 0;
 
 	drm_exec_init(&submit->exec, flags, submit->nr_bos);
+	submit->has_exec = true;
 
 	drm_exec_until_all_locked (&submit->exec) {
 		ret = drm_gpuvm_prepare_vm(submit->vm, exec, 1);
@@ -307,6 +308,7 @@ static int submit_lock_objects(struct msm_gem_submit *submit)
 		return submit_lock_objects_vmbind(submit);
 
 	drm_exec_init(&submit->exec, flags, submit->nr_bos);
+	submit->has_exec = true;
 
 	drm_exec_until_all_locked (&submit->exec) {
 		ret = drm_exec_lock_obj(&submit->exec,
@@ -526,7 +528,7 @@ static void submit_cleanup(struct msm_gem_submit *submit, bool error)
 	if (error)
 		submit_unpin_objects(submit);
 
-	if (submit->exec.objects)
+	if (submit->has_exec)
 		drm_exec_fini(&submit->exec);
 
 	/* if job wasn't enqueued to scheduler, early retirement: */
-- 
2.53.0



