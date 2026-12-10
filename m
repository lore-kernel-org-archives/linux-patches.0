Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796916036;
	b=J/q+DXfaorQPUfLbGc35xfvWoI5AoxicuwUBAnFKBq9F6y8k75rvJoVLGH8Ci+3/PmOi
	 7MBEyMa5yqTqOD+6RLzUcNZri6mPzFwnoTYy0MbbR8eAh+LNZr/43bad+qxMBcZsIQ+eM
	 irGv992+URzMGN45mnPJ2+IUT6n2030exUZB6eT0vqu26gXH3T2FF4d5P305kOTZkOMYa
	 BD9qM+6syHS2VOtgPiVmbyjoOaDUCzOyu9/0QpNdNDO6mUbiBcdES4UnzUERsLZ7bxXFL
	 zsXRFAOOmtP5aX+zWyytrkGzaqpsr0QZuhtB/gySbjs9OVuqSw5bLSOFXx4aSldpjFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796916036;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=D5Xtn+lNWMTVF/xWUHum+G85XfJ4W0UpfEGfOPr811k=;
	b=kokPGNwFb286b1bLjOatRgb7Zfkw3W989etCLZfsBtHE5363sKzcIQSaa4aAKQR75qL7
	 Io2lDvytEbybewo2a8AdU4k/BRtoqGf5TgJEzuxY2pDJpEz13QXtphGHO/zc//Uy9C8tT
	 x/l0T/HimUREU7Pq/CyyirdGfvssg6k2kN8CkFrf+uiKPMrQ8f9XJ0JziJttRYWLpLLE8
	 rLJAXSW7WoVCx1NjlDmORbeMFsqhn9zgBUxUeKvtnW2mMWTudiPX1dQprPCf7TW65vTrs
	 fruwM2O9rw4eGOy1aKAZshG/Q9lFr3MTUAIJtP8pZgJypgC4ILywJVqhl0vnNWuVAZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=U83+fkMA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0BAD4606A31A;
	Thu, 10 Dec 2026 15:20:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=U83+fkMA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0B9CE1F0092B;
	Thu, 10 Dec 2026 15:20:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796916035;
	bh=D5Xtn+lNWMTVF/xWUHum+G85XfJ4W0UpfEGfOPr811k=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=U83+fkMAFI2ZdzKGJBz0KwI0vk1aZrJYSkzaZOd1kkFLZiYOaCFLI8p5cSFClE8wN
	 VjKFpQfOLsOqN/6pSEKQuJibVMa/QWSD0FUD1YvJVn7KEiLCZdWhGo6PR0zpaRE0GD
	 +ISnPt5fgh4hY0dbhJBeeRe7FjEZv3uEMSNVRRyA=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Chris Mason <mason@kernel.org>,
	Alexei Starovoitov <ast@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 239/502] bpf: Reject raw tracepoint links on coming modules
Date: Thu, 10 Dec 2026 14:36:27 +0100
Message-ID: <20261210134029.551639444@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134023.102649807@linuxfoundation.org>
References: <20261210134023.102649807@linuxfoundation.org>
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

6.6-stable review patch.  If anyone has any objections, please let me know.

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
index 26e4d00e8ff08..8ffd68d62241f 100644
--- a/kernel/trace/bpf_trace.c
+++ b/kernel/trace/bpf_trace.c
@@ -64,7 +64,9 @@ static struct bpf_raw_event_map *bpf_get_raw_tracepoint_module(const char *name)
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



