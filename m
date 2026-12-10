Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796911143;
	b=cN9FBEXKCQcXIYXQ669g1EZleUCB/MSKNtYb4Xh3uvFvtlCjS+yCjpr8OGipK4diJl3A
	 RSQw3AGV3DRamTUeQTAzOnqewfpNwZdLTu1EJVk6hEetwlW2GV8SPbp61KoZLwkahaxlm
	 gS6Y1nJ7lwwqKjLTOKgbeqY4d4fQS0eZjCwqPnQfK3Ehrl4P2qwX1mlA0wKjTO6NdZri5
	 QCR2ZCIB0rV3y6uodusVmNGZWoyj5KOMXqW06CCHX2w4DANZbwaVB7Rhd2aKXbLvdm/cz
	 yQB1biLSbYVoY3BM2XkSAx5USkgdbjdlcoXCY56fQc8BenOhjjvc6awsFE5NaBqp0qQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796911143;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=lnFzty43jCpjpbJboc+U9ngvSNC3ueFR+BrmJ8wVR48=;
	b=RcwMIFzI0TKF0+/Dxvfuczi3geNVSJ3MLzbaTVT2s2mJnd6xwJ484vyqTiHJiFSia+Du
	 02RSC8S6QodiwL3By9fGPHchRhQrCT9m2Wn4zrp9WR+GfmHHpQuCw2oLbQ1NFZQGAqNf1
	 QMN+q02L6I6VRC9sKRvo+BPCQCSUmihQlfoBzroiJ0Dw3x6gt7wtVahLAvF4rP2yCz2+e
	 xGh4y6Lke9KbvI38GpP7CumtBH/rX/JSSgZJFxFfatzbkBzh58DYIZyy+xUDjPhvcrgkv
	 aiEnrlGaf+ZIku2qu1Pvn4I5hHEQuhz7h3GICp3sij+KYSGjdO93hl2HEksUE3r1CgQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=PHk5RdMT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C1BE606A31A;
	Thu, 10 Dec 2026 13:59:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=PHk5RdMT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B7CAA1F0092B;
	Thu, 10 Dec 2026 13:59:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796911143;
	bh=lnFzty43jCpjpbJboc+U9ngvSNC3ueFR+BrmJ8wVR48=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=PHk5RdMTQS0U0uwm7z5epwpCVAU2hsYJMxNJAWI+lfgTbBwDGBZ/kJE66KGODM4Zt
	 zBGsRMRuVGQ0sfPVu/nHUjFJQiQmbyVRseB37T9WcORT/XT/aPbMRSmwKXhe/zHgZt
	 181EbXrZHA1w9rhg4cPo7vYoyB1QrmrPQ+cgBR+Q=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Andrea Righi <arighi@nvidia.com>,
	Changwoo Min <changwoo@igalia.com>,
	Tejun Heo <tj@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 361/509] sched_ext: Reset task fields after ops.exit_task()
Date: Thu, 10 Dec 2026 14:38:28 +0100
Message-ID: <20261210134032.916495300@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134023.226654407@linuxfoundation.org>
References: <20261210134023.226654407@linuxfoundation.org>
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

From: Changwoo Min <changwoo@igalia.com>

[ Upstream commit 82cd5232be43ff25236c47d7c9126b3f0777359d ]

__scx_disable_and_exit_task() resets the task fields before
ops.exit_task(). ops.exit_task() runs while @p is still on the scheduler,
so scx_bpf_task_set_dsq_vtime() accepts its writes, and they outlive the
reset. When @p moves between a parent scheduler and a sub-scheduler, the
next scheduler's ops.enable() then finds the vtime the previous one left.

Reset after ops.exit_task() instead. ops.disable() and ops.exit_task()
still see the final values, and a cancelled init now gets the reset too.

Fixes: 5771e79e461e ("sched_ext: Reset dsq_vtime and slice when a task leaves SCX")
Reported-by: Andrea Righi <arighi@nvidia.com>
Link: https://lore.kernel.org/r/aw57uMvkiKrLBBBI@gpd4
Signed-off-by: Changwoo Min <changwoo@igalia.com>
Reviewed-by: Andrea Righi <arighi@nvidia.com>
Signed-off-by: Tejun Heo <tj@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 kernel/sched/ext/ext.c | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/kernel/sched/ext/ext.c b/kernel/sched/ext/ext.c
index fbdf03214564d..3ec35233c06d8 100644
--- a/kernel/sched/ext/ext.c
+++ b/kernel/sched/ext/ext.c
@@ -4234,7 +4234,6 @@ void __scx_disable_and_exit_task(struct scx_sched *sch, struct task_struct *p)
 		args.cancelled = true;
 		break;
 	case SCX_TASK_READY:
-		scx_reset_task_fields(task_rq(p), p);
 		break;
 	case SCX_TASK_ENABLED:
 		scx_disable_task(sch, p);
@@ -4246,6 +4245,12 @@ void __scx_disable_and_exit_task(struct scx_sched *sch, struct task_struct *p)
 
 	if (SCX_HAS_OP(sch, exit_task))
 		SCX_CALL_OP_TASK(sch, exit_task, task_rq(p), p, &args);
+
+	/*
+	 * After ops.disable() and ops.exit_task() have seen the final values.
+	 * ops.exit_task() can still write them while @p is on @sch.
+	 */
+	scx_reset_task_fields(task_rq(p), p);
 }
 
 /*
-- 
2.53.0



