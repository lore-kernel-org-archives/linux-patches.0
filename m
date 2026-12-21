Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797869201;
	b=pd0RQlFw8gYF5tG4lEwI4i6B+wPMai1JO3GcVry7knZe479rtFRH5bwHBdQQLJhdCyGU
	 pUydVD6b1YDZlEWIY7zAg3lIr5hr8XB9fpJa+ijvN1Mi3/luIAYhYrcU9PMBTijuhvpIY
	 H4L6OFtfHuFEGcyIhxxbEVeDNjM9rJg5HpR6UEwDrPnW8r7mhQ956hEPc6LUIxSgC4VNw
	 fv8eyUg6xywg4PtH1JYzE+sKL7rUXbu33oU3BqAejpP5RcNokKd8/AcYqKktMNlKcIuFu
	 u1flHwL+0y7DJ+OIaJoJSIum/6WT/BaL5bld5hwB09DpX7f8wtMVEt13XYrszXsXWWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797869201;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=MGdKuu7KA8q7jyaZvKkMH77PB30+4amGEdZJyeMu5uw=;
	b=kKtncocHObEBzTO8bZDn/6ya3nQObJrt1p83oZgZ9ZwDnfWOAZRk+uS9Z7rT0MJ2nAc0
	 0mzEaQ/eXY4fD4H8xwRU3mfwoZUdhuPNLp7UPiip2EgX+7jL5D4jT+estng2cNRFH2q4H
	 YY0UnCCUVeWa3ryIF4oF5BJAJaYe3CWAV9+Fmg5k1DCoCzNwLsc8MEMbWiw+zKLKsVJyt
	 SJSoX6HjXFQXK/8nAmwN358imWF2PkXd+bmVpyCwQHmLoeDO/jT9np3Q6GyY0SV50j7xN
	 fCfDReu3uC0JgTg4tm7+JBdPr3qfH756+0004rtWlVdE3T/q8wFKIyRzk+JnMVXSxeQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=kwhAV7ur;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5BB48606A31A;
	Mon, 21 Dec 2026 16:06:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=kwhAV7ur
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7FB851F000D9;
	Mon, 21 Dec 2026 16:06:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797869201;
	bh=MGdKuu7KA8q7jyaZvKkMH77PB30+4amGEdZJyeMu5uw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=kwhAV7urJI8qXY36CowC1ocFqqFwjaLs0sGPQ7Ons839BM/7K0ad12EiwLTJUew2R
	 YPp5IFlvrAtDjKGMZymBPUPQ0Q9lJdAlp3e2w+Fobioby5onRrXLo2i0/S1780m2RU
	 l44tCJ2T3zj+qZASRGKUFrm5RhQGhBdRi7c79zxE=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Chris Mason <mason@kernel.org>,
	"Christian Brauner (Amutable)" <brauner@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 301/359] fork: make init_task the parent of idle tasks
Date: Mon, 21 Dec 2026 16:53:21 +0100
Message-ID: <20261221155113.033761291@linuxfoundation.org>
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
Content-Transfer-Encoding: 8bit

7.3-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Chris Mason <mason@kernel.org>

[ Upstream commit 7bd214a5b33382b0611077f65f6f812ae2c82cb2 ]

The parent of an idle task can be a stale pointer.

PID 1's first thread forks the idle tasks and becomes their real_parent.
If another thread of PID 1 calls exec, the first one exits and is freed.
The idle tasks don't get a new parent then, because they aren't on its
list of children. So an RCU stall warning or a BPF program can read a
freed task_struct.

The stale pointer is older than git, but nothing read it before stall
warnings began to print the tasks of other CPUs.

The fix used here is to make init_task the real_parent of idle tasks.

Fixes: b637a328bd4f ("rcu: Print remote CPU's stacks in stall warnings")
Signed-off-by: Chris Mason <mason@kernel.org>
Link: https://patch.msgid.link/20261208195337.14861-3-mason@kernel.org
Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 kernel/fork.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/kernel/fork.c b/kernel/fork.c
index 74131c171d656..d19fa2aa0d31c 100644
--- a/kernel/fork.c
+++ b/kernel/fork.c
@@ -2712,6 +2712,8 @@ struct task_struct * __init fork_idle(int cpu)
 	task = copy_process(&init_struct_pid, 0, cpu_to_node(cpu), &args);
 	if (!IS_ERR(task)) {
 		init_idle_pids(task);
+		/* Idle tasks never get a new parent, so use one that stays. */
+		RCU_INIT_POINTER(task->real_parent, &init_task);
 		init_idle(task, cpu);
 	}
 
-- 
2.53.0



