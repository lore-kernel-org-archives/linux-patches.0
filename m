Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796915085;
	b=OmJhaW+Rhorg7nHxyvr3MdhjS3aoO6ZL+36thWCKoZ0lSHGmfikkg7Z4AZE1dpFgODgw
	 BF830YvsRTYumJGkQ29CED873wmNyB2ZRNwE1rFxbgVO2/HnsK28SnFmV0l79w8in+Vu/
	 SjxnTRckLIXTQ6kLaUT7UD6A4TO2UMfAUq+R9KVOE1OVzYI59J/iC14om7T8NKGoxqdVR
	 4SEqDGKoDHxcXHW1cs7EhDTrCkUALAkhIutn+LmnTb7XAx+2VFrygxE0NKmUJl+h+DJv7
	 wYwdil9UUESYNbnRnoAfanaqRxLsdh0lxiLEDvuev3DIwkIR7QoGy6OBaGk2awQFVmw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796915085;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=mmNi5vnCACxzOF6Opw1ZSrATbNPOwhKndxKfB76PTAA=;
	b=gv+hjxWVTa1BxQ5hsWcCFQoRXU2QF+EW4027PvHWdpBon+Ii3cIu1khKYR11LRYJHkZa
	 7kZdoTIcOTwmcbrF0uVnFZnsX7NjYvtHC5XfriVo/8ze3+EK/V2r7A9rO/flGK1BubOHj
	 8N11JrrCCsBlHIdSK/MjVKNeq1u8TaLO8Tkb0wylB6u/MYJYfHnYT22avYN0rix/NiOnV
	 5eYi3ipWBurtfuM5A4MKJlhIdwgXhSuYzsJn0OoK7Zeh72mbCRFUXxtQw5BliIlL4e7Hn
	 a39EjVZ5jChnLtZSXJvh5IUZ/1JdDudQZH34DdrG1UKub5Lhc9nD1TR3vrXkBO4DZhA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=BGhdZR7C;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AED0C606A330;
	Thu, 10 Dec 2026 15:04:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=BGhdZR7C
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0DD0E1F0092B;
	Thu, 10 Dec 2026 15:04:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796915085;
	bh=mmNi5vnCACxzOF6Opw1ZSrATbNPOwhKndxKfB76PTAA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=BGhdZR7C3B5SdeJQCe9A8QpH9xf4zdhBwHsgkqupRIu1rwdnrrlFPA0Y0N0dmrf1O
	 om3923WxvFyD+hvKQB+EzUrqN46AtLHi78CDKZfFWJHiHTCeell6r/2FwBqiARQjVW
	 hWHLzC8Atw7NkvKWo7LTAsU2SaRjqm+0srWrrkl4=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Mahe Tardy <mahe.tardy@gmail.com>,
	Alexei Starovoitov <ast@kernel.org>,
	Shung-Hsi Yu <shung-hsi.yu@suse.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 498/592] selftests/bpf: add cgroup skb direct packet access test
Date: Thu, 10 Dec 2026 14:39:29 +0100
Message-ID: <20261210134044.877711845@linuxfoundation.org>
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

From: Mahe Tardy <mahe.tardy@gmail.com>

commit 9aef3aaa7059c4dd0cc875107e05bb3198a7fc33 upstream.

This verifies that programs of BPF_PROG_TYPE_CGROUP_SKB can access
skb->data_end with direct packet access when being run with
BPF_PROG_TEST_RUN.

Signed-off-by: Mahe Tardy <mahe.tardy@gmail.com>
Link: https://lore.kernel.org/r/20241125152603.375898-2-mahe.tardy@gmail.com
Signed-off-by: Alexei Starovoitov <ast@kernel.org>
Stable-dep-of: 5add3a4ad1a3 ("selftests/bpf: add verification for BPF_PROG_QUERY attr size boundaries")
Signed-off-by: Shung-Hsi Yu <shung-hsi.yu@suse.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 .../cgroup_skb_direct_packet_access.c         | 28 +++++++++++++++++++
 .../progs/cgroup_skb_direct_packet_access.c   | 15 ++++++++++
 2 files changed, 43 insertions(+)
 create mode 100644 tools/testing/selftests/bpf/prog_tests/cgroup_skb_direct_packet_access.c
 create mode 100644 tools/testing/selftests/bpf/progs/cgroup_skb_direct_packet_access.c

diff --git a/tools/testing/selftests/bpf/prog_tests/cgroup_skb_direct_packet_access.c b/tools/testing/selftests/bpf/prog_tests/cgroup_skb_direct_packet_access.c
new file mode 100644
index 0000000000000..e1a90c10db8c5
--- /dev/null
+++ b/tools/testing/selftests/bpf/prog_tests/cgroup_skb_direct_packet_access.c
@@ -0,0 +1,28 @@
+// SPDX-License-Identifier: GPL-2.0
+
+#include <test_progs.h>
+#include "cgroup_skb_direct_packet_access.skel.h"
+
+void test_cgroup_skb_prog_run_direct_packet_access(void)
+{
+	int err;
+	struct cgroup_skb_direct_packet_access *skel;
+	char test_skb[64] = {};
+
+	LIBBPF_OPTS(bpf_test_run_opts, topts,
+		.data_in = test_skb,
+		.data_size_in = sizeof(test_skb),
+	);
+
+	skel = cgroup_skb_direct_packet_access__open_and_load();
+	if (!ASSERT_OK_PTR(skel, "cgroup_skb_direct_packet_access__open_and_load"))
+		return;
+
+	err = bpf_prog_test_run_opts(bpf_program__fd(skel->progs.direct_packet_access), &topts);
+	ASSERT_OK(err, "bpf_prog_test_run_opts err");
+	ASSERT_EQ(topts.retval, 1, "retval");
+
+	ASSERT_NEQ(skel->bss->data_end, 0, "data_end");
+
+	cgroup_skb_direct_packet_access__destroy(skel);
+}
diff --git a/tools/testing/selftests/bpf/progs/cgroup_skb_direct_packet_access.c b/tools/testing/selftests/bpf/progs/cgroup_skb_direct_packet_access.c
new file mode 100644
index 0000000000000..e32b07d802bbf
--- /dev/null
+++ b/tools/testing/selftests/bpf/progs/cgroup_skb_direct_packet_access.c
@@ -0,0 +1,15 @@
+// SPDX-License-Identifier: GPL-2.0
+
+#include "vmlinux.h"
+#include <bpf/bpf_helpers.h>
+
+__u32 data_end;
+
+SEC("cgroup_skb/ingress")
+int direct_packet_access(struct __sk_buff *skb)
+{
+	data_end = skb->data_end;
+	return 1;
+}
+
+char _license[] SEC("license") = "GPL";
-- 
2.53.0



