Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797438444;
	b=ddTqTCm76g6HAfTBp9xIXHJtssoKBn0N8bkvoqThVZQA2mW9e4KirK4bKgNMtu7OERpb
	 eNznNnvscBX3Q6IqPbcUewpbCSSEzZ/Y1SC5thHF19Z4guAZAEUNg5dHQQly3KfyFrAQ8
	 4DiOTCps97p23r+ATGuWCbqP5wTbUvX0Jo4NP/F8iSQVhc3ymw4nF+JhtXGH1JK2TSird
	 0/bE1fC9zizDbjLuV7RRPohUKVPzYj6UMJavycZKG4VNmTSmoYeZdUu+3yPqn04viXXbJ
	 68s3CRvMZETdsaB2Mrp1dOQVbruAmU0Eh4hIOGfX6uPagk5O8NZcLqWHCgcyTTzOHOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797438444;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ECWLuoV7BUXucuwOJJM0pOOjOa9c/JokoZGcbTFxS9A=;
	b=G1qwszrREuzkf5zZN9M5JGZjZSYbM54RXTCVM8wcT+ijvb8vTfqoWrGvy6p0r6O4Cr3y
	 scy/+T6MfRvbhd/tygBEO/JudI/o6Gscqvn5Vg3W9LxwzPERrpKtnLmoiYnEpXAclqecC
	 qt+xbhAHxnIpd+9NIay+1AF/aUVrAJVIDh4gsgt9+0WvLI123WwEIV9lwjm/EFt4kTkTK
	 fPnxX4nF1IyqakwzTw0UJTiIcy0PVH5fH6LsdgkYJl/d4u/FZbcZ9KyKOs8i+Ks0x1jnE
	 oRpAOc8YLzwaOQjn3fyw+VDDl2bmbnQfBOgxrEHSVDuJIGLRcBoH6rKjQR3W8r+FFDw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=TMAeR8Eu;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8954F606A31D;
	Wed, 16 Dec 2026 16:27:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=TMAeR8Eu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D85631F00936;
	Wed, 16 Dec 2026 16:27:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797438444;
	bh=ECWLuoV7BUXucuwOJJM0pOOjOa9c/JokoZGcbTFxS9A=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=TMAeR8EuuGZLq6vbuyiMWLBaFhk7gGpIYJ3o7IpnTsMyW9Q0R/OpFPydSjpbg6vrp
	 xBy+4uZzIT9zVYb9EmmF9t8DWlJG0OaaOMNSxDerq28E4AzjjwetjfvnRPgkOScPJE
	 BN7+5ODwcMXQnx29kVkpWZySlcu4JTr4PpML+12c=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Q8 <cipher.gnep@gmail.com>,
	"Peter Zijlstra (Intel)" <peterz@infradead.org>
Subject: [PATCH 6.18 344/986] perf: Fix perf_remove_from_context() event scheduling
Date: Wed, 16 Dec 2026 15:43:23 +0100
Message-ID: <20261216145337.532355122@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145329.350441726@linuxfoundation.org>
References: <20261216145329.350441726@linuxfoundation.org>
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

From: Peter Zijlstra <peterz@infradead.org>

commit d095321349222961813333277881b3c74f10b17b upstream.

Q8 noted that it is possible to get into an inconsistent state when
using perf_remove_from_context() on a group leader event.

Specifically, when the leader gets scheduled out, we should (when not
destroying the grouping) schedule out the complete group, similar to
__perf_event_disable().

Reported-by: Q8 <cipher.gnep@gmail.com>
Tested-by: Q8 <cipher.gnep@gmail.com>
Signed-off-by: Peter Zijlstra (Intel) <peterz@infradead.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 kernel/events/core.c |    9 +++++++++
 1 file changed, 9 insertions(+)

--- a/kernel/events/core.c
+++ b/kernel/events/core.c
@@ -2617,6 +2617,7 @@ __perf_remove_from_context(struct perf_e
 	enum perf_event_state state = PERF_EVENT_STATE_OFF;
 	unsigned long flags = (unsigned long)info;
 
+	perf_pmu_disable(pmu_ctx->pmu);
 	ctx_time_update(cpuctx, ctx);
 
 	/*
@@ -2630,6 +2631,13 @@ __perf_remove_from_context(struct perf_e
 	if (flags & DETACH_DEAD)
 		state = PERF_EVENT_STATE_DEAD;
 
+	/*
+	 * When disabling a group leader, the whole group becomes ineligible
+	 * to run, so schedule out the full group.
+	 */
+	if (!(flags & DETACH_GROUP) && event == event->group_leader)
+		group_sched_out(event, ctx);
+
 	__event_disable(event, ctx, state);
 
 	if (flags & DETACH_GROUP)
@@ -2659,6 +2667,7 @@ __perf_remove_from_context(struct perf_e
 			cpuctx->task_ctx = NULL;
 		}
 	}
+	perf_pmu_enable(pmu_ctx->pmu);
 }
 
 /*


