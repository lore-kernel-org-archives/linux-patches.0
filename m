Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796917760;
	b=CAUD86lxNqpm4Rtq9t1xCcENo5u6mTYG5ofMtPREieS0JgzOrYO84nakTzZYgqGkt/KG
	 Uo48HG4Art7kdP7Mf7BUtRkGe6L5Ta4SP0X6SINRsdtfEJ1cVHzTfJhogtPVGfbz45hFA
	 U6P09HP01Vdn6rjsgIz0AwREYrAO2jH+aCrVnUxJwF5MVq7HTwiU44xbgTcZHUT6H24HY
	 fbjr6Tbt3O8Dv6hr3aF6DysxkDeidutSRDVwj1nWIlmdQfUNbB7ak+LNCoROQf2YuSSmZ
	 2qF+BXbemY0JK+SRt2/F1mNjPvW8kenR7excuC7gBJPTA7WJGjAX7I3clZjxzogPlHw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796917760;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=+we/iwSJ7lOMDdBz1oiARMaBzb1jp143VDr4+UCFUqU=;
	b=Y9n9C4vmQ8LEVmjOYLVqGfImTJXhzwWzkBBE3vsR4u2mUJ69e/8vnfhla6/Kfsup2NiW
	 Qf875tnJcfDuCS7HfwuOqPLdTtmysRHZegYT7SroFfvDK/5JbF9JeRAJ1eb9caCRQ+zuF
	 D9eoRFRxyjws/ZvJh1kWqKWNwdUz/PH3k/g3+EtB20F8moDKGmRtvcmHqxsa1vY6U9r3X
	 mEQ97XJx2cbuN/bNU9/EiZgCcGTe/8sPk2Kt8h83SI53AdKHNRadcXj2bDI2LIk3bykDC
	 LUgDgNVd1tFkZskgNBbblDX8ZZKwZrv1udalPcBhR+raOQU8eywDulSe7WuJEcw4R+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=donz4jN3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D69FA606A31A;
	Thu, 10 Dec 2026 15:49:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=donz4jN3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 32E841F00936;
	Thu, 10 Dec 2026 15:49:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796917760;
	bh=+we/iwSJ7lOMDdBz1oiARMaBzb1jp143VDr4+UCFUqU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=donz4jN3BfIs9uKmZgp59GJG3mOQc1CdKQKPFMptuidSJ25Z9oLIlhhzygcaZzP/F
	 zJf5PdH2cJuoJ95FEXc9DP/LDDtUfJe8/jEvoVk8oru+H6z5xoPQLSyDwSLlLPuh+a
	 YuK3QYy6jDXX+vhejLMGXcv1f+FRV25Cep/GcDxY=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Alexei Starovoitov <ast@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 343/443] bpf: Require CAP_PERFMON to read pinned maps with special fields
Date: Thu, 10 Dec 2026 14:39:06 +0100
Message-ID: <20261210134029.218791508@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134019.829754986@linuxfoundation.org>
References: <20261210134019.829754986@linuxfoundation.org>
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

From: Alexei Starovoitov <ast@kernel.org>

[ Upstream commit 398557b30b9cd673a762d284c714b5c6b2769fbe ]

A read of a pinned map prints values as they are in memory. bpf_timer,
bpf_wq, bpf_list_head and bpf_rb_root are arrays of u64 for BTF and have
addresses. Refuse open() of the file. BPF_OBJ_GET works as before.

Fixes: b00628b1c7d5 ("bpf: Introduce bpf timers.")
Signed-off-by: Alexei Starovoitov <ast@kernel.org>
Link: https://patch.msgid.link/20261125032938.670542-32-alexei.starovoitov@gmail.com
[ sashal: Replaced the btf_record_has_field() check with map_value_has_timer(map) || map_value_has_kptrs(map). ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 kernel/bpf/inode.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/kernel/bpf/inode.c b/kernel/bpf/inode.c
index 924d858b7224b..07680f0c2b10d 100644
--- a/kernel/bpf/inode.c
+++ b/kernel/bpf/inode.c
@@ -278,6 +278,11 @@ static int bpffs_map_open(struct inode *inode, struct file *file)
 	struct seq_file *m;
 	int err;
 
+	/* Special fields are printed as they are. Most have addresses. */
+	if ((map_value_has_timer(map) || map_value_has_kptrs(map)) &&
+	    !perfmon_capable())
+		return -EPERM;
+
 	iter = map_iter_alloc(map);
 	if (!iter)
 		return -ENOMEM;
-- 
2.53.0



