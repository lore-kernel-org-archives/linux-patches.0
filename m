Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796912502;
	b=uc5AVYkP3rhl+sq52iM3fM0NwabjN5priKVAYpWc7qNsBu7HM5W6WBf9xGiLpmnmnGV2
	 UIlZGPI/l5poPUzof2J58Hzp1kc2gBz41duQiWFHZlQ/DjwYky42Px0t69ftju8j0U+mc
	 NhXTdHfkIsiy9i+TIw1XhV5PXA/UpokMr+wzwi0ZFLJtRm3bu68EdecPuyNmTU6+7hYob
	 knxYaM2z9I0skRZZkaPl9mQuSs5engAWVtSs/e4CftX6CA6a35K9v1cikxYEcz3/2vfvC
	 F74ZAg9zyUiVXA1X25iD82/Rde+5W9eUfPMEG8JKMO7ZJZ9/Xnj6T6ZiOG7I2oU7NQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796912502;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=hVBds233yJZJD/g0eYqtMWVzX0l5ihSoSmSSi9e2cK4=;
	b=dsiDULxPlOZSaPjIkUHYrFhgYwa6BEwpXACuFUC59/7bcQut4jdFFAeJWwZBMuVQtgg0
	 VVXjcMAsItlJU1vU6lMDq+R/J3C9Ldg1uGA4MmD53yBH1LTaif5sNXlEV1xJSqov3x0ee
	 ShrnxWFnn+cprlw79Dtc97Mp1UsfqmtF/4eg8kw4oELi0EzyGX+l3Cnip1C+3YeXWcRMU
	 sYtdweCxI+IiGP/krhBYDpgsdJYJhllY607KMLcnHwEIxSSgjSVIW+Hujz1oaWTCGCCuk
	 iN35jCl1qhtDrKzZ5TYN8sVKP/tQB1c5mwckBpACjy5c31a9yjH+MrguPVR0GJ/nFMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ArUAQjZg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 608CD606A6AC;
	Thu, 10 Dec 2026 14:21:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ArUAQjZg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9963F1F00936;
	Thu, 10 Dec 2026 14:21:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796912502;
	bh=hVBds233yJZJD/g0eYqtMWVzX0l5ihSoSmSSi9e2cK4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ArUAQjZgtBNh6qIV45ZJLM/u2yLD98R7rhwFDD6DDqIAsNj3hUs3PsuI+7icCvFi3
	 VOnfpvaJIix2sH8htdmvQN/nyTLiMoO8v3vejdh9VJ45AYNFHoxYuYgIs0slkAzmCR
	 pDIatBpgV6wEPsaFoYGGZGH3OTGujk9wsnwn6DKI=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Chris Mason <mason@kernel.org>,
	Alexei Starovoitov <ast@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 310/588] bpf: Reject kprobe_multi links on coming modules
Date: Thu, 10 Dec 2026 14:36:22 +0100
Message-ID: <20261210134039.995099452@linuxfoundation.org>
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
index ac0b5bf221442..20827496ad96a 100644
--- a/kernel/trace/bpf_trace.c
+++ b/kernel/trace/bpf_trace.c
@@ -2709,7 +2709,10 @@ static int get_modules_for_addrs(struct module ***mods, unsigned long *addrs, u3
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



