Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796383141;
	b=Ki6Dl97+e0/Rxb8JxaUK8pwVRQ6P/Z4iYm87lQBjXZYB2mWcg0wtvqf6EpZj/NhJpBPO
	 W/VimjVbm0AqruQO0fvZ+OmFqTgZZgIpnlRGrAmwWvWJ8+yjGiImO6qdVwbfQnXBtpBfi
	 BShCepEArAL6rrxYOm0qSo/SBGFWAmhh015VES3L1gxyqKIikCw+Ldx8GTTh64WNFnNpB
	 kD/nniF9iHmtNd59y2HtjdcKQcyYgPZ3WzioiLZkcPtJyC13acT/zKZfDLvlP0YVEUweD
	 6rmUdzig8C856JxMFFsNxelHUp5svECkyJvLy/ICGxNDcmiJw5kCstgUJ3riBu8BF6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796383141;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=l56clUXhiTzmorRUrqN96kx2MqApe2mT1itlkHdREpE=;
	b=JGikNsGkuNM0CX2Za9eWYEdzqCXYzQfbW1LjIDjTgFlNlS8+lfU5FNaG0jZR41MEnMbH
	 uVkKlT6cSC4kJXuMWzm9bFvj9YdIdgJqofcKFItskRo4mxSoL2ym7gBHxV2dn8zimbp5v
	 g6cArIfGfJCZsDIjiiNLKbK8ct9v6kgT6NsdT9qYJc9JZh7VaIT14AByl1+svjS2zIGH0
	 9fnmUVGoWP8b1ohsxhPmxPR4tH8vbi3mtWhkjpqneN/OpzzEPk1jxQhzuaTHGd6nZIDs7
	 PleuqFIVWVv3WxKXaLstyGUNCXFAVYDzWIy31DnhrLaGfVoyyEa+VCon5IQJe/mPg7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=1cynlxVu;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9B42606A334;
	Fri,  4 Dec 2026 11:19:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=1cynlxVu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D6AF71F000CE;
	Fri,  4 Dec 2026 11:19:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796383141;
	bh=l56clUXhiTzmorRUrqN96kx2MqApe2mT1itlkHdREpE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=1cynlxVuddcMSnb5bm5wbH5GwkRFVFIbzH35vHGftlbOiGfgu1Q8MUBB6aY8wfZ5P
	 //fcehv5/xnqBjetKzcm4lhAJI65FKn/ZLQBFrbdhiWRSbFmi7Vf71qUKOxYFGbiUZ
	 MWglfu+BRycMVkjb2krgOsMUiEVJYT8r65i4O4s8=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 101/555] selftests: net: reuseport_bpf_numa: include stdbool.h
Date: Fri,  4 Dec 2026 19:02:24 +0900
Message-ID: <20261204100611.263347041@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100603.988357525@linuxfoundation.org>
References: <20261204100603.988357525@linuxfoundation.org>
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

The backport of commit 88b8d85e889e ("selftests: net: reuseport_bpf_numa:
consider cpuless numa node") uses bool, and nothing this file includes
provides it in this tree, so the selftest fails to build with "unknown
type name 'bool'".

Upstream fixed this with commit f2662ec26b26 ("selftests: kselftest:
Create ksft_print_dbg_msg()"), which includes stdbool.h from kselftest.h.
That commit breaks the nolibc selftests that include kselftest.h in this
tree, so include <stdbool.h> here instead.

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



