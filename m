Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796917340;
	b=3MSIjnVQc+RPYl0UVgb577K52ZrngnafmE9iqZzHMyoBkaI8EaCFJzSom6acXHHNP+My
	 qKN2Acl+oa+xZ04+SrEMqstJAPcxAckCTL8Ht8XAs5eZgQ3nx+l1N2BOyv6RgG+2CF+nh
	 fQtZDVtsVMy28iWdQRGYaGLseurDE/hBrL8Q3EpeY5X8oL5P32LnOMIU2xgJeZjVvG60P
	 Okq0YKDMM+rCEuMq4Y/XDr410r/XEtK/BvfbDXVrtzGKwS56GzepsKRQxrgMUjgiW9YKS
	 jQucITKNi+u0dkMkTmb8vESmFOTtYEpsUV8ykSQqB/VKlVfD3j2NFWbLtQfmclSFDaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796917340;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=E9Aac2ySA2PP/Nn4G+EdkaFrokr7fErHnoXHJFFdm1g=;
	b=h6SexcKSKkHANxTQZDvW+fI3qzsn8S8LOzjmm9AH3T3OckZlYyRkNFRS2M6VL7aW9zlu
	 zdWfGXWHpDnmaqZ1tJEsRc+FhlG87WFuxWeQ4tvoCBy79Atsf2muw8S/0fuYNMSpix9Hb
	 GYOnXGZblsQ52GykZAXhTZ7jxwfwmiM5dAqxly3GR8fio2kF5RS6b9z1ylce3LI5XbS4k
	 HI+ADfEoYoF9EtYdq2uARO/4MU7IZFDeOj0J8blBz7Q2XFy8bw3VM/J6RTKmV9BqrHAXS
	 qs5uN2OEQRG0XtG8CBhxXTly2tBWoPonbckQIgfmc7jiRruE5kbOcg/bxtQQzi8SgsA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ZxUbwsKA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A5AA606A31D;
	Thu, 10 Dec 2026 15:42:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ZxUbwsKA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CD6041F0092B;
	Thu, 10 Dec 2026 15:42:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796917340;
	bh=E9Aac2ySA2PP/Nn4G+EdkaFrokr7fErHnoXHJFFdm1g=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ZxUbwsKAV/8ZhDhswNqbN5cimb+vcOcL1bP+uGQGq3hS+zLJwQmqPqQiqPOMM15fh
	 fvqc8hU1z1nr4Rso3faVvY7GoROL446tjvlIOQzY+ohugCMn4r3nyTiq+/WOeDXAWN
	 1lCvXZQpslyHhkkEE4xf4+QrjEMDcoEOUwq2FuOg=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Chris Mason <mason@kernel.org>,
	Alexei Starovoitov <ast@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 196/443] bpf: Reject raw tracepoint links on coming modules
Date: Thu, 10 Dec 2026 14:36:39 +0100
Message-ID: <20261210134025.335114069@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134019.829754986@linuxfoundation.org>
References: <20261210134019.829754986@linuxfoundation.org>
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

6.1-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Chris Mason <mason@kernel.org>

[ Upstream commit fd535e97a1f3718bb744a6da9ba83ec80c6beb54 ]

bpf_raw_tp_link_release() hits a use-after-free on link->btp if the
tracepoint's module fails to load after the link was created.

link->btp points into the module's data, and the link holds a module
reference to keep it valid. But a failed load frees the module without
checking refcnt, and try_module_get() in bpf_get_raw_tracepoint_module()
succeeds for a module in MODULE_STATE_COMING:

    module load                       raw tracepoint link
    ===========                       ===================
    prepare_coming_module()
      bpf_event_notify()
        list_add()
                                      bpf_raw_tp_link_attach()
                                        bpf_get_raw_tracepoint()
                                          try_module_get()
                                        link->btp = btp
    do_init_module()
      mod->init() fails
      free_module()
                                      bpf_raw_tp_link_release()
                                        bpf_probe_unregister()
                                          btp->tp
                                            /* use after free */

The fix used here is to pin a module only once it is live, as
btf_try_get_module() does.

Fixes: a38d1107f937 ("bpf: support raw tracepoints in modules")
Signed-off-by: Chris Mason <mason@kernel.org>
Signed-off-by: Alexei Starovoitov <ast@kernel.org>
Link: https://patch.msgid.link/20261203202617.31741-2-mason@kernel.org
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 kernel/trace/bpf_trace.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/kernel/trace/bpf_trace.c b/kernel/trace/bpf_trace.c
index 2e0769b7f2fb2..52c39297e953d 100644
--- a/kernel/trace/bpf_trace.c
+++ b/kernel/trace/bpf_trace.c
@@ -59,7 +59,9 @@ static struct bpf_raw_event_map *bpf_get_raw_tracepoint_module(const char *name)
 		for (i = 0; i < btm->module->num_bpf_raw_events; ++i) {
 			btp = &btm->module->bpf_raw_events[i];
 			if (!strcmp(btp->tp->name, name)) {
-				if (try_module_get(btm->module))
+				/* A failed load frees the module despite references */
+				if (btm->module->state == MODULE_STATE_LIVE &&
+				    try_module_get(btm->module))
 					ret = btp;
 				goto out;
 			}
-- 
2.53.0



