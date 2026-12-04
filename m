Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796381372;
	b=isHfQl4KSDBi41vfVfDh6awkF9xPlz4fcNLWEfKIkkl8WSTEnv3IICFQUJQucrsewSO8
	 Bn9oo5CXP5X6NrM+6PmHazJe3jXmfR1AXLylQMdYvzZ77K4DRyMTvyc/Wzgpf49t1iPcG
	 +nOLqk3XO4jK32eQ4NdISVs45TvG1nWH78a6V7LtuvWLpOc/rAZnVbQGyCKX7CUvuxXY8
	 q8cO6AkVIKa3QE6F/FDU2E2vLjbSPcyTQbTlAZruCOf+pO5AOzDtXfVpFqOKB09Ni+e4N
	 sL41Dj/Cx5Ouswn2a6rolbTsptjHzDQYAio4xyC3nxq4YZ2/62XAe6lt2lF+FzWlUjg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796381372;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=bzU5Na03EwHT4JDReslJjsJnwJH51kOr/WbKEPqQ9Lg=;
	b=HouJtSGDZ27DjoNHAUb1o2LF1kItpaCNCDgL/TG1Mq60otCBW0dIdIcvhVb2bPJkuP74
	 bUYyTT/R9lanCgLfKuETtEtIINRvWl9vldfrnKdqauUHXSawNwizbSn1H/FLvTHokTaiQ
	 mqGz5bOjI3EZJRX/ExqPqS+T9V1TEGqWGm1LBxUNNJijSX7vKPeNiXwIJtWRxBHM+5Yb+
	 rLK/JYLHgNwCMlA2Ttsr4DSq11/qw3SujK41Qu9O4Or/l9cC/T/M6VCab947wi5DxZkIj
	 c+e/EGUM+hKRcSfpf34d95LoA17zc/t4TB/V4gLeHoG7+zTbQFiezi+k8TUl14vUTUg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=oahEx2ps;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60D89606A32D;
	Fri,  4 Dec 2026 10:49:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=oahEx2ps
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 857EB1F000CE;
	Fri,  4 Dec 2026 10:49:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796381372;
	bh=bzU5Na03EwHT4JDReslJjsJnwJH51kOr/WbKEPqQ9Lg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=oahEx2pssjD4HNV7Ndhn5WVx/Wy67AUA89lLRMv3QIVJ5jOQxMrc0E1pyG3HfE8kj
	 mEjtPBQqqJ0a9RKgFAQzpYrS/6KY2Jm/RQppeAv1xTVAq/HYTNf8n3k0jqRJxUvD9u
	 hRjlboIdt1UVlY4Y3Ic67YTW6u+6iEjwFrBb0pr0=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Jaewon Jung <jaewon8868@gmail.com>,
	Steven Rostedt <rostedt@goodmis.org>
Subject: [PATCH 7.3 676/742] tracing: Avoid undefined shifts for zero histogram map size
Date: Fri,  4 Dec 2026 19:09:00 +0900
Message-ID: <20261204100653.020727428@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100635.034361255@linuxfoundation.org>
References: <20261204100635.034361255@linuxfoundation.org>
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

From: Jaewon Jung <jaewon8868@gmail.com>

commit cae7fb0d853eff05c70b08ef9e7ecb18867f8945 upstream.

Reject size=0 before calling roundup_pow_of_two().

include/linux/log2.h documents roundup_pow_of_two() as:

  - the result is undefined when n == 0

With CONFIG_UBSAN_SHIFT=y, a size=0 histogram trigger reports:

  UBSAN: shift-out-of-bounds in include/linux/log2.h
  shift exponent 64 is too large for 64-bit type 'long unsigned int'

Tested on x86_64 QEMU: size=0 is rejected without UBSAN warnings,
and the histogram modifier and parser tests pass.

Fixes: 7ef224d1d0e3 ("tracing: Add 'hist' event trigger command")
Cc: stable@vger.kernel.org
Link: https://patch.msgid.link/20261028074610.2212374-1-jaewon8868@gmail.com
Signed-off-by: Jaewon Jung <jaewon8868@gmail.com>
Signed-off-by: Steven Rostedt <rostedt@goodmis.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 kernel/trace/trace_events_hist.c |    5 +++++
 1 file changed, 5 insertions(+)

--- a/kernel/trace/trace_events_hist.c
+++ b/kernel/trace/trace_events_hist.c
@@ -1430,6 +1430,11 @@ static int parse_map_size(char *str)
 	if (ret)
 		goto out;
 
+	if (!size) {
+		ret = -EINVAL;
+		goto out;
+	}
+
 	map_bits = ilog2(roundup_pow_of_two(size));
 	if (map_bits < TRACING_MAP_BITS_MIN ||
 	    map_bits > TRACING_MAP_BITS_MAX)


