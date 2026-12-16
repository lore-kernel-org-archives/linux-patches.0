Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797443063;
	b=YMKXEgMtr5fv/MKZmwxLo87qcckg63HdE5Lm8wX2Cz14OsbKGaBoH7n1+kjTYoWM9ydJ
	 pNUGP89RsRUAZwwd98VqD6wumATorIP6NYjts0G9srQ7lonhrjuYO6aa7oOM9SawgIBbK
	 7HLKjNlEEZl4NyaFzvHPl7wT9/9tYjPNUjbUVqNDobSJ7vdibEL0kq45OfU9M2yk4DBtL
	 9q8keZKvGp+l6AVjFTgpGVJpHASVkOQdTwdXD01oy41yeEDDN5EvyZ9f6YNZXVEECKXEp
	 hZ8Z74O/tLB4JkoL04CSduJmz8J0EJaIvVvnAc2ZWBLLi1HHcIg3DlUTaGkcHcyQfFQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797443063;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=yuakvZwQehZj/10EUnu2bv8s/KqlaS+iPibUqqqWJ4Y=;
	b=ubmYabeMM3Dfo3gI8grgKu7H5v3/a5xA+GnWHo3HLC1hYa2D9shPkx4eLvCVZ8l7hNqJ
	 PdlFFPNUveCdP1gGOQwbhcgCmQm5zXRIqqw1V3unm49QVW89W9mJT79c452JmuRZV+mua
	 E32YzlUnLExmKvHkVJ6VayBz+Da01oPCI3xZokc5VswRg6DTKg1k9qq8oMJNviUuZp1Df
	 C5emodAgYlTEGpbIpLZX7YttHNYitZ3CdDMhQO6Dae8mypn7TErzrhPUGB4cNH1ZZjMJh
	 p5aQmiN/BwrEF/556tvwFYTG+1LsCLUyDgKugE3pVEcHj8CVknnuF4BBuir8kHEYrbQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=pKLS7CjQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03E0E606A31D;
	Wed, 16 Dec 2026 17:44:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=pKLS7CjQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 595A71F00936;
	Wed, 16 Dec 2026 17:44:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797443062;
	bh=yuakvZwQehZj/10EUnu2bv8s/KqlaS+iPibUqqqWJ4Y=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=pKLS7CjQhKE6JWQsibI7BuC3mP45qftWBL2O5XPI6hBk/rHL7cft819zB5lESvvqE
	 eoBtIxqUirwrel7/e0d3qAzoB5zv027Ssm+gUxKAUWCuGGWwki4F4ouI4xA5zAx0Av
	 4u5v87dN7SDecvqeLBX74o9EJmKDqLVkNxSx7/Jg=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Q8 <cipher.gnep@gmail.com>,
	"Peter Zijlstra (Intel)" <peterz@infradead.org>
Subject: [PATCH 6.6 259/631] perf: Fix perf_remove_from_context() event scheduling
Date: Wed, 16 Dec 2026 15:47:15 +0100
Message-ID: <20261216145300.997686320@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145253.832805489@linuxfoundation.org>
References: <20261216145253.832805489@linuxfoundation.org>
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

6.6-stable review patch.  If anyone has any objections, please let me know.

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
@@ -2402,6 +2402,7 @@ __perf_remove_from_context(struct perf_e
 	enum perf_event_state state = PERF_EVENT_STATE_OFF;
 	unsigned long flags = (unsigned long)info;
 
+	perf_pmu_disable(pmu_ctx->pmu);
 	ctx_time_update(cpuctx, ctx);
 
 	/*
@@ -2413,6 +2414,13 @@ __perf_remove_from_context(struct perf_e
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
@@ -2443,6 +2451,7 @@ __perf_remove_from_context(struct perf_e
 			cpuctx->task_ctx = NULL;
 		}
 	}
+	perf_pmu_enable(pmu_ctx->pmu);
 }
 
 /*


