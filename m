Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797436723;
	b=G7+/g+5l9vSCDJyECLJukRQZj4FgIpyOPBtpjpHVT+co8WWrX+FGj66Qq7pc6QWdDmm6
	 1zt99j+7O8vSqcOaQ+Sz4G/OmUKtS/iQW3lMxqytCwNvOkZDcsV+AgIkL8bKyi6mokeOC
	 SmyEan9/+emFDK0tyGPVqMSCpHIdrjWJnFNkAh3Gi+Ap1BbeXXHAnvsWs1jrZNdyzhV8L
	 fMDsHXNctDQ18978inE3Ea0kTV+TWZ6JEiw1qikfOlsfMOQGi4ul+sBREsTjM1X7kDM9s
	 yJcOcx/c3soH8uSB9o9xc4ombTCIeDgqRWVc+tJVBotweY2KPZISnBZ1nWSova6ygEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436723;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=cvCHwbPHj5a/n6/Imd7zr+CDkfKvcWe9WOXgnuex1MI=;
	b=mgegVeLLbI+uOWhQEw8YyWsuNmomU2QW/drhVJ/ThZXahmlKJULCixlo/DeeJhyv5/Ls
	 O8A1zYp9NSe7JqD2oPLePbyAIpSTYbOtGkttwGQohFJrIFBTesQIjAJtejQG7qB2zxzTI
	 FuviXm9yoESR0WySTJPWP3bKp3FnUY7zo9SLl1FHvkUhJOG6Feeyu++GHn6aJb072OlIq
	 TNtY4ifbStDiyCS3mzBmryvpl3Btq5Du0jDwqvmUKU53/oEG8alk+UygPhbQK03GFbL33
	 xqzFmuAdlIoz6CH4ZZay+l9Noy9wyAL/nsVXbrfaTMUDBffM9KesH9FZNF/S0M0pDbQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=bMniSJFE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8928A606A31D;
	Wed, 16 Dec 2026 15:58:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=bMniSJFE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A17851F00936;
	Wed, 16 Dec 2026 15:58:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797436723;
	bh=cvCHwbPHj5a/n6/Imd7zr+CDkfKvcWe9WOXgnuex1MI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=bMniSJFEJ9oWPJmeabQvLYJZ6v2OTnZscvKE4Dhb4EQA9JGlXqs3l9MRakA9LoXTE
	 eska2HQe+dx7RQDPDnyyn5Pjv7nq5/z86hHwaG3fyjuVTGuVqO/AeOexqrXTqYDiuK
	 Jymkk77oPW4S/8NInL6LTtqUFN1dzpECJYB69JJI=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Eric Dumazet <edumazet@google.com>,
	Simon Horman <horms@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 036/986] ipv6: annotate data-races around sysctl.ip6_rt_gc_interval
Date: Wed, 16 Dec 2026 15:38:15 +0100
Message-ID: <20261216145330.400284875@linuxfoundation.org>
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

From: Eric Dumazet <edumazet@google.com>

[ Upstream commit 12eddc68574441b7fe319cf7726f1218f80e4e2b ]

Add READ_ONCE() on lockless reads of net->ipv6.sysctl.ip6_rt_gc_interval

Signed-off-by: Eric Dumazet <edumazet@google.com>
Reviewed-by: Simon Horman <horms@kernel.org>
Link: https://patch.msgid.link/20260115094141.3124990-7-edumazet@google.com
Signed-off-by: Jakub Kicinski <kuba@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/ipv6/ip6_fib.c | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/net/ipv6/ip6_fib.c b/net/ipv6/ip6_fib.c
index 094de7212b42f..90e48c846b595 100644
--- a/net/ipv6/ip6_fib.c
+++ b/net/ipv6/ip6_fib.c
@@ -1409,14 +1409,14 @@ static void fib6_start_gc(struct net *net, struct fib6_info *rt)
 	if (!timer_pending(&net->ipv6.ip6_fib_timer) &&
 	    (rt->fib6_flags & RTF_EXPIRES))
 		mod_timer(&net->ipv6.ip6_fib_timer,
-			  jiffies + net->ipv6.sysctl.ip6_rt_gc_interval);
+			  jiffies + READ_ONCE(net->ipv6.sysctl.ip6_rt_gc_interval));
 }
 
 void fib6_force_start_gc(struct net *net)
 {
 	if (!timer_pending(&net->ipv6.ip6_fib_timer))
 		mod_timer(&net->ipv6.ip6_fib_timer,
-			  jiffies + net->ipv6.sysctl.ip6_rt_gc_interval);
+			  jiffies + READ_ONCE(net->ipv6.sysctl.ip6_rt_gc_interval));
 }
 
 static void __fib6_update_sernum_upto_root(struct fib6_info *rt,
@@ -2447,6 +2447,7 @@ static void fib6_gc_all(struct net *net, struct fib6_gc_args *gc_args)
 void fib6_run_gc(unsigned long expires, struct net *net, bool force)
 {
 	struct fib6_gc_args gc_args;
+	int ip6_rt_gc_interval;
 	unsigned long now;
 
 	if (force) {
@@ -2455,8 +2456,8 @@ void fib6_run_gc(unsigned long expires, struct net *net, bool force)
 		mod_timer(&net->ipv6.ip6_fib_timer, jiffies + HZ);
 		return;
 	}
-	gc_args.timeout = expires ? (int)expires :
-			  net->ipv6.sysctl.ip6_rt_gc_interval;
+	ip6_rt_gc_interval = READ_ONCE(net->ipv6.sysctl.ip6_rt_gc_interval);
+	gc_args.timeout = expires ? (int)expires : ip6_rt_gc_interval;
 	gc_args.more = 0;
 
 	fib6_gc_all(net, &gc_args);
@@ -2465,8 +2466,7 @@ void fib6_run_gc(unsigned long expires, struct net *net, bool force)
 
 	if (gc_args.more)
 		mod_timer(&net->ipv6.ip6_fib_timer,
-			  round_jiffies(now
-					+ net->ipv6.sysctl.ip6_rt_gc_interval));
+			  round_jiffies(now + ip6_rt_gc_interval));
 	else
 		timer_delete(&net->ipv6.ip6_fib_timer);
 	spin_unlock_bh(&net->ipv6.fib6_gc_lock);
-- 
2.53.0



