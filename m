Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796388742;
	b=wAPUO9bwtMlmkHZDEM9lgE0Tr7BEoEf3vFmxMKEPOZiZugaVkccLk9AtWfh53qkRpk6a
	 6TgTol2YYULKiTwzJyvHgAA7bmlXDDFEExTSVMdkY7wOulmD6nDAzV3yH1ilxQE09loBK
	 n+TaWc7TGOGTpb6qCND42QC3BF2CQC1A8es/GvESt1ehikzAfUuCYtnAEIJVJ1WdiZ9Hl
	 9IXdenQOHI3rHODpDVW9r+ZsziCOiP8o5lHlpsXR+umCf9lc4QptwsyH4i4SRksEEEr5l
	 icrTOBKYVN+UMBbdQavk1uo63wUDYU55zGjHmL7MHCJ1tidS+9HCJJoKSJZckyw/IEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796388742;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ijEtMDVq1WnzgdGOd4lUyTgkgxg7+jLF2dX6MkcI/Cs=;
	b=Q/7zb5ufss9ulH3M/y+4Krw/oslAnXYYNZuzIkfZXJp0ZpIx87FLFlngNV7ZeTN2pnN7
	 dyWcPrRXVjI5oDZWFh4yCZgX7L4pHAj6zR1AOnDPABq7OxQv40l/Rbo6lmDWfSvFqR93o
	 LoYesZCLHENMAaJCV82ht84NYqbzF6QOhNsyztR1K7YmwWt4+PXMq1Ke3UomylZ8/Ild+
	 qp3zWG7XMCWXt6EkTnpel+/PMtanh31ViowcJ85bTpsIruCvV0xZ4Oqa3BcgYH/9Jhc5a
	 xwxWtazYny34dJi0OcSXLA6g/FvEOb1zynkQ8Tg0CIYAHyK2P9np/Jb42qvC+C4ENWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Jvjsh1qm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 319FB606A330;
	Fri,  4 Dec 2026 12:52:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Jvjsh1qm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6349B1F00935;
	Fri,  4 Dec 2026 12:52:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796388741;
	bh=ijEtMDVq1WnzgdGOd4lUyTgkgxg7+jLF2dX6MkcI/Cs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Jvjsh1qm85eGCG0e+m0wkiTxR6wGwyzDBWGPHCcjhCSTIH1OcOQx5ezTckw1NyGDn
	 RH71XAaRvO6hxhWtFMPugeAicOYLMLv+2Wlp0spIX92TNZZFpiOqCxYHXCk9gEK+eW
	 dgwwRw1H2sqMxnazWHokU9CJohRvUTaiXX85oqh4=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 0736/1059] selftests: net: reuseport_bpf_numa: include stdbool.h
Date: Fri,  4 Dec 2026 19:04:27 +0900
Message-ID: <20261204100703.043551008@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100643.980430235@linuxfoundation.org>
References: <20261204100643.980430235@linuxfoundation.org>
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

The backport of commit 88b8d85e889e ("selftests: net: reuseport_bpf_numa:
consider cpuless numa node") uses bool, and nothing this file includes
provides it in this tree, so the selftest fails to build with "unknown
type name 'bool'".

Upstream fixed this with commit f2662ec26b26 ("selftests: kselftest:
Create ksft_print_dbg_msg()"), which includes stdbool.h from kselftest.h.
That commit does not apply to this tree, so include <stdbool.h> here
instead.

Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 tools/testing/selftests/net/reuseport_bpf_numa.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/tools/testing/selftests/net/reuseport_bpf_numa.c b/tools/testing/selftests/net/reuseport_bpf_numa.c
index b04b511809ad2..627b56f0129c0 100644
--- a/tools/testing/selftests/net/reuseport_bpf_numa.c
+++ b/tools/testing/selftests/net/reuseport_bpf_numa.c
@@ -14,6 +14,7 @@
 #include <linux/in.h>
 #include <linux/unistd.h>
 #include <sched.h>
+#include <stdbool.h>
 #include <stdio.h>
 #include <stdlib.h>
 #include <string.h>
-- 
2.53.0



