Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797438084;
	b=GE0mnhMefliMW5CvZAMEVTfm5fhFO3WASHnvuTZRCH/9//WGda2MQ2MYwcu0Dh/3FbnF
	 sXGR35grBRIVmAy+zSzMX4BcTVJW6smpF+JWkLoL1uahcAS2OoijCIEqfebk+1Y4nxiDL
	 PU/2YvokPaMXpztxRPatHFVEJW9d9DN3vD94Eqd4Tt7wxLLX6bhNmZlGt+j3VDt3k/9E0
	 v8Wjy4f8AywxCUr8/eoX91NA5zdGkoQmK+jCQDq7W0rRSKElculOdt1GzI8MmgCH8fftE
	 ys9j33Ip7UeEWcu35ygr5ieMCBVvfntcW84GrDJszzRikt8wqwU+54mxMJAjYoDMKCA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797438084;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=kteyL5Vzsu9TjxF9D4gy6Senm75BUV25k4nTFNja2bM=;
	b=xHEqH/yI4mu4Rl35k07IVJVR7wELifHvhmodNHNWeOO7065u02Tfi5g8R9pwZKGALVZ3
	 Daz9yPbtys/V1Ei6DMeBOTi+JzvromiUzPygXbI1CEzOKTAaXbHXuq1Q2TKCT7ARpuyng
	 bCTwcrFldOO8LhYcvPswc4RCSYzmCD37dHj8RXtC47GmfMO0xqwarbgPXmhw0rKtsIH0k
	 qyNh1KkxN32isSvTKwIRdBminhcx8nGYUMo7EsK3RJ4Roho9gaUKxJ51MRHLb4NtyipIS
	 vKQxLfTyZzX7lcjVigHvDyCLiRJH6O76fVlB0q1ZwdvmM5WYcyCLMBUzW9X58gYnjxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=dyN0JxlV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31040606A31D;
	Wed, 16 Dec 2026 16:21:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=dyN0JxlV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7F49B1F01565;
	Wed, 16 Dec 2026 16:21:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797438084;
	bh=kteyL5Vzsu9TjxF9D4gy6Senm75BUV25k4nTFNja2bM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=dyN0JxlV+hjp1ZX9gqlOy+g3yAPyao6kfNWi6hkuF3ivGcv4MpoLIGneuVAwpL5ND
	 ZM8jzR9+FTz+tMb6z+97JuKbf5GZrFMfJE/y2RHfUS6UiYcuYQ44asBT+WN/Pdlc20
	 5SVhKofh3NbjAZ78UuaTKNsiG/XmDuz3E6vyWk3g=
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
Subject: [PATCH 6.18 215/986] perf intel-pt: Free the old snapshot reference array after growing it
Date: Wed, 16 Dec 2026 15:41:14 +0100
Message-ID: <20261216145334.615908025@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145329.350441726@linuxfoundation.org>
References: <20261216145329.350441726@linuxfoundation.org>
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
index add33cb5d1da8..d4b0dc8ce5d05 100644
--- a/tools/perf/arch/x86/util/intel-pt.c
+++ b/tools/perf/arch/x86/util/intel-pt.c
@@ -938,6 +938,7 @@ static int intel_pt_alloc_snapshot_refs(struct intel_pt_recording *ptr, int idx)
 
 	memcpy(refs, ptr->snapshot_refs, cnt * sz);
 
+	free(ptr->snapshot_refs);
 	ptr->snapshot_refs = refs;
 	ptr->snapshot_ref_cnt = new_cnt;
 
-- 
2.53.0



