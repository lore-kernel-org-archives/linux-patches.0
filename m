Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797444609;
	b=4Sm0MLaUYTud4f6ZMPqlA2hG0aKgzaJCk/uO20IwLrgWxh1Ette1OnSmpXJvCZTT13Ci
	 fLXmCrR/3+NrcaYcu+M+f6ECMXCqJEQ6eHNMTUDENbAzl8YLbbBthTvWll0+ReJZdSlfX
	 hKpKRyZKq7pkwe/zDQ8RJ4+KAy7ZI0DUajJmkMr20Y91AkIKIRkV90F5KFdQbw4ZHme1q
	 OKeo//6r8kW0kaOt1eUwa+ytEZHqrqgK4UcsDfxIuqTYV4F5ec7Z3T0IY8suF3SD4bI5n
	 aTOzVpqYb0FJH7dfUan9MTNAoGfZjoDiyqwL1c+fdE9ZyG7IBFWNF0BKuTqFUxGy4Gg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797444609;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=upl4JsPNMQPXGrTMkuYWMIuI/ruUIUPvIt+l7fjoomc=;
	b=MadRT2pfSfRE2j94N0BIs1dQoECk2vqv+FhN59iaAGEHVGyGdMlOfvGfaIgFUJb8PK3L
	 yL70oAMHNSkEynUPlGXMuvsHyJa8KB/ZFiLO4vU5Gaf8FKHteV/lBsLL2KLZ1RKHCBBz6
	 D4fvAjqgj1F5c+5n9lW2Wl84ELoMIyv9eHCAhKwfp+5MsjCnMyZlDfksta31zWNy2p7M1
	 kP7qFyGe3C2r4xMQCfmxXNtouj+e8kCJufF8yq1uavDzDMtvwvbcxGdmmq8DS8vwttz74
	 M6mUvOJuHA+deMNuJSJBuA3JezEXfXmVUtppGFL510Re09GT9NMpsNI4bCJJieDDhug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=BSVg59j2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E151606A69A;
	Wed, 16 Dec 2026 18:10:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=BSVg59j2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D91801F00936;
	Wed, 16 Dec 2026 18:10:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797444609;
	bh=upl4JsPNMQPXGrTMkuYWMIuI/ruUIUPvIt+l7fjoomc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=BSVg59j2/7ttuCw8JAO9lcSL/XoacSp5NRrki0nCSDwaynq3yTBZpiDfdPug/yQVz
	 ljG6uS5X92Q9Y/cQQevk1h9aaird4TH99n2Et82twUfmpfPWNB+uFRvnbLhjrSeqAE
	 9RHFAjoi/Z6XvcJtn/be0YQuindYfMwZpPrpiABU=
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
Subject: [PATCH 6.1 170/540] perf intel-pt: Free the old snapshot reference array after growing it
Date: Wed, 16 Dec 2026 15:47:07 +0100
Message-ID: <20261216145250.859251048@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145245.998752809@linuxfoundation.org>
References: <20261216145245.998752809@linuxfoundation.org>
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
index 9daec588103bc..bb29c87eeb13b 100644
--- a/tools/perf/arch/x86/util/intel-pt.c
+++ b/tools/perf/arch/x86/util/intel-pt.c
@@ -956,6 +956,7 @@ static int intel_pt_alloc_snapshot_refs(struct intel_pt_recording *ptr, int idx)
 
 	memcpy(refs, ptr->snapshot_refs, cnt * sz);
 
+	free(ptr->snapshot_refs);
 	ptr->snapshot_refs = refs;
 	ptr->snapshot_ref_cnt = new_cnt;
 
-- 
2.53.0



