Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796911137;
	b=FhKeEM2SCIV5rQ6ieunAIsh1+9Yd/gJN8vA5RPgYlH1y2YQLQS5lwvW3a/TW6vU8Eu8f
	 ZcFtYbjZxyTgj07B2J8MOTy7ahsB1CFCcwpAYJbggYbTn/RzOw7qmjB+bLnAwfBwo0YOA
	 ZDmAagiJiCq279aF6ME5xrT4K8aCH5RNuarrdzc3qVVZcwTuCtiUBE5RKtDn0xcTWiwGg
	 0jPNsTWZKPCQOBtxloRPNdZsUExWx9H62FRAg+ez54gZ0RHX+GqdVY5T+D+tnVGlU23Tl
	 djGKmgMetysCMJ3p+EitXU3Ke2sQzaDHte0op6DV51NTBmOLYRupy3V+8G2Q4MDik3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796911137;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=30SurDj3Af6uT6Hre8PJ4AGrnceX3+l7pCmD9BDIrJ4=;
	b=Tl1kk05F32ghKoiTOyk02UiS6y+BOpIAb7+0gkToyOfUFI+FZnq4QQgMOO57AU0ZauE4
	 B4RNI/8xv4OqT44pjC97FRT2sHy1mg7aTi2qg+IxDSPMR7KCgLoSXoT1+D81qNKgz1Wx1
	 3jUALEvH1b29nDIYa39ZfRpAeBbnOqU8P2YvNUOiGwzHeNeCrgjv3le9iDMzxBjLxQosU
	 hIYjFZyIz/7NQoeSTKyx+uwaaJYlyiMMdFm88EjZRDey142WF7txNdRoGAZTs3k8W7xF2
	 KTG25qUIFWCIqY9wgM6O5x0n2BPBAtZLzDG66KPDOFmfnK2E/QZjiElYeIc4Djv2s6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="b7P5ha/d";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3FCF606A31A;
	Thu, 10 Dec 2026 13:58:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=b7P5ha/d
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ECFBE1F0092B;
	Thu, 10 Dec 2026 13:58:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796911137;
	bh=30SurDj3Af6uT6Hre8PJ4AGrnceX3+l7pCmD9BDIrJ4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=b7P5ha/dBTwKW/daJsKvtsbujLROksg2S3C5YvOULMWcOSdpJRTe6EtA9oqimuomk
	 NntErmqurY+zqo//yoEqG9wmeCeuHuvSOQgzv9MjOrM5wgw6dH6S8muOXfHY13MW0P
	 LaDCYF9BeNFhUOb+vS/ZuQ7nlGh/NGMTXihHbxCI=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Chris Mason <mason@kernel.org>,
	Alexei Starovoitov <ast@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 359/509] bpf: Reject kprobe_multi links on coming modules
Date: Thu, 10 Dec 2026 14:38:26 +0100
Message-ID: <20261210134032.857239662@linuxfoundation.org>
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
index 082d504c8850b..6642a89be46d3 100644
--- a/kernel/trace/bpf_trace.c
+++ b/kernel/trace/bpf_trace.c
@@ -2767,7 +2767,10 @@ static int get_modules_for_addrs(struct module ***mods, unsigned long *addrs, u3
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



