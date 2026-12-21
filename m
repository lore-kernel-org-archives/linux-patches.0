Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797870005;
	b=vjW6IzzOuDjdgYSTTKxHxsZA3KsgsiSYJghAEpCM/zDEVYHNH+DYqnp8EVtbl4d0eQkn
	 kZaE/BHv0PGnslS3P+Q8v0+kw04nZl+UtaRXFC7gD7cdGeSv0/i5CDQp0WCKR1B3H7Ort
	 32+DnQ+Jm5AylY7hQJJO+eE8pwRRFL1IYC+VM0EusrjX42c7cjUtiC/pr8wUnQfmJzeQ7
	 GRXykrKa7sjt8JhVyS1vrkmJVigth7sEIBI0aosDxyQHCf2ExqVJdsIuU2alJx91uz9Gx
	 3Qho6K4XJdIw7wERfEtc5s4vYCsIBYL3nko8WPBKY4NXtA2tzsQHh6wiQUVoc5c8eGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797870005;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Osbw2cBqo8xJEG9ECf2BWaLHiqPSNWzPsY0xSRoORKc=;
	b=gk9rLHgC0LcBLBxA3ZHHeE7UggnUyztg+uUYwG+ZSeZPjJ2gZgw2Bays/PXYL5FeVoS7
	 mpMYKBhkLAyLd93ZaTY64Cq9KIaTWKaFKAXLqnwnaJK76YQvsIZourqldOIjPrDGC62fV
	 XodRqEvoT2eH4YZfCK73KeGE2gRqteNMzQSQwnSD4GIhHktCmoEMDTzpdcC8OwLUpzb6f
	 /KwhkBCaXsyxjcSLojfJuQaqq5ZZxwIKi/DJ9ajV8GEDBMubUGLy5mHa2Ju3E4ChSCDVv
	 3LO4F/86AVWCsPiIuD4q/zFa2v5wRBRjJ/YWU4WwQGgC0TydkdMX5jGPM1vY6KBTzag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Ccx5sFjP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0AE80606A31A;
	Mon, 21 Dec 2026 16:20:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Ccx5sFjP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6C7201F000D9;
	Mon, 21 Dec 2026 16:20:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797870004;
	bh=Osbw2cBqo8xJEG9ECf2BWaLHiqPSNWzPsY0xSRoORKc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Ccx5sFjPNXBHPILX48c95GTh6QaJUaPE1H8JFgblXxCG++oweCYmR/G60k4Wp7Rrv
	 hjWjHzfgnfbRVHFnm05OV9UEGdx37b+SRJfPOePbFdLh+iIccerVcPZNRZC/vvo+Yk
	 CGJTEHXzHfZZNFL3sCMsGeHap0FAc4jh12tQ7R40=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Chris Mason <mason@kernel.org>,
	"Christian Brauner (Amutable)" <brauner@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 261/336] fork: make init_task the parent of idle tasks
Date: Mon, 21 Dec 2026 16:53:22 +0100
Message-ID: <20261221155109.440650827@linuxfoundation.org>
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
Content-Transfer-Encoding: 8bit

6.18-stable review patch.  If anyone has any objections, please let me know.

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
index 4bcefdc94babb..217f6b561af06 100644
--- a/kernel/fork.c
+++ b/kernel/fork.c
@@ -2549,6 +2549,8 @@ struct task_struct * __init fork_idle(int cpu)
 	task = copy_process(&init_struct_pid, 0, cpu_to_node(cpu), &args);
 	if (!IS_ERR(task)) {
 		init_idle_pids(task);
+		/* Idle tasks never get a new parent, so use one that stays. */
+		RCU_INIT_POINTER(task->real_parent, &init_task);
 		init_idle(task, cpu);
 	}
 
-- 
2.53.0



