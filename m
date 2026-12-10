Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796910912;
	b=2wzUtiZ3X5D355Hzz8NDOHPn8aEZwGZckOcAsuiWlI2oX8El6DS22V6hj147u84PioP0
	 Ma8rPa5TE6BtzZbbLYxshr3/j13dIumDQn8XwZobQJLtevQRP92CbBpeWM1GVH+GbiKCC
	 x7TXmf3S9/Y1b9x0ECecSKXmlEj0HQQanBEjh47JmyXXz5j8qkxeKIKT5XspUBMX6g57x
	 +fxVEjHiZ0eEZqZVfM23NlwHdKkmqxLmuSRSsfUJyxENSkjMeT95ITJcUqkK9xpvYoqSF
	 QUKfPLfyjluxmBqDb4QUDkxzPKNVZ/La4jzHYm/F1Sg9nAz7YoYHLS74wbGTaFNmHOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796910912;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=1lDjMScH+hXPthAY9e5Qwcpr1H7QyZMrQcutwTzH7TE=;
	b=ZKMqafJTEmskQ1CpJByVcwWmuMiujIHbmVDHCKju/RHLSm7r7Wz0kFxQv21IgM12ehQv
	 nDubeS+ctvzMQ4+84P+sLCRNZ0O8SXZKrFWTpXKl7rZZj14NJXqlECfhd7PszTmTOdnve
	 uLRupzmakCPMsYSiuaSkW9AC/OuXm4Iu3kIg8i5mJA460KNzvm/Z8gN14t0d3WZsPFhX7
	 LZHYpItuFEQCzPs4i3xD0/wtDyO7TA7UYBN0D6/yHh66HfT66b54xMYwFHs2QN2EQN6eZ
	 tNz7rQ2L85AGX4GABuuMJQEW/R38O9NOqpMPIN0DA3oDeMQzYcxVS8vfgk5XrDKd3JQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=u6HXek6I;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1658606A31A;
	Thu, 10 Dec 2026 13:55:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=u6HXek6I
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1F1781F0092B;
	Thu, 10 Dec 2026 13:55:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796910912;
	bh=1lDjMScH+hXPthAY9e5Qwcpr1H7QyZMrQcutwTzH7TE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=u6HXek6IqI+Rre8liru3ozKfF3bq5XFuQ98rX3hxRElKDRJRppuKCSI91o231OImL
	 6whe1ugRvoxwkjFD0frDn8Ks8VNmiQrPKFf4EWO0uqsVVNQwDmugFOydTW1lDYMp3C
	 t7BSwx70jWDodvSG86JWbNrqasFr96Bkk2VcbyX8=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Avi Weiss <thnkslprpt@gmail.com>,
	Alexei Starovoitov <ast@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 279/509] bpf: Clear invalid tail bits when populating a cpumask
Date: Thu, 10 Dec 2026 14:37:06 +0100
Message-ID: <20261210134030.742909333@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134023.226654407@linuxfoundation.org>
References: <20261210134023.226654407@linuxfoundation.org>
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
index 1336a4efa7553..203f93077a0c3 100644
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



