Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797442851;
	b=zmJyUUIm3ohKf7A2NDlC5Y6+cVndCESTYDL8jjBDv/PCzJ/OCneRTHcXmlyHgi7ViiSv
	 JFQS3zRIH55vTMPZ/Xq72YyrYjHGLgWAUVHk9mInYYmw4sETHccmpFzHk0fQ6TlnGWDAN
	 I6zzTCBVxevPgzBHz1ROGxaMWx6pDsyG+WWSQ4m41Fy6nAxHRPYpBZ9Jsw+sP1SWaVMHl
	 KHd6J3FK+5k5v6WVF5MyqEDZhAYEs2zONxM1Rc/6wnW3L2o1M0ZssQNiZS0CPXQy+BwhT
	 vHUTbKMxu+hVzLiHBpIsnSFEOi/RnUgLvnZy52XOQkU8FkqtecsByjYMcVzLBAIIUsw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797442851;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=14Bsr8sUzMVAtWEN5+3VmUoL/5rwk0uyJLTIM+JIzAc=;
	b=rBfNjBj7hIEWg0UNWSJ8dTvX+YXnV2ZOnT+ddDS6f/FjPyd6Ng1BbhCjpF1Z9jtHtPCy
	 /CJhwySyMuu64v68zRnuvB4lGSILrPZdy86P5YDxrGkl2ixz8ucMlskmcBmhkgmu4zoE5
	 dJSM/owkUrd2Gona6C0Hklfd4HeLGbIR09mkLF2QTlIz3tFFJDqxtUJ1rKT0yT/y6re2o
	 ZZvKemxmLEHLhcEpa760ZafcUHOHML0xFv3oiNCHCl4E9QVIsYF3N1nQn48CE/N4KpbZm
	 BTTTYNVoIE9Zx9RXOTlpl98pDSeCBlDihshoT0ZQkl71cPVM3gFow6/d3zNZD6/Lzmw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=IZrsXZ9U;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93739606A320;
	Wed, 16 Dec 2026 17:40:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=IZrsXZ9U
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EF69D1F0156E;
	Wed, 16 Dec 2026 17:40:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797442851;
	bh=14Bsr8sUzMVAtWEN5+3VmUoL/5rwk0uyJLTIM+JIzAc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=IZrsXZ9U/7CTrylojw8C2wj1dkex42gjlR3TG6jBIBiG57iNfjjW7oYH2341BcTS6
	 TipEZQu1Rc7E4hAS/Qty9mgXy81+zVXqdnBDa9nKAhoDIbyypAzsMfO1vEu2MRgvVk
	 ZzzHXGY1Wz5psnpHCHuvHUAaZUE8a1wjGQM6R4n0=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Adrian Hunter <adrian.hunter@intel.com>,
	Li RongQing <lirongqing@baidu.com>,
	Alexander Shishkin <alexander.shishkin@linux.intel.com>,
	Ian Rogers <irogers@google.com>,
	Ingo Molnar <mingo@redhat.com>,
	James Clark <james.clark@linaro.org>,
	Jiri Olsa <jolsa@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	Namhyung Kim <namhyung@kernel.org>,
	Peter Zijlstra <peterz@infradead.org>,
	Arnaldo Carvalho de Melo <acme@redhat.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 183/631] perf intel-pt: Free the old snapshot reference array after growing it
Date: Wed, 16 Dec 2026 15:45:59 +0100
Message-ID: <20261216145259.013716176@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145253.832805489@linuxfoundation.org>
References: <20261216145253.832805489@linuxfoundation.org>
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

From: Li RongQing <lirongqing@baidu.com>

[ Upstream commit a583680672ad8a3c010cfed0218042db0ffe336d ]

Growing snapshot_refs allocates a new array and copies the old entries,
then overwrites the only pointer to the old array. Snapshot recording
with more than sixteen AUX mappings leaks that allocation on expansion.

Free the old array after copying its entries. The reference buffers are
still owned by the entries copied into the replacement array.

Fixes: 90e457f7be087005 ("perf tools: Add Intel PT support")
Reviewed-by: Adrian Hunter <adrian.hunter@intel.com>
Signed-off-by: Li RongQing <lirongqing@baidu.com>
Cc: Adrian Hunter <adrian.hunter@intel.com>
Cc: Alexander Shishkin <alexander.shishkin@linux.intel.com>
Cc: Ian Rogers <irogers@google.com>
Cc: Ingo Molnar <mingo@redhat.com>
Cc: James Clark <james.clark@linaro.org>
Cc: Jiri Olsa <jolsa@kernel.org>
Cc: Mark Rutland <mark.rutland@arm.com>
Cc: Namhyung Kim <namhyung@kernel.org>
Cc: Peter Zijlstra <peterz@infradead.org>
Signed-off-by: Arnaldo Carvalho de Melo <acme@redhat.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 tools/perf/arch/x86/util/intel-pt.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/tools/perf/arch/x86/util/intel-pt.c b/tools/perf/arch/x86/util/intel-pt.c
index aaa2c641e7871..33ffd4922d7c3 100644
--- a/tools/perf/arch/x86/util/intel-pt.c
+++ b/tools/perf/arch/x86/util/intel-pt.c
@@ -943,6 +943,7 @@ static int intel_pt_alloc_snapshot_refs(struct intel_pt_recording *ptr, int idx)
 
 	memcpy(refs, ptr->snapshot_refs, cnt * sz);
 
+	free(ptr->snapshot_refs);
 	ptr->snapshot_refs = refs;
 	ptr->snapshot_ref_cnt = new_cnt;
 
-- 
2.53.0



