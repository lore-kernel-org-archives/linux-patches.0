Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797443613;
	b=OV2fQcDoMNckZx6au9EmEI0XyhWHkDc9Fgq/EUX68c7oqSgdF4rV1MJ08E9z51Vz0kyY
	 yDI9G7RFXmcCwzgCjNiFfIx1ss6O50yBu7vUiAYx2nOOY21MTfpvRlGn9PyCc2bohrBbA
	 8TPiy8P3VVETwjJhdIuXy1CoT7Bc/X0aGy6Uv6xvPpP5kGB7Qn2PAB75RjOxyoZUUNgnY
	 2GBdQw8RFR5JpnbMkkrbHVqxt2FD+YIdUnNjNkPFBYx3Dch7uWYLQPhwqmFhmyep0cINA
	 FUjvgbeVCBdyoogZTyys2oCVzIqUj5I+3dBJ8VIDgGwlPm0z1XpYwXhqxPyfTPnJjcw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797443613;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ENZw13p0v/t84Qs6Mb56X1Y4osfVQOiNdGF/kZtL/6o=;
	b=sdYauUWyBs9ZrWQNRtryh83eBAM8LWHbseJ43eupJJDTFedGpl1e8XghBTvTfjCdL410
	 FdDC2yBjzkOuFdW5jZvVX4F+OS7K7uR44R1o8zU1HGRBWWJrvA7Rwi1Bdz/sy2pnpzdfZ
	 gLjfU7GW0DTcxQa/oueMFnF+IAwjEG/KHeljz+V+1kdtM6ZrYfjRnLWJGB/miFfFkbG1+
	 M3GCpAxAZSBq9IUfSL2UXlaEYYjQ486tgVYjL3dpOI4FnERUffhxSc1R+hceRCMpnmgIS
	 YuA3YEkYmW5AOZezFIjgKawPZvh2JIHpZGG1fKawT/3evqJBLw2xM+4jTwnSGg+rQcg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Pr9jl0mh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F826606A320;
	Wed, 16 Dec 2026 17:53:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Pr9jl0mh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8269B1F00936;
	Wed, 16 Dec 2026 17:53:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797443613;
	bh=ENZw13p0v/t84Qs6Mb56X1Y4osfVQOiNdGF/kZtL/6o=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Pr9jl0mhlPcVNxVG9p5VZMSbT8f1VbEEiVhEXPzSA/Qnog6UtXxBDpnfBxp8XmY4i
	 NBDdurdT0aTrUN8H04r/fDEWocFCJFn0cpVG5sUGn5JGYWhEUsQYj6ERQqJd3nUAc1
	 LMeH0V0OD8TghLyqVO1vA4zUJhWZ+2nIiKfbxI+s=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Chris Mason <mason@kernel.org>,
	Alexei Starovoitov <ast@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 410/631] bpf: Reject kprobe_multi links on coming modules
Date: Wed, 16 Dec 2026 15:49:46 +0100
Message-ID: <20261216145304.926183938@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145253.832805489@linuxfoundation.org>
References: <20261216145253.832805489@linuxfoundation.org>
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
[ sashal: Replaced module_is_coming() with a direct mod->state == MODULE_STATE_COMING check guarded by CONFIG_MODULES. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 kernel/trace/bpf_trace.c | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/kernel/trace/bpf_trace.c b/kernel/trace/bpf_trace.c
index 8ffd68d62241f..c0e11f7012edc 100644
--- a/kernel/trace/bpf_trace.c
+++ b/kernel/trace/bpf_trace.c
@@ -2874,8 +2874,13 @@ static int get_modules_for_addrs(struct module ***mods, unsigned long *addrs, u3
 			preempt_enable();
 			continue;
 		}
-		if (!try_module_get(mod))
+#ifdef CONFIG_MODULES
+		/* A failed load frees the module despite references */
+		if (mod->state == MODULE_STATE_COMING)
+			err = -EBUSY;
+		else if (mod->state != MODULE_STATE_LIVE || !try_module_get(mod))
 			err = -EINVAL;
+#endif
 		preempt_enable();
 		if (err)
 			break;
-- 
2.53.0



