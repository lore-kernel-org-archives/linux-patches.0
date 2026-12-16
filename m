Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797433958;
	b=oMBbCOV5rsCn7PFWM+8xi25aHXQcdgBbVeHwjaFP3W0B+uM2fd+59SV1yexGpS5RfQ7g
	 zkg0ZX6dccyYLzB1d+EWSmqzINrsgRU43eCn0CtvZ1xF+YuzRkm7HgMqjmyoOqMll22c3
	 BI2pfNT3FCCsZ1C4oJydL8ARysMW2d0LVpyxv5kT8V5n25+arCVfRmEiyW4Al0WkqlRDT
	 hO5lXquxYWmcxzzPse7ku/5Ou87nMUw9vF0DDXwngdvKome5kZjGnOZvfsegwLp5Du4hN
	 ssLmJQO6qpFq3E2UuvKIDo9+g2DRcVdIsnnhJyLTvcb18IVgZRP054hvuZMgbsPYzYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797433958;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=51T34tHWtFs1KkMA6S6JZ18mcZyNLbgCvgki22le7GY=;
	b=nvdC98D1qyJFp1aYIDOlrUpsL2WYr6d8wy+Zg8iwMgxJ+hve/P5//Jgw3iARDlu37ulJ
	 hzdM5p9RqwMFh7EzMoTgRZzLsIaoxzZ6nXswgXZj3N/3OPdnKqEt/sDe6ATmWdmCeeKJ9
	 /6dNWQXhPt48t7ZzIjZCxXe8wYvNwWZ8mQ33iQrW7quGOEVG0bCNBHL8KtVdOdbNxPyaL
	 e/C/gWmR02lLveB7mEbvh0xiPhefIAlVg4hLNZU5eBg/fquhQrMB3wkAwUpzhK9dCg5sT
	 yksdMlPi/isyqt7NbLvjCYwt9Dz6DQvgBLOCGLuuuZ0hxMs4jDPT7RsXOykvm2246fA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=oBmA4Zni;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68DF3606A320;
	Wed, 16 Dec 2026 15:12:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=oBmA4Zni
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BD1A91F01562;
	Wed, 16 Dec 2026 15:12:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797433958;
	bh=51T34tHWtFs1KkMA6S6JZ18mcZyNLbgCvgki22le7GY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=oBmA4Zni0/Jv4KQ9ZoN5h5Vun7RwQSrro4xFDoKXPzMlrRoms40MDdVw3P3IW/Sim
	 50tUCrximWo8F8AuGymZkifDp5jr/4m2z9XzzzjOL4nrzd+B1ecJbo+YOnOq1x4IV6
	 CW4Ez+oWK8MMZMP5sxUiEow+5subd2qti5WI7Oqg=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	JaeJoon Jung <rgbi3307@gmail.com>,
	Cheng-Yang Chou <yphbchou0911@gmail.com>,
	Andrea Righi <arighi@nvidia.com>,
	Tejun Heo <tj@kernel.org>
Subject: [PATCH 7.3 0389/1124] sched_ext: Dont request private stacks the JIT cant provide
Date: Wed, 16 Dec 2026 15:42:10 +0100
Message-ID: <20261216145352.146242498@linuxfoundation.org>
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

From: Cheng-Yang Chou <yphbchou0911@gmail.com>

commit e667a652dd0a6f6d0d89e2d0f80881ddabea1ead upstream.

Since commit 4f8b122848db ("sched_ext: Add basic building blocks for
nested sub-scheduler dispatching"), bpf_scx_check_member() requests a
private stack for ops.dispatch(), and later also for ops.sub_caps_updated(),
whenever CONFIG_EXT_SUB_SCHED is set, which is the default.

The verifier fails the load with -EACCES if the JIT doesn't support
private stacks, so on architectures whose JIT doesn't, like riscv64,
no BPF scheduler that implements ops.dispatch() can be loaded.

The private stack is only needed when these operations nest, which only
happens with sub-schedulers. Don't request it if the JIT can't provide
it, and refuse to attach sub-schedulers in that case. Root schedulers
then load as they did before sub-scheduler support was added.

Fixes: 4f8b122848db ("sched_ext: Add basic building blocks for nested sub-scheduler dispatching")
Cc: stable@vger.kernel.org # v7.1+
Reported-by: JaeJoon Jung <rgbi3307@gmail.com>
Link: https://lore.kernel.org/all/20260810031418.95364-1-rgbi3307@gmail.com/
Signed-off-by: Cheng-Yang Chou <yphbchou0911@gmail.com>
Reviewed-by: Andrea Righi <arighi@nvidia.com>
[tj: Wrapped the switch in an if block instead of returning early.]
Signed-off-by: Tejun Heo <tj@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 kernel/sched/ext/ext.c |   20 +++++++++++---------
 kernel/sched/ext/sub.c |    6 ++++++
 2 files changed, 17 insertions(+), 9 deletions(-)

--- a/kernel/sched/ext/ext.c
+++ b/kernel/sched/ext/ext.c
@@ -8623,15 +8623,17 @@ static int bpf_scx_check_member(const st
 	 * sub-scheds and sub-scheds themselves but I don't know how to access
 	 * struct_ops from here.
 	 */
-	switch (moff) {
-	case offsetof(struct sched_ext_ops, dispatch):
-		prog->aux->priv_stack_requested = true;
-		prog->aux->recursion_detected = scx_pstack_recursion_on_dispatch;
-		break;
-	case offsetof(struct sched_ext_ops, sub_caps_updated):
-		prog->aux->priv_stack_requested = true;
-		prog->aux->recursion_detected = scx_pstack_recursion_on_caps_updated;
-		break;
+	if (bpf_jit_supports_private_stack()) {
+		switch (moff) {
+		case offsetof(struct sched_ext_ops, dispatch):
+			prog->aux->priv_stack_requested = true;
+			prog->aux->recursion_detected = scx_pstack_recursion_on_dispatch;
+			break;
+		case offsetof(struct sched_ext_ops, sub_caps_updated):
+			prog->aux->priv_stack_requested = true;
+			prog->aux->recursion_detected = scx_pstack_recursion_on_caps_updated;
+			break;
+		}
 	}
 #endif	/* CONFIG_EXT_SUB_SCHED */
 
--- a/kernel/sched/ext/sub.c
+++ b/kernel/sched/ext/sub.c
@@ -1961,6 +1961,12 @@ void scx_sub_enable_workfn(struct kthrea
 		goto out_unlock;
 	}
 
+	/* nesting ops need private stacks, see bpf_scx_check_member() */
+	if (!bpf_jit_supports_private_stack()) {
+		ret = -EOPNOTSUPP;
+		goto out_unlock;
+	}
+
 	cgrp = cgroup_get_from_id(ops->sub_cgroup_id);
 	if (IS_ERR(cgrp)) {
 		ret = PTR_ERR(cgrp);


