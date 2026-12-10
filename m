Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796912471;
	b=Fv+stCS9AHBdAFX2vsoB0dCEM/l0VdbzSXMCYmnOKqDndRl7VSUeDQ8Iu7ZjjX9qTopD
	 3lW/Mu2W0A1rXs3swxXQj0tAOrsiB3bxroWz0PLiD5qR42B253efyx+LNpsdYQqXrKZhU
	 huj1c+5SxLdasMwXAxZjtqNHifr2i4cO2HY6r6jT0Eo1PxGqgDe8nwVq04HrkBrWsnMHn
	 T3qowzlSa4A9xWvMqjexcN7CuPSDUKV/Vq3T9gSAY18qjDKXAj8kYOs/9zg6i5CISCcDR
	 gIJbqZceWkf65lWRJ+EgtK8PaUbTh1bDBSWsbdjvqF8QMJ7/kV1THMo4illOUFpWbDw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796912471;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=nCGwmQJ34uvAfysTFu1g7mpGuEpGo5gx6lcYKsZseaQ=;
	b=KQXsbfdL+MAYJEXS0Y3H9pkMtnnKtA+ATxFVzrc8GnmEwARfPYG9KqcLfJPpW+r2APdx
	 CaqbxTsMenJ3w0iWwRCc1PSklRB4RYRp5MC0sVLFpioCWTjCGA7C0AZfxY4ff9xoZ3Fti
	 deaaZoQ5qbdIppx3kOOXVgrQ2PwUAQ6dh2tDmYQfgW1rq+tAk0U0z0kUqEjJH2O+ggL6L
	 +ouWGRyaUB7TXWy1YxuKwQGclB6id8ab+S+ucwjJHsK29Y8DYht3q7JiTTGTS0pVYnDLz
	 wHkiXPDV9wh+u0rVdaA+BXykj2qFm00IW+xU8XdgM9H2XgD2V03P64K774yie9fZmaw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=EnL6jnmR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59D2E606A339;
	Thu, 10 Dec 2026 14:21:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=EnL6jnmR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ADB1E1F00A11;
	Thu, 10 Dec 2026 14:21:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796912471;
	bh=nCGwmQJ34uvAfysTFu1g7mpGuEpGo5gx6lcYKsZseaQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=EnL6jnmRf5ofV+4vyHAUCBvZRCwOa6r6Rh+sA63672kYYO8U2nVpd+uV2TQ76tWif
	 i4HM/NWuMfv4VGIdTdPbfM7DR8yDUfhFBwXjP+t0rdap3Vv4R4xMaEfn30aqDoIeBq
	 Ct5cDnFDixAXq7v/4VNCm+BhvufctuHSaF7oJnIA=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Chris Mason <mason@kernel.org>,
	Alexei Starovoitov <ast@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 309/588] bpf: Reject raw tracepoint links on coming modules
Date: Thu, 10 Dec 2026 14:36:21 +0100
Message-ID: <20261210134039.970060589@linuxfoundation.org>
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
index cc4686070003e..ac0b5bf221442 100644
--- a/kernel/trace/bpf_trace.c
+++ b/kernel/trace/bpf_trace.c
@@ -63,7 +63,9 @@ static struct bpf_raw_event_map *bpf_get_raw_tracepoint_module(const char *name)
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



