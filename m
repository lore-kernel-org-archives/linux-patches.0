Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796912513;
	b=g4c4g09m3woGzBhX2X7hc3uPpIXuq6PeazbI/7iWhZ+qzTl9bBg1zR0FSRQtRxAflRGA
	 7fDzVSUuGmuhx5KmurBu6kLncT2+xB2b6uG61sO2Vv/Jwgmr78P77MfkNMm42ahNtxm+v
	 M6yLprtrOMi2tfeNbouSOW3UxbwyKBDbF5bZ2Q2JJs0SyuJp4wyV8bEOfkXPk0fx7Def1
	 Dd6kIXBIUpN888gx+mVq+c9R845+vK9VFw/TMt+3tvLFjEHOOia4qkdEMNr7KF11u1I46
	 SPNIA4cH1M5vyJ86SC9rXRiAlr9IaY9yEciV8ccu6yiawzReC3dDrDkEOBlKzBG7elw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796912513;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=a9/fJJO+SQhOcIF5UF6LtEYFtTc7YwDBZ1aF9PvW4+M=;
	b=VvHypLBr798Rx7zep0Y4P9JERMkG2UMh381cbx3Fcfe6tgZPYd1noJra/vHrKyVWYGo5
	 gLj4knvohB76uB7EXCykO99RYcr1goa719jCo0MPML9GoJML/Y4pY0MooCX5IQPPRP4xk
	 t2OHjn2gWQhA9hx8awdU1N50E7uIVwGq6BLscdfje8skNuu5R61hWSOdhxMBIJ3iPtzO5
	 JI/iwOsjk43C/ie68Kkfg8ltrcZb/Ui3f4t0774KIYs4VRxTcBdBYRLU3HWppwr0aXUZX
	 KnrLWfSys05o8rv8uLO1AGLGLd6W0npKZo/bzu/MXfCkefMRJ14Pzb6DkmY08FLVJsg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=EY4euCA4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 939A4606A68A;
	Thu, 10 Dec 2026 14:21:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=EY4euCA4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C441A1F00936;
	Thu, 10 Dec 2026 14:21:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796912513;
	bh=a9/fJJO+SQhOcIF5UF6LtEYFtTc7YwDBZ1aF9PvW4+M=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=EY4euCA4zoFxwjWXzDZdNXpV2hc9cdZEsb8rwVzwcAop/v3dvx8BvohdRLzc0SGUk
	 pX68oUd1YXOkBpCuJ9phLtCr5cOom8KW1gumQXGlolKZLYCnP5sjJSZGJ+7mxyhBDy
	 8v6/OZGBGT/ofkpi7HFlAZZyX4ZUin9rBxeL+IQU=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Chris Mason <mason@kernel.org>,
	Alexei Starovoitov <ast@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 311/588] bpf: Read the pid ns once in bpf_task_from_vpid()
Date: Thu, 10 Dec 2026 14:36:23 +0100
Message-ID: <20261210134040.020221622@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134031.977578958@linuxfoundation.org>
References: <20261210134031.977578958@linuxfoundation.org>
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
index fe1082782962d..e8c147d82e52d 100644
--- a/kernel/bpf/helpers.c
+++ b/kernel/bpf/helpers.c
@@ -2684,13 +2684,16 @@ __bpf_kfunc struct task_struct *bpf_task_from_pid(s32 pid)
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



