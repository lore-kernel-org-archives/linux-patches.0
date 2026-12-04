Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796382008;
	b=hV5pOB66Q2uCHO7r3HL327oQkn4o2J4j4p6URKtBdRpln+IwadqrJ0YA8okwfXQ+hNM2
	 NQBYgnimDB7gsNyLPXjU+7voCiTR0CFBIpdKFRAnkOM65PFBzHrfG1TPU+Q5yXyKqBEwf
	 rfzdhX0lZ+QzcyujaEAJUoQYBOpxwuY473yRWGfrDmcnErxXCHltLiWJqbGn1iOJ1UyiB
	 R9f0nvgNEHnYpLEXQ/OmtE55Kx5jt/QMGWGcma+ZrXTAiwtw1ThLtgXKaSMwnga78MtF0
	 cFOmcVa9DVFk9doK/ULbteqEC9yxvvROO3es9p2yIyVWSj/+oVChq3yaX/bsoQguwZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796382008;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ZZi4b+sAeMWWQQ1xergrw1X+/oggIuRA1u04GeAWD3Q=;
	b=XGvH7p2e2MDsdKlKXS4+IOwmMTSUOazNT4PtQdEC2MJxP3xLIkBUPWla9Bp6VB5S6l+e
	 /7RG5BWVW3gJRD+tSLKMKUpumOlqI8+y7vcXJkYUSSY2U0XXTKdLX5/To9/6P5pweL0Q3
	 1j+DPsbQDA++f+df+Qh8LYkMPGyW9Vmg6js+6Vx2Al6riisvWQHoAVNkieIExik+l7h7W
	 pL13TruS6Rqs4rWglrlwmgfs13Im1fjSfZf+fL0CrScLZlZ9E/x0RmWTPV9gHhl3c/RKz
	 g5EY5VNAqWvNDKmB0ABrdFHumZmdxPGQgUeGg5oXmNSn+e7UThVU7VFUA0DWC4Dsh4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ZVTab0RP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95F52606A689;
	Fri,  4 Dec 2026 11:00:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ZVTab0RP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BAAB81F00933;
	Fri,  4 Dec 2026 11:00:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796382008;
	bh=ZZi4b+sAeMWWQQ1xergrw1X+/oggIuRA1u04GeAWD3Q=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ZVTab0RPqpWdqGTi5txC+jeH2XXgEYhWg3/7C5ieYHTK1GHChMmGS4ZZROetib+bC
	 QLFFHQHucSvik79SeX9q9mOvxmXBwGtQpg2iKtjjHlF0eqwazqg0PPUfzZMVpgiFUk
	 Ks998YY+J8OHku9WNm+i4ODFCaX3VKUGs0CpNa7U=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Jiayuan Chen <jiayuan.chen@linux.dev>,
	Karl Mehltretter <kmehltretter@gmail.com>,
	Shakeel Butt <shakeel.butt@linux.dev>,
	Tejun Heo <tj@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 267/703] cgroup/rstat: disable preemption in css_rstat_updated()
Date: Fri,  4 Dec 2026 19:02:46 +0900
Message-ID: <20261204100634.887797891@linuxfoundation.org>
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

From: Karl Mehltretter <kmehltretter@gmail.com>

[ Upstream commit c99f50e4acf86bfbbe313d79f281d83be1763260 ]

BPF programs can call css_rstat_updated() with preemption enabled.
The kfunc calls __css_rstat_updated(), which requires preemption to
be disabled while it queues an rstat update. A cgroup iterator can
hit the lockdep assertion on both RT and non-RT kernels. The
cgroup_hierarchical_stats selftest can also hit it on PREEMPT_RT:
spin_lock_irqsave() on trace_cgroup_path_lock leaves preemption and
interrupts enabled there.

Disable preemption in the BPF wrapper after validating the CPU and
before calling __css_rstat_updated().

Fixes: 36df6e3dbd7e ("cgroup: make css_rstat_updated nmi safe")
Reported-by: Jiayuan Chen <jiayuan.chen@linux.dev>
Closes: https://lore.kernel.org/r/20251119111402.153727-1-jiayuan.chen@linux.dev/
Signed-off-by: Karl Mehltretter <kmehltretter@gmail.com>
Acked-by: Shakeel Butt <shakeel.butt@linux.dev>
Signed-off-by: Tejun Heo <tj@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 kernel/cgroup/rstat.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/kernel/cgroup/rstat.c b/kernel/cgroup/rstat.c
index de816a43db9f0..d72fe721cea05 100644
--- a/kernel/cgroup/rstat.c
+++ b/kernel/cgroup/rstat.c
@@ -131,6 +131,7 @@ __bpf_kfunc void css_rstat_updated(struct cgroup_subsys_state *css, int cpu)
 	if (unlikely(cpu < 0 || cpu >= nr_cpu_ids || !cpu_possible(cpu)))
 		return;
 
+	guard(preempt)();
 	__css_rstat_updated(css, cpu);
 }
 
-- 
2.53.0



