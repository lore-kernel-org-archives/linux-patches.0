Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797869370;
	b=MLwru46/lvgtQiViN2P0pWBaS9esq79cdl/4W7vSHBEl8ZMkLb04B8Hxo5Jo7q129+yS
	 UK5mKvCG15OttYHljetBF0ERYwGOzJK7+5jLf5g+0NdbIiVJT9TgDHiL6MCX5Ew/Y3IFQ
	 y8YEw+rbGTheWG8tEVvQhTh71xbpKiuIW+M/lB4wnjcBipi/iaWKCSqZVf4fciYFMf7V5
	 rDks8V0bscXnHjjQCLtqAm3lf3dWJ019sb3Fw1xcCUushBnybVlthyQ9gHGfHNtOkc1Wk
	 phRmgLn984h1QFoz6nbaUWPeh/9FwOSUGLxiaVfnlsR0Gsh6KJWzI3esBqcybm69f/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797869370;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=KOKzkoXUk38hP4Rso5RaUI+xCGUN2AZknQ/+ef7tAaI=;
	b=NmnKvfFVWgxC//HcK07uIQ0BBnYUEMIohcXfgb9efSqyp+iWYynLMsieUW2oOr6jzu9C
	 zwEGVaQxo9B1fdYO1/wqBwId5Q3PJxveOgABndzdK9qQoLkKYtfHaz622VwR/5LmtT73N
	 JaI8SE2hYQJHre5rlmqepWVqaUF8COKsYwaiqcRM4STXZnwfuU+tpzK8jwEg7bV8hwpo9
	 EQ5GdLTkBGgEaikKZ54C/gKH0TSjxMqzKULsYYoxXpWQk1Beunv2n6gRGoCrgghc7dpGw
	 FH+owWpGKxls6ongafe/kO+uDZRFmPLDGQh8bXgQg0CJpoHVaCtcyDyt595dT91h3XQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=v+uxoY4t;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 476D1606A33C;
	Mon, 21 Dec 2026 16:09:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=v+uxoY4t
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AB9CA1F000DB;
	Mon, 21 Dec 2026 16:09:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797869370;
	bh=KOKzkoXUk38hP4Rso5RaUI+xCGUN2AZknQ/+ef7tAaI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=v+uxoY4t9TqqGIcMF6GPR+j26O8t757vgftItf6uX4dD3lZa2u15BnMji45QEUdFk
	 nohAny7T1JrS1aApvyDPSFBm4Qv2rTl0LPd7A20TiLgWR8UX/V0db0iB8kIvP6MYWC
	 s+I0qtUX2fe1v6cYGI3Z+4+ltwtXaCmdG8UrYBeQ=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Eric Huang <jinhuieric.huang@amd.com>,
	Kent Russell <kent.russell@amd.com>,
	Alex Deucher <alexander.deucher@amd.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 010/336] drm/amdkfd: fix kernel crash on releasing NULL sysfs entry
Date: Mon, 21 Dec 2026 16:49:11 +0100
Message-ID: <20261221155103.557316780@linuxfoundation.org>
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

From: Eric Huang <jinhuieric.huang@amd.com>

[ Upstream commit 4ea64d482fc2cc85009fce5abdf4780ece00c31c ]

there is an abnormal case that When a process re-opens kfd
with different mm_struct(execve() called by user), the
allocated p->kobj will be freed, but missed setting it to NULL,
that will cause sysfs/kernel crash with NULL pointers in p->kobj
on kfd_process_remove_sysfs() when releasing process, and the
similar error on kfd_procfs_del_queue() as well.

Signed-off-by: Eric Huang <jinhuieric.huang@amd.com>
Reviewed-by: Kent Russell <kent.russell@amd.com>
Signed-off-by: Alex Deucher <alexander.deucher@amd.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/gpu/drm/amd/amdkfd/kfd_process.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/amd/amdkfd/kfd_process.c b/drivers/gpu/drm/amd/amdkfd/kfd_process.c
index bf65fd9f7088b..3eb8ec7cffc78 100644
--- a/drivers/gpu/drm/amd/amdkfd/kfd_process.c
+++ b/drivers/gpu/drm/amd/amdkfd/kfd_process.c
@@ -680,7 +680,7 @@ static void kfd_procfs_add_sysfs_files(struct kfd_process *p)
 
 void kfd_procfs_del_queue(struct queue *q)
 {
-	if (!q)
+	if (!q || !q->process->kobj)
 		return;
 
 	kobject_del(&q->kobj);
@@ -845,6 +845,7 @@ int kfd_create_process_sysfs(struct kfd_process *process)
 	if (ret) {
 		pr_warn("Creating procfs pid directory failed");
 		kobject_put(process->kobj);
+		process->kobj = NULL;
 		return ret;
 	}
 
-- 
2.53.0



