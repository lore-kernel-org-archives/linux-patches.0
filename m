Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796912262;
	b=jFCjvYjwVHP7e4L2izKEtOoUPupAyyNiR6zw5eaHN+rlzNo3jewphSyb+pHlUH1Gf314
	 sLLx2fACumELKdpeccPnODG7RNSnPEtoVJbrslySOARdRJMIR3j12uVXeTZgTMcXm1HL6
	 V5tW/bFqqfZPd7RUtrFGyPddHaBQGkbHTAkmjtBi1gYYO4rUmHpEU+SbBD77pGyQtaFWC
	 QtruCbkpsdUQXDj6jKwB6gKhe63ywLXfJxd/QsWdQ6GnuLVLfl8DtZBjlPgMfM8ES/rDc
	 IDNwnBOK6/DFWjNmQvpve5wPFjPLIZQ0h5UXxS6t5EiLJIfkBsJV38ng7IUePCqkIIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796912262;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=/4nV53Uy7ai3pewvFzEdlilNSaYb4casXPUCIWKpOkA=;
	b=Gc+xjN2i0RBDDUIVX3czJCziLUpgnUYsTmtFiBjIH+xsD/RB2StTGIolBsm4FqWdf5zQ
	 Y6Vnmh9eIljZDL1+1KkvyWIFnVWahQg8/RB8uZJh8fHij+G2+GU7w8PWVq/dAzLGvrkW0
	 N4VFDCOb/G34PBS16f0ev3b33aNm7cAzwkbjFsQmaXtnu43qjWgh4PcbpIpU8W2S2lwP1
	 zSO72pnJ5snbC9O+8cD8BLJKdJwOjZxXjxT9obWoayC2b5xU2K+m+OPPqjLuZvXo5UhiB
	 B3L1tBJGV3N6ROOh4LiYRTifw4OxT2f2n/FMRVUBwgLAVh5TfoBjIbFUk8bVl+0Gdrw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=MgIxkZC0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5CD62606A31A;
	Thu, 10 Dec 2026 14:17:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=MgIxkZC0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AE43D1F0092B;
	Thu, 10 Dec 2026 14:17:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796912262;
	bh=/4nV53Uy7ai3pewvFzEdlilNSaYb4casXPUCIWKpOkA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=MgIxkZC0YKdo5Zwj66M8+5caJEWTdEjbr2BkasrL2az7acSo7YiSdy4cgMVXrR1kM
	 iep0BcoyKONWscK7UX1uTKN457cAX33jNQN71JHzUDHctEgrGGMM9BJlMwjwS370KY
	 hp7N21lakCxiL9rIgg+SZ3laR8H+ehuDZMsNsj8U=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Avi Weiss <thnkslprpt@gmail.com>,
	Alexei Starovoitov <ast@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 252/588] bpf: Clear invalid tail bits when populating a cpumask
Date: Thu, 10 Dec 2026 14:35:24 +0100
Message-ID: <20261210134038.563176285@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134031.977578958@linuxfoundation.org>
References: <20261210134031.977578958@linuxfoundation.org>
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

From: Avi Weiss <thnkslprpt@gmail.com>

[ Upstream commit 12e84ae1e0bd1f221eb804ecfa2a1e2105270015 ]

bpf_cpumask_populate() uses bitmap_copy(), which copies the full last
word without clearing source bits above nr_cpu_ids. Those bits do not
represent valid CPUs, but cpumask operations that scan a whole word
can still observe them.

With CONFIG_NR_CPUS=64 and four possible CPUs, populating a bitmap
filled with 0xaa makes bpf_cpumask_weight() return 32 instead of 2.

Use bitmap_copy_clear_tail() to mask off the unused bits in the last
copied word.

Fixes: 950ad93df2fc ("bpf: add kfunc for populating cpumask bits")
Signed-off-by: Avi Weiss <thnkslprpt@gmail.com>
Signed-off-by: Alexei Starovoitov <ast@kernel.org>
Link: https://patch.msgid.link/cdb1367b32ba590c822461688e96660b1ce2d035.1794724099.git.thnkslprpt@gmail.com
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 kernel/bpf/cpumask.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/kernel/bpf/cpumask.c b/kernel/bpf/cpumask.c
index 341f80bb72ff2..042793d350b05 100644
--- a/kernel/bpf/cpumask.c
+++ b/kernel/bpf/cpumask.c
@@ -467,7 +467,7 @@ __bpf_kfunc int bpf_cpumask_populate(struct bpf_cpumask *cpumask, void *src, siz
 		!IS_ALIGNED(source, sizeof(long)))
 		return -EINVAL;
 
-	bitmap_copy(cpumask_bits(&cpumask->cpumask), src, nr_cpu_ids);
+	bitmap_copy_clear_tail(cpumask_bits(&cpumask->cpumask), src, nr_cpu_ids);
 
 	return 0;
 }
-- 
2.53.0



