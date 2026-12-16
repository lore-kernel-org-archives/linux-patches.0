Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797433184;
	b=KENctoCTxgZEkqsq3DzuO9nRg49aCAZvpbErDszIaYFQ0VHnfITpXIpQwwfA0I9/SouE
	 cznnfO3YS9FiP15E0q3u5HmILzvPEFPsqwDjRKIYBcXpG3B8Nni/0IHIObbi2pKl+wGHu
	 LG63zUmUZr2TA3xKtuHFYSKKJMiGGZZsYrovagtpZKxszq6QbstAYMR26T8djuwSB3a7l
	 zR7K9uexZk0bciwd6ibdrMgUyfpCvk+onQPgt2crt335nLtWFZDDoIAaHLyfNLzdHbwjG
	 9Y3V3TPuwuLsppi94GbDqDoIglsTgpBpU6WEykoz+6yoYcK58/pcIhombWRCv3JG6Yg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797433184;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=rTLWTRkhlwPcrtF3yK+X4V9PhVRflxiGIPTmm31Fxtk=;
	b=qufJo2hUvz5xYfakqYsOMNBB0887hg3fsUHKuDjLF4vSaUtqNQ1oBuRRpBSpbY8/QRPy
	 Dd3gO8LDgwgKaen+PN/OrjL8hTktAazLSvT+JKqUU1dFrENtyomhYQJHWh7Ur47b3qxRQ
	 A1FDRhphjq6i/Cf6ahCMD06OmfvdEvZzHoQRWqa/SVXGBmxuQuB+UmHQXMG7+UbQnx9oA
	 H9xT0xMAPGz4Xgp9zDrkuqMtOG+MQxe4ELRgRtvukJ2so+9HAZA/BTyNpPNgrMEww9yyu
	 yJisZFBM+O51Pvuq7E4hRpiKym4oGNkqB8b0eEEhPy7yY/OXUkVl4P5tmMUQYYIIPtw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ecJB8yxf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED19B606A31D;
	Wed, 16 Dec 2026 14:59:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ecJB8yxf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 352261F00936;
	Wed, 16 Dec 2026 14:59:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797433183;
	bh=rTLWTRkhlwPcrtF3yK+X4V9PhVRflxiGIPTmm31Fxtk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ecJB8yxf8EMDbYPZGo4tx7CIqQU9Pk9bWHOfOUlPzhEYlEbGwTYzHO4zRdKznCjjE
	 Et6LTHwKr2WiR+7ux8COB69i8DuK4hTSoOFI2Lt7spxILvm86t0WYQqsmZ7ydsCBld
	 jnyK84qwvjDYcNQm3Rf1Y2PiuyPuWx82iPDVU+Cs=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Avi Weiss <thnkslprpt@gmail.com>,
	Andrii Nakryiko <andrii@kernel.org>,
	Oleg Nesterov <oleg@redhat.com>,
	"Masami Hiramatsu (Google)" <mhiramat@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 0077/1124] uprobes: avoid postponing return-probe SRCU lease expiration
Date: Wed, 16 Dec 2026 15:36:58 +0100
Message-ID: <20261216145344.572808797@linuxfoundation.org>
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

From: Avi Weiss <thnkslprpt@gmail.com>

[ Upstream commit be4c8222d931dc63b69d242b843b44b46fa0b193 ]

prepare_uretprobe() reprograms the per-task return-instance timer on every
successfully installed return probe. If a traced outer function remains
active while nested traced calls arrive more frequently than the timeout,
the shared timer keeps moving forward and the outer instance can hold its
SRCU read-side lease indefinitely. This delays unrelated synchronous uprobe
unregister operations that wait for the same SRCU grace period.

Keep the first pending expiry by arming the per-task timer only when it is
not pending. prepare_uretprobe() is the only rearming producer for the
current task's timer. Order return-instance publication before the pending
check, and order the timer core's detach before the callback reads the
return-instance list. These full barriers prevent both sides from missing
an instance at the expiry boundary.

Link: https://lore.kernel.org/all/20261124091252.567037-1-thnkslprpt@gmail.com/

Fixes: dd1a7567784e ("uprobes: SRCU-protect uretprobe lifetime (with timeout)")
Signed-off-by: Avi Weiss <thnkslprpt@gmail.com>
Acked-by: Andrii Nakryiko <andrii@kernel.org>
Reviewed-by: Oleg Nesterov <oleg@redhat.com>
Signed-off-by: Masami Hiramatsu (Google) <mhiramat@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 kernel/events/uprobes.c | 18 +++++++++++++++++-
 1 file changed, 17 insertions(+), 1 deletion(-)

diff --git a/kernel/events/uprobes.c b/kernel/events/uprobes.c
index a5efeea37a1d5..fc2cc0f99bbed 100644
--- a/kernel/events/uprobes.c
+++ b/kernel/events/uprobes.c
@@ -2052,6 +2052,13 @@ static void ri_timer(struct timer_list *timer)
 	 */
 	raw_write_seqcount_begin(&utask->ri_seqcount);
 
+	/*
+	 * expire_timers() calls detach_timer() before invoking us.
+	 * Order its pending-state store before loading return_instances.
+	 * A publisher that saw the timer pending must be visible here.
+	 */
+	smp_mb();
+
 	for_each_ret_instance_rcu(ri, utask->return_instances)
 		hprobe_expire(&ri->hprobe, false);
 
@@ -2304,7 +2311,16 @@ static void prepare_uretprobe(struct uprobe *uprobe, struct pt_regs *regs,
 	ri->next = utask->return_instances;
 	rcu_assign_pointer(utask->return_instances, ri);
 
-	mod_timer(&utask->ri_timer, jiffies + RI_TIMER_PERIOD);
+	/*
+	 * Order the return-instance store before timer_pending() loads
+	 * the pending state. Either the callback sees this instance or
+	 * we rearm the timer.
+	 */
+	smp_mb();
+	if (!timer_pending(&utask->ri_timer)) {
+		utask->ri_timer.expires = jiffies + RI_TIMER_PERIOD;
+		add_timer(&utask->ri_timer);
+	}
 
 	return;
 free:
-- 
2.53.0



