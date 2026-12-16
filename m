Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797433499;
	b=EXj+uihUMDrr4Mnbdfx625bMJSU/TYR/BkiSHGFdJ4zbCIBdCXXohwGdw9s3ko0mHa7C
	 oL9hBjzD6m+sNdJTFYPArFY9uXQ5Oow2NeDt8nfaFKUi335C+nKYkVNV1Q7kx2HY/uGx0
	 FMikBclyl4aAvKphdCRkcWmphJqtcO/inb1EL4buODnA4SCBlKvMxXt5bRTtDlw8d/Uqr
	 3imutZasFjeorwyWlj9RDt2Vykr4aFPbsPBt5z0EGJZSHkuq18SZeprnFISGVQXIu9pPy
	 yuSm9l8+FMoCM725/fRF7Cp/3feYx7hdsyBAFOlh8C7G8HWobIVudrSelgadTv7E34g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797433499;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=TRCnJ3EJibLINCF+xZYShIsdsYumWdqKaxhV07OE9cw=;
	b=ooM9AVGRPHnS0Tcp668IVwaV37llTgi5UbqvM3jyP0iLosIJEbnTMixK48ruZPxTSFUV
	 znFJiLzVYemgoG1rQzKYb2f0S0j4lgCSNeSUeMPX3dyJnoVD3qcoOaR4EbSv55IUsynvT
	 FK2cwajxhX7tBT/cdtjDuQgKkR5zJ6fWbwuFgYG9Ix1S+VLb9EYBnpyTynAvKtJaniT4Y
	 6XErjUrBqE2UbBQbWJmixFURHEI2QtQNK8K45/5OXJm9LQUoU8cFo/G71rOYnnXkdXyAr
	 1h8UmRUkqBAML7rX2sYtgF7PpUIgUBO8jvAysLFHqLdx4V4cHYNMwdfpsUakeZsJbdw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=PtQlZ+PA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35A79606A31D;
	Wed, 16 Dec 2026 15:04:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=PtQlZ+PA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 914D71F00936;
	Wed, 16 Dec 2026 15:04:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797433499;
	bh=TRCnJ3EJibLINCF+xZYShIsdsYumWdqKaxhV07OE9cw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=PtQlZ+PAlYJtwO9I4TRmx/OXK6TJ5adPiDyHbSYUjeMTtUlqid1IkTQYquggANXjc
	 qdW+EnP35ul1Oz9sC16GfOQPYjMTMVFRnsQMiuHuVAEH+B1zPGnTY9/iqUX0o6UpY5
	 je5yPhyAJMhl5YTfXefcUGVnpa9TMe7y3UiDKNWA=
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
Subject: [PATCH 7.3 0226/1124] perf intel-pt: Free the old snapshot reference array after growing it
Date: Wed, 16 Dec 2026 15:39:27 +0100
Message-ID: <20261216145348.165042118@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145342.712504757@linuxfoundation.org>
References: <20261216145342.712504757@linuxfoundation.org>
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
index a533114c0048c..4c183ccf4e5b6 100644
--- a/tools/perf/arch/x86/util/intel-pt.c
+++ b/tools/perf/arch/x86/util/intel-pt.c
@@ -941,6 +941,7 @@ static int intel_pt_alloc_snapshot_refs(struct intel_pt_recording *ptr, int idx)
 
 	memcpy(refs, ptr->snapshot_refs, cnt * sz);
 
+	free(ptr->snapshot_refs);
 	ptr->snapshot_refs = refs;
 	ptr->snapshot_ref_cnt = new_cnt;
 
-- 
2.53.0



