Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796916454;
	b=wLnipicMfLu3HklYB5Hix2EEgCFiJlnv+IquBXqIYrmdFvTX1cnJDC8Kwt2qWyLFbXP1
	 GssnGht38vuwQuLTSFm91dCJtj/H6soEtcPNCdSeJec98fcCA3qkN5Jy44mywwhst2VKt
	 yDrymVp70yoCfaTN9BDY38MWRavHVLwXhTQLFo8+afVz5MyCDxWW9F2iLeyEI8mqh1sKV
	 vGlj6q5at5YYALTIv4GiJIqu4DUQZ0NKhW5UDU3ODla6wZj4WKbuE37XaCJ6Zxf0+5HLi
	 WfQmWEF2YkgF4o6ebd+4x3JwCrqd7Ucy4aU9L/A3tz1E1hNPd+8k7I37K9RCsboz0bw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796916454;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=9GjF2O8QiLmoMuefB3wbXflh+DW5ovBADJWjxuseiUk=;
	b=YsdyksnA8R/tRpPxmc7AI/Dnap83sN7l7UHT0EzijWogDgtKzp1QC+oCxxRhxSPZrVyb
	 3SbZsNZSMcr9tC6WISJFFl5IHsNItmA7Hozj8XATKq+lzagwE65RfCdZpeUtTdCUiavBu
	 F4C74jYMz4fNJr9IHlo27YJCzGDdfCIq/dRWoRyALrUnXj1OqfPyj4dhnUD5XwArlwHpM
	 WBTj79VhA0L7vuKQfwB7S/HCPiIP2dFVqcspSKu42tNlVvsSaV+wNdY8Z/ZrXuTM1ZFTz
	 KbSiLQsM5MOP0mU1zV1H0djlnbpBrhP5hYtpbJufmeTnZaRxBC96Whb7XKFB9nIFoKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=cQmOwhGi;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79344606A31D;
	Thu, 10 Dec 2026 15:27:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=cQmOwhGi
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AE2ED1F00936;
	Thu, 10 Dec 2026 15:27:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796916454;
	bh=9GjF2O8QiLmoMuefB3wbXflh+DW5ovBADJWjxuseiUk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=cQmOwhGiKg5pBDZwuhP2j0aqRENrZDqe+mdEI8mQ0TpkPRLl0Md+tHNdSOa1v8s8e
	 6hkXjpDQTK3l8ydck8FvMlXtT5EgAkg/kCuB0MRrKJgmhtG+i7HJsWY8qrb8Qja4R1
	 IRx4S75GmGT7XCuWotHA7wdssX4yAL48pHk9uWSY=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Alexei Starovoitov <ast@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 380/502] bpf: Require CAP_PERFMON to read pinned maps with special fields
Date: Thu, 10 Dec 2026 14:38:48 +0100
Message-ID: <20261210134033.240345294@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134023.102649807@linuxfoundation.org>
References: <20261210134023.102649807@linuxfoundation.org>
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

From: Alexei Starovoitov <ast@kernel.org>

[ Upstream commit 398557b30b9cd673a762d284c714b5c6b2769fbe ]

A read of a pinned map prints values as they are in memory. bpf_timer,
bpf_wq, bpf_list_head and bpf_rb_root are arrays of u64 for BTF and have
addresses. Refuse open() of the file. BPF_OBJ_GET works as before.

Fixes: b00628b1c7d5 ("bpf: Introduce bpf timers.")
Signed-off-by: Alexei Starovoitov <ast@kernel.org>
Link: https://patch.msgid.link/20261125032938.670542-32-alexei.starovoitov@gmail.com
[ sashal: Used ~BPF_SPIN_LOCK as the field mask because BPF_RES_SPIN_LOCK is undefined. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 kernel/bpf/inode.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/kernel/bpf/inode.c b/kernel/bpf/inode.c
index 99ec74325175c..15a31ceebac83 100644
--- a/kernel/bpf/inode.c
+++ b/kernel/bpf/inode.c
@@ -276,6 +276,11 @@ static int bpffs_map_open(struct inode *inode, struct file *file)
 	struct seq_file *m;
 	int err;
 
+	/* Special fields are printed as they are. Most have addresses. */
+	if (btf_record_has_field(map->record, ~BPF_SPIN_LOCK) &&
+	    !perfmon_capable())
+		return -EPERM;
+
 	iter = map_iter_alloc(map);
 	if (!iter)
 		return -ENOMEM;
-- 
2.53.0



