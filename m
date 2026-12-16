Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797441269;
	b=SZlq1UpD/b3mJ+9YPQ9QRpRpc4ejUa+o5mgRci53hxNr908v/hN+WZfq7pIAuNPJb61K
	 DaythOSTGOEMpI53i4U/dttrfEpEbAbY1KcXb2Uf1in77qub9FybTZX3Ax8o9aSeHFlQX
	 w2/gAFqlVFVnyo6X2astKep+Ah6/Khd/8b7PGcPSR8f56k+U9oIP5YN5eZRpWmb2lhuae
	 i78LVhpa+krMFGOSvXCRLQV73ieTFa0yyLtkI/jlUzcxzW/C1ciaumcHuXMgIvdzjqq2X
	 xVLXoOsV4YyW/ndDiU0yAw0EkVEtEaqjqeqYhkdUgq82f0A3x3Nb9dd1bP/BWFXG4Ug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797441269;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=nhdGgASTQCfVvEasrQwDx2VT7eWktg4oyVZ21P0KP+Q=;
	b=PtPRM9xvfta7csikEwK75oBu8QQiEhXURa3ErkWI6Z6mGY+RlrGm5QnPXLfU830VfKOS
	 Sv0AUzXysPNxWn21W+yZ03Eyz+h8OAuGmPdhhX5PqBCq9x2qAg6avqtKCF04DqqniVpuR
	 RHAWmbO7CGhydwSf3edH+gs0B2louSOAq+LD+1uJA2f5bPUjucQwGMBCBcGNAmaKpHRp1
	 zPKAZBKVi6g011K7Fd3bDdIiQwRL0DYcZ0CyPoFSsN3DcDC4XJ7/dK1bxudfF0/shRWgR
	 v/aw10ZofrRAkLDnK3ZBTZpGph2vQVkASJ/KJinmeaAr7K6tNnTXejGVr+hlbGTuE4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=oPk04m7T;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3528606A320;
	Wed, 16 Dec 2026 17:14:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=oPk04m7T
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 53BE11F00936;
	Wed, 16 Dec 2026 17:14:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797441268;
	bh=nhdGgASTQCfVvEasrQwDx2VT7eWktg4oyVZ21P0KP+Q=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=oPk04m7TdL/FqVSEdvjdwE2bTd6CvlaUOP0BYyK9aF9/0z1VNQfQT/1vr4IMSW67i
	 nBJqqYY6sLssE6i5s4+Dl4tksawCLzbOzNxVWh9sy1R0obUr0lg8GsW+KvrU8wc2Ij
	 HNXfVrEA/aps12khmiucUg2FJ1nILphBqKDIQ4xc=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Roman Kagan <rkagan@amazon.de>,
	Ibrahim Elshahed <lshahed@amazon.de>,
	"Peter Zijlstra (Intel)" <peterz@infradead.org>,
	Ingo Molnar <mingo@kernel.org>
Subject: [PATCH 6.12 364/747] sched/core: Clear a stale rq->core_pick after dequeue
Date: Wed, 16 Dec 2026 15:47:14 +0100
Message-ID: <20261216145315.833524739@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145305.510565757@linuxfoundation.org>
References: <20261216145305.510565757@linuxfoundation.org>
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

6.12-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Ibrahim Elshahed <lshahed@amazon.de>

commit b704f052aa943903be7140fa8bd805b1de9d5afb upstream.

A core-wide selection leaves the task chosen for each sibling in that
sibling's rq->core_pick until pick_next_task() on the sibling consumes
it. If the task is dequeued before the sibling consumes it, for example
migrated away, the pointer stays until the sibling's next
pick_next_task() overwrites it. Until then
__sched_core_account_forceidle() keeps charging forced idle time to a
task that no longer runs there and, with schedstats enabled, to its
cgroup, even after the task has exited.

Clear rq->core_pick and rq->core_dl_server in sched_core_dequeue() once
the pending pick is dequeued, and don't wait for pick_next_task() to
overwrite them.

Fixes: 4feee7d12603 ("sched/core: Forced idle accounting")
Co-developed-by: Roman Kagan <rkagan@amazon.de>
Signed-off-by: Roman Kagan <rkagan@amazon.de>
Signed-off-by: Ibrahim Elshahed <lshahed@amazon.de>
Signed-off-by: Peter Zijlstra (Intel) <peterz@infradead.org>
Signed-off-by: Ingo Molnar <mingo@kernel.org>
Cc: stable@vger.kernel.org
Link: https://patch.msgid.link/20261120105822.7770-2-lshahed@amazon.de
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 kernel/sched/core.c |    9 +++++++++
 1 file changed, 9 insertions(+)

--- a/kernel/sched/core.c
+++ b/kernel/sched/core.c
@@ -296,6 +296,15 @@ void sched_core_dequeue(struct rq *rq, s
 	}
 
 	/*
+	 * @p left this rq, so it can no longer be the pick a sibling made.
+	 * This also avoids forced idle accounting charging it once it is gone.
+	 */
+	if (rq->core_pick == p) {
+		rq->core_pick = NULL;
+		rq->core_dl_server = NULL;
+	}
+
+	/*
 	 * Migrating the last task off the cpu, with the cpu in forced idle
 	 * state. Reschedule to create an accounting edge for forced idle,
 	 * and re-examine whether the core is still in forced idle state.


