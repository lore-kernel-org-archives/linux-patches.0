Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797439813;
	b=tZSdfoLLyRa2Mh0SuY3F2f2sqmY86ArzE1h57BuI+8BDJN1Aua2FJenRkAjBl2IyUcN0
	 ZRwsxdf1daWCDAHSKDSgBHyH1DG1cYw2/zzhteVdhPNQnKwM2Wrs67bmbQOYCKb3zHvN9
	 gfTxvFilNoYVBBzxaB9ZkmXfDwew6nOQo9f9IZOYtXHClStGk7zvezTPBateRuwlFx5IE
	 sYr3QevAktOLjoUpF2AV4lOkAklosBhMwJ5qaKHKUHwap5Va/vZLhrHVD4LmRnypfycda
	 X7EgFQW4c3C9lLQKdbR5Z8FzoYMIELpGwX7dIIbnpZScp7WoNihx6COTmQ4NYtuncjQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797439813;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=kZPSKKYg+09IbGEfC2ChNrpWN8Clu6VkSKJTd2pvc74=;
	b=XZeYiJ8N0Gy+BMRF0OgJlTPfaG0qJeBZHEXNqMipsTvb4P1Ovn7oeux6iQo53RspctVJ
	 NOFOC0lhz3v1hLJsjZ1ve6DFMP+4/4ydBfjf4/hYO03MtyN5tvkAXCX6fQrdzYvNBLKDQ
	 nbuzXz0WqzYJPyB9Wt1WFbcIqHHEpBC/G1cg7FkXh1HnuxKnHAXhowes6rIlvDrnP/9Kt
	 O8Tfmvh+4OE3DE8a/kYQwsVGpIJUi9770T2S4y0ut+uIjHj6i/FYZswITOdBxBauk3OUn
	 VgB7uz4GhiZyXLsB6by+G3+deKEPj54AT50Sp5+2w5CJfdol0v0fowx09yblGbT5TwQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=UgpRMh3Y;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E1F9606A31D;
	Wed, 16 Dec 2026 16:50:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=UgpRMh3Y
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E1D971F00936;
	Wed, 16 Dec 2026 16:50:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797439813;
	bh=kZPSKKYg+09IbGEfC2ChNrpWN8Clu6VkSKJTd2pvc74=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=UgpRMh3Y/xrpf6x/tb+WrPmO6xVHSCOJfpcV7UcQt/rB0yQ97kA0urTrkl0M73Gvj
	 tUvnoyIX08E2m1qXk2mvtWsrxeOF3cIVrkG469HQds9nd0j1cu+oChhv6PYBQsymKY
	 PLzJ8Y1pde/tziQXkNfBnUo6DDCRvzXrl/hEFlV8=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	wangqing <wangqing7171@gmail.com>,
	"Peter Zijlstra (Intel)" <peterz@infradead.org>,
	Ingo Molnar <mingo@kernel.org>
Subject: [PATCH 6.18 829/986] perf/core: Drop css refcount on perf_cgroup_ensure_storage() failure
Date: Wed, 16 Dec 2026 15:51:28 +0100
Message-ID: <20261216145348.795610950@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145329.350441726@linuxfoundation.org>
References: <20261216145329.350441726@linuxfoundation.org>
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

From: wangqing <wangqing7171@gmail.com>

commit 5637dd68129a35e0935eda7e7989a86e6d17ff52 upstream.

perf_cgroup_connect() takes a css refcount with
css_tryget_online_from_dir().  If perf_cgroup_ensure_storage() fails,
the function returns without dropping the refcount, so the css is
never freed and the cgroup cannot be released after rmdir.

Fixes: c2283c9368d4 ("perf/cgroup: Grow per perf_cpu_context heap storage")
Signed-off-by: wangqing <wangqing7171@gmail.com>
Signed-off-by: Peter Zijlstra (Intel) <peterz@infradead.org>
Signed-off-by: Ingo Molnar <mingo@kernel.org>
Cc: <stable@vger.kernel.org>
Link: https://patch.msgid.link/20261202085312.3185133-1-wangqing7171@gmail.com
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 kernel/events/core.c |    4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

--- a/kernel/events/core.c
+++ b/kernel/events/core.c
@@ -1159,8 +1159,10 @@ static inline int perf_cgroup_connect(in
 		return PTR_ERR(css);
 
 	ret = perf_cgroup_ensure_storage(event, css);
-	if (ret)
+	if (ret) {
+		css_put(css);
 		return ret;
+	}
 
 	cgrp = container_of(css, struct perf_cgroup, css);
 	event->cgrp = cgrp;


