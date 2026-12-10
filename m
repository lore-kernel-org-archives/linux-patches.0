Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796914666;
	b=NbidVmGtBf8X1E9cwII7AlY2p6v/xPdOzsztrFOp2ca4gdep5SidFIM0Wd0NuVse5TBg
	 EAs6rM6YRpq2PRZFB57fWTrNPPDF0qpyMsln8GbyIF/GJKVhAZaqxydkaZH4OJJXCaUcw
	 cHvTkvl0NdMU7DFSGroH5oOxCIKHswPDVu5uwajsoI+NGpSZ1TvM0ewr57hK3Q5J4HGGq
	 1MlZT7gA9cQQiypf4rMXB2br6ppOABCM+tpJ+rf8jTx2Zv9qCpHU8p08OqcQDOmUGA6q0
	 yJGFvKKrA5A8Rc+izNiOPrw2Efos4QKbnp6jui3TS+jWqewR1DDeeh4YdR6d4la4kHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796914666;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Mwej1Vb4Rw8zQnh28380siCqW8HwDsGiCAEAeYSh/gs=;
	b=jozo0lTdmj834gYp0yNgZ7FTXHYnYTyfxHWKfVMapdQP1c3koCBzGcNEdOB7gzDOs8J7
	 5hY4pqyLkWJgdSWa5AcjsQURf8LlmKJwmXmeoVzZUsf65aOJH8PonNM26z5rnIsioOW4i
	 zzYdUNLWAwDtKfyCI4SMDli5/eNsYjbzItSP6QlCGUemY0jxrkGsSoqO4AAB4yPMQyXAc
	 BgaIOhOxdzgmiFnJC0+cgMeMvBvSLkY/1p0OOjtBleoPzPPI5A959m/388RdEXypdURL6
	 /u37ToPF3dJvJkdm+Ih8pOMfyRZZ3TQjmuamXduPeqBx1htZXURWZr6gdv9g7nyMptg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=hoo0bc3x;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C85C606A31D;
	Thu, 10 Dec 2026 14:57:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=hoo0bc3x
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DE3E91F00A04;
	Thu, 10 Dec 2026 14:57:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796914666;
	bh=Mwej1Vb4Rw8zQnh28380siCqW8HwDsGiCAEAeYSh/gs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=hoo0bc3xukxLuQE9gn2iBfK7cju+DPiKIAtiqqRvZf+gZWjCLrfkH23OWBOw9r4ki
	 TJvEpTMtKlLG4QEMrwdIdtxVI4kvoIH2CrJsARwqqt9ml7Rth05dhcxmIG7BU3L+3P
	 kk7j+DZJL0W+vtC0MsOlQNE+HJqJyw1qgLWLbzFY=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Chris Mason <mason@kernel.org>,
	Alexei Starovoitov <ast@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 311/592] bpf: Reject kprobe_multi links on coming modules
Date: Thu, 10 Dec 2026 14:36:22 +0100
Message-ID: <20261210134040.308452997@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134032.263532301@linuxfoundation.org>
References: <20261210134032.263532301@linuxfoundation.org>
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

6.12-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Chris Mason <mason@kernel.org>

[ Upstream commit 3d6bc938760f3c228307df6a6e5989d057ed7781 ]

bpf_kprobe_multi_link_release() hits a use-after-free on struct module
if a probed module fails to load.

get_modules_for_addrs() pins each probed module with try_module_get(),
which also succeeds in MODULE_STATE_COMING. But the error paths of
load_module() and do_init_module() free the module without checking
refcnt:

    module load                         kprobe_multi link
    ===========                         =================
    complete_formation()
      mod->state = MODULE_STATE_COMING
                                        bpf_kprobe_multi_link_attach()
                                          get_modules_for_addrs()
                                            try_module_get()
    do_init_module()
      mod->init() fails
      free_module()
                                        bpf_kprobe_multi_link_release()
                                          module_put()
                                            /* use after free */

The fix used here is to pin a module only once it is live, as
btf_try_get_module() does.

Fixes: e22061b2d309 ("bpf: Take module reference on kprobe_multi link")
Signed-off-by: Chris Mason <mason@kernel.org>
Signed-off-by: Alexei Starovoitov <ast@kernel.org>
Link: https://patch.msgid.link/20261203202617.31741-3-mason@kernel.org
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 kernel/trace/bpf_trace.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/kernel/trace/bpf_trace.c b/kernel/trace/bpf_trace.c
index 5de91891f8945..cc6a8862adc75 100644
--- a/kernel/trace/bpf_trace.c
+++ b/kernel/trace/bpf_trace.c
@@ -2935,7 +2935,10 @@ static int get_modules_for_addrs(struct module ***mods, unsigned long *addrs, u3
 				skip_add = true;
 				break; /* scoped_guard */
 			}
-			if (!try_module_get(mod))
+			/* A failed load frees the module despite references */
+			if (module_is_coming(mod))
+				err = -EBUSY;
+			else if (mod->state != MODULE_STATE_LIVE || !try_module_get(mod))
 				err = -EINVAL;
 		}
 		if (skip_add)
-- 
2.53.0



