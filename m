Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797436357;
	b=1GEX+nHcPS1TPyg/XRiJ5QtPEOjZVaEsxtq8jsProq6K5RiP4CAHq4HWij9Yi3Hsuxir
	 +7rgmb9T7zpoKJS/wewoq1J/TcT0A3/+f5jsmf8RAsRlb5M80a49KD6bq83aN0F0jnAj0
	 CFDiYMNp0f5ZRrTiPSZS5I9Z/V+Sxg4JxKCHMmRYilRVz+JwH2Ug3KXZra1b0qn9Ei35s
	 nfjp9zeTHQLlfZc3L/ZnkyMrx97+1LJzMSP26Gn9L6Qc/ALZk1S4+mdKgw3TybcaJqkz3
	 pzy0AZifoW5Y5wtJXh9iJ/niHwx/XcVeB80eNpcPd6o6Gmarq5vpVf5+xUloJLKP/vw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436357;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=6krrg+Al8mHbod//Mzog7TaMluqoebLUdOWgUdZdeeg=;
	b=QyEQ0IoH8oGKfkJgl8zBeaODuF1L1E5Sa6K4jucCGFHVGc3vqShLsExYqVdyxmmLhldY
	 vKEiEH2Z9T++Q50xVAZuu8S6PL8raLn17jg2c9E7t0+IljS6Pdo/TWQMBytN8bsy/TLb1
	 33cLmwDFibL+53hk1uOZ8xS8kIj+9f1pSTLi9R5nMRhkebXuPeCrbASjCOtuiUo57Xmpq
	 6BqxGtdmxbgTYqESkjh74LWZKyovSmAbufObDpNqtFvMKqS6VsOueU+rBEIJbfT8q5U6D
	 6W8mvwgWJYDhbPxaL1qBzCNV5HKwX1BBY9CixKYOteo/288dCIvDNYUsvQyLNKS0RTg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=BQ9v2pqo;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 014CC606A31D;
	Wed, 16 Dec 2026 15:52:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=BQ9v2pqo
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4F4C31F00936;
	Wed, 16 Dec 2026 15:52:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797436356;
	bh=6krrg+Al8mHbod//Mzog7TaMluqoebLUdOWgUdZdeeg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=BQ9v2pqoN+ZxR3wHekA2v0Af2pzWbvd6ISGoFLjXodakQhZjPWvafFg8as5ZWg6+u
	 0Lp7sRxxLI4drUBb+LsRUPKdjDRQ9NAo1zOt3gaXmudUM+GCCDAw40lVXwepOAPemt
	 9vbdJTxIOpG7BSitQ7UBoD2lN1w39FxzN08TSiNE=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	wangqing <wangqing7171@gmail.com>,
	"Peter Zijlstra (Intel)" <peterz@infradead.org>,
	Ingo Molnar <mingo@kernel.org>
Subject: [PATCH 7.3 0989/1124] perf/core: Drop css refcount on perf_cgroup_ensure_storage() failure
Date: Wed, 16 Dec 2026 15:52:10 +0100
Message-ID: <20261216145407.566951488@linuxfoundation.org>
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
@@ -1171,8 +1171,10 @@ static inline int perf_cgroup_connect(in
 		return PTR_ERR(css);
 
 	ret = perf_cgroup_ensure_storage(event, css);
-	if (ret)
+	if (ret) {
+		css_put(css);
 		return ret;
+	}
 
 	cgrp = container_of(css, struct perf_cgroup, css);
 	event->cgrp = cgrp;


