Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796911140;
	b=Xp0QcQORGi0iW/t8Fk+ngLgHMTfXpjpqIC4Jzn/hMjlkC00mzCJ9KG4s9mLgTRKtc/X0
	 6HBI5om5Sn58+hBsr9mAy+UodvVnyvHVr7b/u24glTsRKR01/xRLR6jcAC7EIeL2ynhig
	 zOeczmbr1Lw5SQ+ep7rAh02a5PMBJ9H665/6YPJ5jXte9EsUYs3pATSqBHOAoIu1SjQf5
	 iw52P8OH4yUq5EZHZpIgvljtyseLQfqAa2S/0GVNR1wXuKSuVofKdF73YQCN2z+vc6lpa
	 wtH836YoNiYO+YEGtiwyhtmFYXppGIbKer/W4PTd99zVhwsobO+gGFMF4T35ZxDj4kQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796911140;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=cbPXNdwiRMdnfZHXrJt9aSls4SwsYteYM5b5QRTh3lY=;
	b=obUr/APjplK/vrDPFRJaBEg0KmHYJps94N7wZxrT6r8Ru0oGRozn9BXkyIjFBKRtlHLr
	 nbmOG/0dJzu2yy4eCPoatMg+GKRKSxiGx6Xsutz/3QTdeJkCUh5RwUAL+zlwNJAgoHGjX
	 2xS1Sd5kd74WZ/HATp2kV4hMrmzl8u11fw0rowsjIM29ByT+lb857LNT2kv+ogqdThUWA
	 Vdfyx7hsS2EF6sMBDBRizErAPWHsW1xF8Z2QxNMFoFqG/Ydz7K8KIU7fT8y3b3/2IEG2T
	 s87UHUCERBMk2xMfGLhCBy9bCU+phGmsGdq28VEgYYC/4lWbPoUv4r2zD4dmciPnhkA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=n4dJIrxw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78610606A31A;
	Thu, 10 Dec 2026 13:59:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=n4dJIrxw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C9B231F00936;
	Thu, 10 Dec 2026 13:58:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796911140;
	bh=cbPXNdwiRMdnfZHXrJt9aSls4SwsYteYM5b5QRTh3lY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=n4dJIrxwz3wGfEzTMjfIrqzNCFYKV7vX7dAErx7ou8zTLA98R8VA8mGop0iY5EbVS
	 pf+FlmHFAYWhf0LDEruiM/XnUM8uyZiLPm/e+Tj9jO58qhK6pkHJxy+nb2DHvxMxLd
	 aS4bc9BzAieRzB3XlLooG4TMsUcd5CZeOuoa+Tis=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Chris Mason <mason@kernel.org>,
	Alexei Starovoitov <ast@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 360/509] bpf: Read the pid ns once in bpf_task_from_vpid()
Date: Thu, 10 Dec 2026 14:38:27 +0100
Message-ID: <20261210134032.888730353@linuxfoundation.org>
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

From: Chris Mason <mason@kernel.org>

[ Upstream commit 22d31f270ef63db85c939a16224282aa199dfd78 ]

bpf_task_from_vpid() dereferences a NULL pid namespace if another CPU
reaps current during the call.

Commit 50dff0061552 ("bpf: Fix NULL pointer dereference in
bpf_task_from_vpid()") made the kfunc return early if current has no pid
namespace. But find_task_by_vpid() reads current's namespace again. A
program can run on a task that is between exit_notify() and its last
context switch, and release_task() does not wait for that switch:

    bpf_task_from_vpid()               wait_task_zombie()
    ====================               ==================
    task_active_pid_ns(current)
      is not NULL
                                       release_task()
                                         __exit_signal()
                                           __unhash_process()
                                             detach_pid()
                                               thread_pid = NULL
    find_task_by_vpid()
      task_active_pid_ns(current)
        is NULL
      find_task_by_pid_ns()
        find_pid_ns()
          idr_find(&ns->idr)

The fix used here is to read current's namespace once, and to use that
value for both the test and the lookup.

Fixes: 675c3596ff32 ("bpf: Add bpf_task_from_vpid() kfunc")
Signed-off-by: Chris Mason <mason@kernel.org>
Signed-off-by: Alexei Starovoitov <ast@kernel.org>
Link: https://patch.msgid.link/20261203201328.28379-1-mason@kernel.org
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 kernel/bpf/helpers.c | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/kernel/bpf/helpers.c b/kernel/bpf/helpers.c
index ed2e8db32728b..7c533e5aae4cd 100644
--- a/kernel/bpf/helpers.c
+++ b/kernel/bpf/helpers.c
@@ -3020,13 +3020,16 @@ __bpf_kfunc struct task_struct *bpf_task_from_pid(s32 pid)
  */
 __bpf_kfunc struct task_struct *bpf_task_from_vpid(s32 vpid)
 {
+	struct pid_namespace *ns;
 	struct task_struct *p;
 
 	guard(rcu)();
-	if (!task_active_pid_ns(current))
+	/* A zombie current can be reaped at any time, so read its ns once. */
+	ns = task_active_pid_ns(current);
+	if (!ns)
 		return NULL;
 
-	p = find_task_by_vpid(vpid);
+	p = find_task_by_pid_ns(vpid, ns);
 	if (p)
 		p = bpf_task_acquire(p);
 
-- 
2.53.0



