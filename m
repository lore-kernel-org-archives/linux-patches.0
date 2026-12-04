Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796382120;
	b=Nqs0EoGye5+bDw3QBLhfMU2P0VnqvLnamQ9Lh3dt1ZfvZ4CsVbiJMSIXYabLXhcRoUzK
	 GhhyFj2o+3jtchBnKg2EbVQGNeDUwuIER3tUTEbJZM4iTXyYLA6iOy/XPScBmIYw4sO3c
	 s58hW5B0w0+oJaCMj2IzZ7GbNB6Hq0B58keULh0GmvqpL6o2n09FmAMds5nYSbWqVxNpG
	 y3fUvcCzPOem5vpAf9J/ZtpWW/QUslnDOMxFseQwMCYkad8KtZg+9AIUiOfj8A34RImy2
	 btAcrxd0JimWm/NrSzxD+qhTSPIzQ3Mz11f3cdQ44eH41XzSV/tSxLFIIOar96hRdGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796382120;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=iqPCfWnykXWN9wa+TyvOls/AJxyb3ymYEDGKRKJEzTs=;
	b=X7vyoYZRh8iUZaA0Lv4Z3AgZv7zLHzaSX018r3z5BGZ0/z9Ny0ncLSx/bQREc02URA5W
	 y1whp8axr2mJjByIJ18DHrMvZ/MGTYXotZtg3IPWMNPudqootUGjBm7nlmuQGPwLVlrqs
	 ZYZa35UIAbwDCSzDG6IFBLxc6GIh6AWmH3xCJ4CqEYgvPUtNSwH327zwzOX6eHjbYFPDJ
	 AHqr4BTjLWfrNL63R+cvqeghQG2jcZrN+oFwWc8iAcLP+f0U7m+68AS0kondwWoGAZj28
	 md1hjk9TCJfxzJ4S7G1DddFfOYEsVhtCh30zrb7WtBA9t/NTi8baKouija6qc5ijQaA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="GlqZ3os/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63D0C606A32D;
	Fri,  4 Dec 2026 11:02:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=GlqZ3os/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CA6D51F000C2;
	Fri,  4 Dec 2026 11:01:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796382120;
	bh=iqPCfWnykXWN9wa+TyvOls/AJxyb3ymYEDGKRKJEzTs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=GlqZ3os/r+RnEVDdXYF0X1LSNlSJ48anUxz6uvsWMo3ypFF3NsCNV3G0H7Yr0iis3
	 Tvq6qUznrolXjgETt3pOs7G+BPzVC0B9xrjRazne+WWJs5D2jnV7Wt7l9RfvTO7We/
	 NhlusMNFd4/NU3Y4B6YWM525vIfTowLkHWuNH33A=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Alexei Starovoitov <ast@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 315/703] bpf: Require CAP_PERFMON to read pinned maps with special fields
Date: Fri,  4 Dec 2026 19:03:34 +0900
Message-ID: <20261204100636.159969826@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100627.522266145@linuxfoundation.org>
References: <20261204100627.522266145@linuxfoundation.org>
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

From: Alexei Starovoitov <ast@kernel.org>

[ Upstream commit 398557b30b9cd673a762d284c714b5c6b2769fbe ]

A read of a pinned map prints values as they are in memory. bpf_timer,
bpf_wq, bpf_list_head and bpf_rb_root are arrays of u64 for BTF and have
addresses. Refuse open() of the file. BPF_OBJ_GET works as before.

Fixes: b00628b1c7d5 ("bpf: Introduce bpf timers.")
Signed-off-by: Alexei Starovoitov <ast@kernel.org>
Link: https://patch.msgid.link/20261125032938.670542-32-alexei.starovoitov@gmail.com
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 kernel/bpf/inode.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/kernel/bpf/inode.c b/kernel/bpf/inode.c
index 795af4a1c436f..66eae300c4d08 100644
--- a/kernel/bpf/inode.c
+++ b/kernel/bpf/inode.c
@@ -276,6 +276,11 @@ static int bpffs_map_open(struct inode *inode, struct file *file)
 	struct seq_file *m;
 	int err;
 
+	/* Special fields are printed as they are. Most have addresses. */
+	if (btf_record_has_field(map->record, ~(BPF_SPIN_LOCK | BPF_RES_SPIN_LOCK)) &&
+	    !perfmon_capable())
+		return -EPERM;
+
 	iter = map_iter_alloc(map);
 	if (!iter)
 		return -ENOMEM;
-- 
2.53.0



