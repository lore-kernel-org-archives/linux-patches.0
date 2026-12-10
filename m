Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796917360;
	b=tpbs+4l8232NnnWnAUgIBE10geYlXzyUqEnw4G4fhe1u1x508yBUCfdntyn+JCTaFDgC
	 F+NfkZ11d46n2pBJdHomsi0eGuIi07DPfgjuoeL816GMEYNReLOj2psZ/JhmIf+ZVHIUf
	 gSZdbqoKDbEbplURSRZKwcrt4EKau59mPP0xqV7nOSxVkVVLGzHxo4gOXKSl5ik/nbRLQ
	 xjBCa0srMessgncwEXRtSg4McVD9uviGAmthKDzlsGP3GrUk7hhokpeTx9HGa/1O1z8nv
	 58P+35qXbuiKyb+a+XuIXTvXqSAkrz4YMeZU7T5tvHeNA37pCRaCM04s3J5QKNta5AQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796917360;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=D8+o1LXnrRcWvaHL2SIIL9nX5KFt+h2kH0Wf72cPMOw=;
	b=rDo2ZHIzGoyWAKzPmyKd5rjjhLKBZs2jmTGy5sEg56Z8Tt048sFK7DrfAvRlBM/hqNij
	 L83fROl1Ds54sAFEl9F6kysGH2Wi9ioPK0UzhCfK2pVwmKdGsrbwpQnfju+wn+4UboPdP
	 bSbDRsX8B+Ifin4ujji0ENzVgX7fRdd4rkc+xjmWprW/x8MKPE2fzjyDePu2XRxucggAU
	 UXnPelzg49gFgEFhHlINWU0jaq5JMCx/mkU63rz7lxTLlUgyRhGgMeW1thW9oW8g6ys1R
	 vqgoUGHxb+bJEqBOH+Z9cpVfPxS7JQ7b6BCxMDDRTUdgzlqmfIhcM4oyP3gQVn+JSkg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ERq+R3o0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 135DD606A32D;
	Thu, 10 Dec 2026 15:42:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ERq+R3o0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 67A3A1F00936;
	Thu, 10 Dec 2026 15:42:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796917359;
	bh=D8+o1LXnrRcWvaHL2SIIL9nX5KFt+h2kH0Wf72cPMOw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ERq+R3o0BIo5mpqNCZ1PmgAL5vY5ocFkBXcaKqFRbm5hMHrD/6GOOH/JJqNXs1y0e
	 WfU63CzGjKiasDex5XqtNvqW94nZ1uoZJWmz1yiO2J0qV0JU8RDxcKfx3jkw4h8D1G
	 TQ+2I0T9LJD+ctQMNPtNHTbT/jxerrUpshu9VQwI=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Alexei Starovoitov <ast@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 203/443] bpf: Clamp the trace length before the skip test in stackid_init()
Date: Thu, 10 Dec 2026 14:36:46 +0100
Message-ID: <20261210134025.531477897@linuxfoundation.org>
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

[ Upstream commit a08ba2ab79dffd92c32d3f2dadfc7eba03625a2b ]

stackid_init() gives a bucket of the stack map
min(trace_nr - skip, max_depth - skip) trace entries. Here max_depth is the
size of a bucket plus skip, but at most perf_event_max_stack. Context
markers can make trace_nr larger than that, so the skip test can pass when
max_depth < skip. Then 'max_depth - skip' wraps, and the kernel can write
after the bucket.

Clamp trace_nr to max_depth before the skip test, as __bpf_get_stack_pe()
does. The result changes only when skip >= max_depth. Then it is -EFAULT.
Until now skip == max_depth could give the id of an empty trace.

get_perf_callchain() releases the trace, so an NMI can change trace->nr.
Use READ_ONCE() in bpf_get_stackid(), so the compiler reads it one time.

Fixes: 23f852daa4ba ("bpf: Fix stackmap overflow check in __bpf_get_stackid()")
Signed-off-by: Alexei Starovoitov <ast@kernel.org>
Link: https://patch.msgid.link/20261101190535.1454146-3-alexei.starovoitov@gmail.com
[ sashal: Applied the clamp-before-skip change inline in __bpf_get_stackid() because stackid_init() and stack_map_calculate_max_depth() don't exist here, with READ_ONCE() folded into the clamp. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 kernel/bpf/stackmap.c | 12 +++++++-----
 1 file changed, 7 insertions(+), 5 deletions(-)

diff --git a/kernel/bpf/stackmap.c b/kernel/bpf/stackmap.c
index 3de70a1578ca1..1568b05ca8b1a 100644
--- a/kernel/bpf/stackmap.c
+++ b/kernel/bpf/stackmap.c
@@ -229,14 +229,16 @@ static long __bpf_get_stackid(struct bpf_map *map,
 	u64 *ips;
 	bool hash_matches;
 
-	if (trace->nr <= skip)
-		/* skipping more than usable stack trace */
-		return -EFAULT;
-
 	max_depth = map->value_size / stack_map_data_size(map) + skip;
 	if (max_depth > sysctl_perf_event_max_stack)
 		max_depth = sysctl_perf_event_max_stack;
-	trace_nr = min_t(u32, trace->nr - skip, max_depth - skip);
+	/* the entry is released already, an NMI can change trace->nr */
+	trace_nr = min_t(u32, READ_ONCE(trace->nr), max_depth);
+	if (trace_nr <= skip)
+		/* skipping more than usable stack trace */
+		return -EFAULT;
+
+	trace_nr -= skip;
 	trace_len = trace_nr * sizeof(u64);
 	ips = trace->ip + skip;
 	hash = jhash2((u32 *)ips, trace_len / sizeof(u32), 0);
-- 
2.53.0



