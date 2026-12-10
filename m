Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796914658;
	b=AWJqf0t5bdXVol0UCVOTB1igL1a6INgSZK91PmyJwb5rWAFPE735VbSY1gOrkKzhMaOR
	 LnbTLeg0aEKZLiitWm0ZZLHHnn+QZ0adWxqlVFvvrH6r9oBV+3LVX8vwKKtPKi5dbRcsB
	 X0nipBMLNA+X47nkXtdcwd9/lEKnUPibPIqx79xNRhiV9ABhHO+q6uMRJlFGTSP2lQcEZ
	 z/mjdXqW4fVQlkRRGcwPC0Xg4pUgqpLaCFlLjAxKCciVWukGHL3qrrYrnu2/pI8pdDQC3
	 QgxfGvkf7JjQ5dxQvsomd2FGl+gUFXDlRcfmTYbJLFry+s3bQcvPJHEWBDzTEqU/qoQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796914658;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=M2+JPGFSCya86Dt46fuHJ0cZdwd5G9Fxw0r7HrR+1Xc=;
	b=TnqlOMMcXiZkKXNgBO5W+tBzhkGWtbOdnZooRVoWeKXAd9EctTOwhvs2Xh2BGITD2ZdO
	 FSxWyi4h1Rs+ODlF12rTG4CRF8R603hHOUbnkN+f41qpv+bN72/JF8p7ek3RXzlNFXRW6
	 QprXl2ooNDsLyMBeZUoOMaR2da0SKNuwohDwKk7YXLoR2xgnZ/Yighcyvl3X2xamQHm1I
	 fbIDma0NMgpkZEBHWZKT5XV1Ru70LszzQ6dLiEPn70cQGhdQvDk3VzlPsVL9XvCmEN9TC
	 2IFT1rh1mX2dsyyztXSJuQtxfbVxPKyeVYWSN5eqmstJAD4VW0tSNmmuAhL90QZ6bxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="rJ/HsYZ/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41195606A31A;
	Thu, 10 Dec 2026 14:57:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=rJ/HsYZ/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 93C401F0092B;
	Thu, 10 Dec 2026 14:57:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796914658;
	bh=M2+JPGFSCya86Dt46fuHJ0cZdwd5G9Fxw0r7HrR+1Xc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=rJ/HsYZ/K9thhuCOmfwLx5w8fgbBsYvnbnrc6Vq4fjKjvaT0yj6bcqzf70PH/xO0c
	 UpvkcEdOXt4g/jt2tFZDA9OvCsbKA2LALckxh0Nm4jv7YphNksUZ/3bA9jZHaIwV+0
	 vGo5UBuIb3U5vfRlT+Y8Nm2IHybR8a7u7koeTnSU=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Chris Mason <mason@kernel.org>,
	Alexei Starovoitov <ast@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 309/592] bpf: Reject raw tracepoint links on coming modules
Date: Thu, 10 Dec 2026 14:36:20 +0100
Message-ID: <20261210134040.260014962@linuxfoundation.org>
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
index 068c2446bed3a..ac5799de7fc33 100644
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



