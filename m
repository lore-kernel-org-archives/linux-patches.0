Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796386045;
	b=0EaA4sjx5zKYdGkj4PWjsJvukBFj6gcqjoH5HfrHYj8IhphxMLBBsPXIuIJm1qZ54mM8
	 iEzqF26iZbjpOndYLKbN8fQG4bzfOxQOFWd4Pt4ukyY5nF83efx14dSHT+BR/PG96P2L3
	 UWoN8CUe9O0tKTc3qHVDKHGky+Fw3Rn6JI1/Ujtn9novFPcB+TyDccXUFNdTQyEd3/S4B
	 B9IeLltG2ygTJVwGZkKLFsZSE3eMGwzMpb8m7qpb5RhBv6Lo1dD91Igw+aHHpeyum5i3V
	 pWdgKsAR8AZE5ZtN4Z3lh+i96Qrmi6FJKk86WvoV+QnR7TanCksffPcXlOPSbMnLLYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796386045;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=6SSluOwd7Yc9yVN/QXD638MBw1uvqCQIJgizaHeEETA=;
	b=WCLREP3ym1RPCGcmvjHNSgeKsUbo3kkFH7h6vNB6k0wT/6r0U+uw18y6NnUhQHMxMU6u
	 5oTpb1LIhYjBhI2Liz4AR2XXHGScQjOo3drsiWinntM5FTzmval7I0RMP/CDJr1G3s9O6
	 jYP0gdPFZcjIOrRtQVhoR/g53yKKfo6GmbJwq6BqQuuLDxEe6GRy86qoCDBigA5wgojk6
	 19CiO2S8MMspJpeVoBS/1JYYxN6P2FwZAXPK2lqnV8X/56Ojmz8BkrYJfxRNOc9DObMrc
	 dAbTQ6Hi2S9xXEnEy1xOIByh3bBYcyg9DuY0OM5kBMJ9SxibRHFRxYyUm72O9VsiWQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=IAw0IPwq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9B9A606A322;
	Fri,  4 Dec 2026 12:07:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=IAw0IPwq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 283671F00897;
	Fri,  4 Dec 2026 12:07:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796386045;
	bh=6SSluOwd7Yc9yVN/QXD638MBw1uvqCQIJgizaHeEETA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=IAw0IPwq2Zfc5FS/sAKxKFOegIPkavXGSCHAVhOwvGE5M8Ahqr4TzkGzMh1UDqrZH
	 2Za33ABU5zGpEcGg5e1kxi7oy9G6eU67FL4em1ZP7qesb2Jn+G2ct4zlvXrhE7NvV0
	 DYEy0JP+t7K1QMR208+1EbPQInPEnAc95T7FysMw=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 0801/1167] selftests: net: reuseport_bpf_numa: include stdbool.h
Date: Fri,  4 Dec 2026 19:03:48 +0900
Message-ID: <20261204100722.991424559@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100702.047403948@linuxfoundation.org>
References: <20261204100702.047403948@linuxfoundation.org>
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



